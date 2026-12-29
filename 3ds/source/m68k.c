// A small 68000 interpreter: user mode only, as much as a compiled CD-i program needs.
#include "core.h"

u8 *ram;
Cpu cpu;

#define D(i) cpu.r[i]
#define A(i) cpu.r[8 + (i)]

static inline u32 fetch16(void) { u32 v = rd16(cpu.pc); cpu.pc += 2; return v; }
static inline u32 fetch32(void) { u32 v = rd32(cpu.pc); cpu.pc += 4; return v; }
static inline u32 sx8(u32 v) { return (u32)(s32)(s8)v; }
static inline u32 sx16(u32 v) { return (u32)(s32)(s16)v; }

static void fault(const char *why) {
    if (!cpu.fault) { cpu.fault = why; cpu.fault_pc = cpu.pc - 2; }
    cpu.stop = true;
}

u32 cpu_ccr(void) { return cpu.x << 4 | (cpu.n >> 31) << 3 | (cpu.z == 0) << 2 | cpu.v << 1 | cpu.c; }
void cpu_set_ccr(u32 v) {
    cpu.x = v >> 4 & 1; cpu.n = (v & 8) << 28; cpu.z = !(v & 4); cpu.v = v >> 1 & 1; cpu.c = v & 1;
}

static inline bool cond(int cc) {
    bool n = cpu.n >> 31, z = !cpu.z;
    switch (cc) {
    case 0: return true;
    case 1: return false;
    case 2: return !cpu.c && !z;
    case 3: return cpu.c || z;
    case 4: return !cpu.c;
    case 5: return cpu.c;
    case 6: return !z;
    case 7: return z;
    case 8: return !cpu.v;
    case 9: return cpu.v;
    case 10: return !n;
    case 11: return n;
    case 12: return n == (bool)cpu.v;
    case 13: return n != (bool)cpu.v;
    case 14: return n == (bool)cpu.v && !z;
    default: return n != (bool)cpu.v || z;
    }
}

// size: 0 byte, 1 word, 2 long
static inline u32 step(int size, int reg) { return size == 2 ? 4 : size == 1 ? 2 : reg == 7 ? 2 : 1; }

static u32 indexed(u32 base) {
    u32 e = fetch16(), i = cpu.r[e >> 12];
    if (!(e & 0x800)) i = sx16(i);
    return base + sx8(e) + i;
}

static inline __attribute__((always_inline)) u32 ea(int mode, int reg, int size) {
    switch (mode) {
    case 2: return A(reg);
    case 3: { u32 a = A(reg); A(reg) = a + step(size, reg); return a; }
    case 4: return A(reg) -= step(size, reg);
    case 5: { u32 a = A(reg); return a + sx16(fetch16()); }
    case 6: return indexed(A(reg));
    case 7:
        switch (reg) {
        case 0: return sx16(fetch16());
        case 1: return fetch32();
        case 2: { u32 a = cpu.pc; return a + sx16(fetch16()); }
        case 3: return indexed(cpu.pc);
        case 4: { u32 a = cpu.pc; cpu.pc += size == 2 ? 4 : 2; return size ? a : a + 1; }
        }
    }
    fault("bad address mode");
    return 0;
}

static inline u32 rdm(u32 a, int size) { return size == 2 ? rd32(a) : size ? rd16(a) : rd8(a); }
static inline void wrm(u32 a, u32 v, int size) { if (size == 2) wr32(a, v); else if (size) wr16(a, v); else wr8(a, v); }
static inline __attribute__((always_inline)) u32 rdea(int mode, int reg, int size) {
    if (mode < 2) return cpu.r[mode << 3 | reg];
    return rdm(ea(mode, reg, size), size);
}
static inline void setd(int reg, u32 v, int size) {
    if (size == 2) D(reg) = v;
    else if (size) D(reg) = (D(reg) & 0xFFFF0000) | (v & 0xFFFF);
    else D(reg) = (D(reg) & 0xFFFFFF00) | (v & 0xFF);
}

static const u8 shl[3] = {24, 16, 0};
static inline void logic(u32 v, int size) { v <<= shl[size]; cpu.n = v; cpu.z = v; cpu.v = cpu.c = 0; }
static inline u32 add(u32 d, u32 s, int size) {
    s <<= shl[size]; d <<= shl[size];
    u32 r = d + s;
    cpu.n = cpu.z = r; cpu.c = cpu.x = r < s; cpu.v = ((d ^ r) & (s ^ r)) >> 31;
    return r >> shl[size];
}
static inline u32 cmp(u32 d, u32 s, int size) {
    s <<= shl[size]; d <<= shl[size];
    u32 r = d - s;
    cpu.n = cpu.z = r; cpu.c = d < s; cpu.v = ((d ^ s) & (d ^ r)) >> 31;
    return r >> shl[size];
}
static inline u32 sub(u32 d, u32 s, int size) { u32 r = cmp(d, s, size); cpu.x = cpu.c; return r; }

static u32 addx(u32 d, u32 s, int size, bool minus) {
    u32 z = cpu.z;
    s <<= shl[size]; d <<= shl[size];
    uint64_t b = (uint64_t)cpu.x << shl[size];
    uint64_t t = minus ? (uint64_t)d - s - b : (uint64_t)d + s + b;
    u32 r = t;
    cpu.x = cpu.c = t >> 32 & 1;
    cpu.v = (minus ? (d ^ s) & (d ^ r) : (d ^ r) & (s ^ r)) >> 31;
    cpu.n = r; cpu.z = z | r;
    return r >> shl[size];
}

static u32 shift(u32 v, int count, int kind, bool left, int size) {
    int bits = 8 << size;
    u32 mask = size == 2 ? 0xFFFFFFFF : (1u << bits) - 1, top = 1u << (bits - 1);
    v &= mask;
    cpu.v = 0;
    if (!count) { cpu.c = kind == 2 ? cpu.x : 0; }
    for (; count; count--) {
        u32 out, old = v;
        if (left) {
            out = (v & top) != 0;
            v = v << 1 & mask;
            if (kind == 2) v |= cpu.x; else if (kind == 3) v |= out;
            if (kind == 0 && ((old ^ v) & top)) cpu.v = 1;
        } else {
            out = v & 1;
            v >>= 1;
            if (kind == 0) v |= old & top; else if (kind == 2) v |= cpu.x ? top : 0; else if (kind == 3) v |= out ? top : 0;
        }
        cpu.c = out;
        if (kind != 3) cpu.x = out;
    }
    cpu.n = cpu.z = v << shl[size];
    return v;
}

static void movem(int op) {
    int mode = op >> 3 & 7, reg = op & 7, size = op & 0x40 ? 2 : 1, n = size == 2 ? 4 : 2;
    u32 list = fetch16();
    if (op & 0x400) {                                    // memory to registers
        u32 a = mode == 3 ? A(reg) : ea(mode, reg, size);
        for (int i = 0; list; i++, list >>= 1)
            if (list & 1) { cpu.r[i] = size == 2 ? rd32(a) : sx16(rd16(a)); a += n; }
        if (mode == 3) A(reg) = a;
    } else if (mode == 4) {
        u32 a = A(reg);
        for (int i = 15; list; i--, list >>= 1)
            if (list & 1) { a -= n; if (size == 2) wr32(a, cpu.r[i]); else wr16(a, cpu.r[i]); }
        A(reg) = a;
    } else {
        u32 a = ea(mode, reg, size);
        for (int i = 0; list; i++, list >>= 1)
            if (list & 1) { if (size == 2) wr32(a, cpu.r[i]); else wr16(a, cpu.r[i]); a += n; }
    }
}

static void group0(int op) {
    int mode = op >> 3 & 7, reg = op & 7, size = op >> 6 & 3, kind = op >> 9 & 7;
    if (op & 0x100 || kind == 4) {                       // bit operations
        if ((op & 0x138) == 0x108) { fault("movep"); return; }
        u32 bit = op & 0x100 ? D(kind) : fetch16();
        bool isd = mode == 0;
        bit = 1u << (bit & (isd ? 31 : 7));
        u32 a = 0, v = isd ? D(reg) : rd8(a = ea(mode, reg, 0));
        cpu.z = v & bit;
        if (size == 0) return;
        v = size == 1 ? v ^ bit : size == 2 ? v & ~bit : v | bit;
        if (isd) D(reg) = v; else wr8(a, v);
        return;
    }
    if (size == 3) { fault("bad opcode"); return; }
    u32 imm = size == 2 ? fetch32() : fetch16();
    if (size == 0) imm &= 0xFF;
    if ((op & 0x3F) == 0x3C) {
        u32 c = cpu_ccr();
        cpu_set_ccr(kind == 0 ? c | imm : kind == 1 ? c & imm : c ^ imm);
        return;
    }
    u32 a = 0, v = mode ? rdm(a = ea(mode, reg, size), size) : D(reg);
    switch (kind) {
    case 0: v |= imm; logic(v, size); break;
    case 1: v &= imm; logic(v, size); break;
    case 2: v = sub(v, imm, size); break;
    case 3: v = add(v, imm, size); break;
    case 5: v ^= imm; logic(v, size); break;
    case 6: cmp(v, imm, size); return;
    default: fault("bad opcode"); return;
    }
    if (mode) wrm(a, v, size); else setd(reg, v, size);
}

static void group4(int op) {
    int mode = op >> 3 & 7, reg = op & 7, size = op >> 6 & 3;
    if ((op & 0x1C0) == 0x1C0) { A(op >> 9 & 7) = ea(mode, reg, 2); return; }     // lea
    switch (op >> 8 & 15) {
    case 0xE:
        switch (op >> 4 & 15) {
        case 4: if ((op & 15) == 0) { os9_call(fetch16()); return; } break;
        case 5:
            if (op & 8) { A(7) = A(reg); A(reg) = rd32(A(7)); A(7) += 4; }        // unlk
            else { A(7) -= 4; wr32(A(7), A(reg)); A(reg) = A(7); A(7) += sx16(fetch16()); }
            return;
        case 7:
            if (op == 0x4E71) return;
            if (op == 0x4E75) { cpu.pc = rd32(A(7)); A(7) += 4; return; }
            if (op == 0x4E77) { cpu_set_ccr(rd16(A(7))); cpu.pc = rd32(A(7) + 2); A(7) += 6; return; }
            if (op == 0x4E76) { if (cpu.v) fault("trapv"); return; }
            break;
        default:
            if (size == 2) { u32 a = ea(mode, reg, 2); A(7) -= 4; wr32(A(7), cpu.pc); cpu.pc = a; return; }
            if (size == 3) { cpu.pc = ea(mode, reg, 2); return; }
        }
        break;
    case 0x8:
        if (size == 1) {
            if (mode == 0) { D(reg) = D(reg) >> 16 | D(reg) << 16; logic(D(reg), 2); }
            else { u32 a = ea(mode, reg, 2); A(7) -= 4; wr32(A(7), a); }
            return;
        }
        if (size >= 2) {
            if (mode == 0) { u32 v = size == 2 ? sx8(D(reg)) : sx16(D(reg)); setd(reg, v, size - 1); logic(v, size - 1); }
            else movem(op);
            return;
        }
        break;
    case 0xC: if (size >= 2) { movem(op); return; } break;
    case 0xA:
        if (size == 3) {                                                        // tas
            if (mode) { u32 a = ea(mode, reg, 0), v = rd8(a); logic(v, 0); wr8(a, v | 0x80); }
            else { logic(D(reg), 0); D(reg) |= 0x80; }
        } else logic(rdea(mode, reg, size), size);
        return;
    case 0x0: case 0x2: case 0x4: case 0x6: {
        int k = op >> 9 & 3;
        if (size == 3) {
            if (k == 2) { cpu_set_ccr(rdea(mode, reg, 1)); return; }
            if (k == 0) { u32 v = cpu_ccr(); if (mode) wr16(ea(mode, reg, 1), v); else setd(reg, v, 1); return; }
            break;
        }
        u32 a = 0, v = mode ? rdm(a = ea(mode, reg, size), size) : D(reg);
        if (k == 0) v = addx(0, v, size, true);
        else if (k == 1) { v = 0; logic(0, size); }
        else if (k == 2) v = sub(0, v, size);
        else { v = ~v; logic(v, size); }
        if (mode) wrm(a, v, size); else setd(reg, v, size);
        return;
    }
    }
    fault("bad opcode");
}

static void divide(int op) {
    int n = op >> 9 & 7;
    u32 s = rdea(op >> 3 & 7, op & 7, 1) & 0xFFFF, d = D(n);
    if (!s) { fault("division by zero"); return; }
    cpu.c = 0;
    if (op & 0x100) {
        s32 t = (s16)s;
        int64_t q = (int64_t)(s32)d / t;
        s32 r = (int64_t)(s32)d % t;
        if (q != (s16)q) { cpu.v = 1; return; }
        D(n) = (u32)r << 16 | (q & 0xFFFF); logic(q, 1);
    } else {
        u32 q = d / s;
        if (q > 0xFFFF) { cpu.v = 1; return; }
        D(n) = d % s << 16 | q; logic(q, 1);
    }
}

int cpu_run(int count) {
    int left = count;
    cpu.stop = false;
    while (left > 0 && !cpu.stop) {
        left--;
        u32 op = fetch16();
        int mode = op >> 3 & 7, reg = op & 7, dn = op >> 9 & 7, size = op >> 6 & 3;
        switch (op >> 12) {
        case 0: group0(op); break;
        case 1: case 2: case 3: {                                               // move
            int sz = op >> 12 == 1 ? 0 : op >> 12 == 3 ? 1 : 2, dm = op >> 6 & 7;
            u32 v = rdea(mode, reg, sz);
            if (dm == 0) { setd(dn, v, sz); logic(v, sz); }
            else if (dm == 1) A(dn) = sz == 2 ? v : sx16(v);
            else { wrm(ea(dm, dn, sz), v, sz); logic(v, sz); }
            break;
        }
        case 4: group4(op); break;
        case 5:
            if (size == 3) {
                int cc = op >> 8 & 15;
                if (mode == 1) {                                                // dbcc
                    u32 a = cpu.pc, off = sx16(fetch16());
                    if (!cond(cc)) { u32 v = (D(reg) - 1) & 0xFFFF; setd(reg, v, 1); if (v != 0xFFFF) cpu.pc = a + off; }
                } else { u32 v = cond(cc) ? 0xFF : 0; if (mode) wr8(ea(mode, reg, 0), v); else setd(reg, v, 0); }
            } else {
                u32 q = dn ? dn : 8;
                if (mode == 1) { A(reg) += op & 0x100 ? -q : q; break; }
                u32 a = 0, v = mode ? rdm(a = ea(mode, reg, size), size) : D(reg);
                v = op & 0x100 ? sub(v, q, size) : add(v, q, size);
                if (mode) wrm(a, v, size); else setd(reg, v, size);
            }
            break;
        case 6: {
            u32 a = cpu.pc, off = sx8(op);
            int cc = op >> 8 & 15;
            if (!off) off = sx16(fetch16());
            if (cc == 1) { A(7) -= 4; wr32(A(7), cpu.pc); cpu.pc = a + off; }
            else if (cond(cc)) cpu.pc = a + off;
            break;
        }
        case 7: { u32 v = sx8(op); D(dn) = v; logic(v, 2); break; }
        case 8: case 12:
            if (size == 3) {
                if (op >> 12 == 8) { divide(op); break; }
                u32 s = rdea(mode, reg, 1);
                D(dn) = op & 0x100 ? (u32)((s32)(s16)s * (s16)D(dn)) : (s & 0xFFFF) * (D(dn) & 0xFFFF);
                logic(D(dn), 2);
                break;
            }
            if (op & 0x100 && mode < 2) {
                int k = op & 0x1F8; u32 t;
                if (op >> 12 != 12 || (k != 0x140 && k != 0x148 && k != 0x188)) { fault("bcd"); break; }
                if (k == 0x140) { t = D(dn); D(dn) = D(reg); D(reg) = t; }
                else if (k == 0x148) { t = A(dn); A(dn) = A(reg); A(reg) = t; }
                else { t = D(dn); D(dn) = A(reg); A(reg) = t; }
                break;
            }
            if (op & 0x100) {
                u32 a = ea(mode, reg, size), v = rdm(a, size);
                v = op >> 12 == 8 ? v | D(dn) : v & D(dn);
                wrm(a, v, size); logic(v, size);
            } else {
                u32 v = rdea(mode, reg, size);
                v = op >> 12 == 8 ? v | D(dn) : v & D(dn);
                setd(dn, v, size); logic(v, size);
            }
            break;
        case 9: case 13: {
            bool minus = op >> 12 == 9;
            if (size == 3) {
                int sz = op & 0x100 ? 2 : 1;
                u32 v = rdea(mode, reg, sz);
                if (sz == 1) v = sx16(v);
                A(dn) += minus ? -v : v;
            } else if (op & 0x100 && mode < 2) {
                if (mode == 0) setd(dn, addx(D(dn), D(reg), size, minus), size);
                else { u32 s = rdm(ea(4, reg, size), size), a = ea(4, dn, size); wrm(a, addx(rdm(a, size), s, size, minus), size); }
            } else if (op & 0x100) {
                u32 a = ea(mode, reg, size), v = rdm(a, size);
                wrm(a, minus ? sub(v, D(dn), size) : add(v, D(dn), size), size);
            } else {
                u32 v = rdea(mode, reg, size);
                setd(dn, minus ? sub(D(dn), v, size) : add(D(dn), v, size), size);
            }
            break;
        }
        case 11:
            if (size == 3) {
                int sz = op & 0x100 ? 2 : 1;
                u32 v = rdea(mode, reg, sz);
                cmp(A(dn), sz == 1 ? sx16(v) : v, 2);
            } else if (op & 0x100) {
                if (mode == 1) { u32 s = rdm(ea(3, reg, size), size), d = rdm(ea(3, dn, size), size); cmp(d, s, size); break; }
                u32 a = 0, v = (mode ? rdm(a = ea(mode, reg, size), size) : D(reg)) ^ D(dn);
                if (mode) wrm(a, v, size); else setd(reg, v, size);
                logic(v, size);
            } else cmp(D(dn), rdea(mode, reg, size), size);
            break;
        case 14:
            if (size == 3) { u32 a = ea(mode, reg, 1); wr16(a, shift(rd16(a), 1, dn & 3, op & 0x100, 1)); }
            else {
                int n = op & 0x20 ? (int)(D(dn) & 63) : dn ? dn : 8;
                setd(reg, shift(D(reg), n, mode & 3, op & 0x100, size), size);
            }
            break;
        default: fault("bad opcode");
        }
    }
    return count - left;
}
