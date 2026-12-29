AsmProject:			| 0x00bfa
	link.w %a6, #0x0
	movem.l %d0-%d7/%a0-%a1, -(%a7)
	movea.l 0x8(%a6), %a0
	movea.l 0xc(%a6), %a1
	clr.l 0x18(%a0)
	move.l 0x10(%a0), %d1
	move.l 0x8(%a0), %d2
	muls.w %d2, %d1
	moveq #15,%d0
	asr.l %d0, %d1
	move.l 0x4(%a0), %d3
	move.l 0x4(%a1), %d4
	move.l 0x8(%a1), %d5
	move.l %d3, %d6
	muls.w %d4, %d6
	move.l %d1, %d7
	muls.w %d5, %d7
	add.l %d6, %d7
	bmi.s L00c6e
	move.l #0x1, 0x18(%a0)
	move.l 0xc(%a0), %d6
	muls.w %d6, %d2
	asr.l %d0, %d2
	move.l 0x10(%a6), %d6
	muls.w %d6, %d2
	asr.l %d0, %d2
	add.w 0x14(%a1), %d2
	move.w %d2, 0x14(%a0)
	muls.w %d5, %d3
	muls.w %d4, %d1
	sub.l %d1, %d3
	asr.l %d0, %d3
	move.l 0x14(%a6), %d6
	muls.w %d6, %d3
	asr.l %d0, %d3
	move.w 0x16(%a1), %d6
	sub.w %d3, %d6
	move.w %d6, 0x16(%a0)
L00c6e:
	movem.l (%a7)+, %d0-%d7/%a0-%a1
	unlk %a6
	rts

GpCopy:			| 0x00c76
	link.w %a6, #0x0
	movem.l %d0-%d7/%a0-%a6, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l 0x14(%a6), %d2
	move.l 0x18(%a6), %d3
	movea.l 0x4(%a2), %a0
	movea.l 0x4(%a3), %a1
	move.w (%a4), %d0
	move.w 0x4(%a4), %d4
	cmp.w %d0, %d4
	bge.s L00caa
	move.w %d0, %d4
	move.w 0x4(%a4), %d0
L00caa:
	move.w 0x2(%a4), %d1
	move.w 0x6(%a4), %d5
	cmp.w %d1, %d5
	bge.s L00cbc
	move.w %d1, %d5
	move.w 0x6(%a4), %d1
L00cbc:
	bsr.w L00d6a
	cmpi.w #0xffff, %d0
	beq.w L00d62
	move.w 0x10(%a2), %d6
	move.w 0x10(%a3), %d7
	ext.l %d6
	ext.l %d7
	ext.l %d0
	ext.l %d2
	mulu.w %d6, %d1
	adda.l %d1, %a0
	adda.l %d0, %a0
	mulu.w %d7, %d3
	adda.l %d3, %a1
	adda.l %d2, %a1
	btst.b #0x0, %d0
	bne.s L00cf2
	btst.b #0x0, %d2
	bne.s L00cf2
	bra.s L00d0a
L00cf2:
	movea.l %a7, %a6
	move.w L00d60(%pc), -(%a7)
	lea.l L00d46(%pc), %a5
	move.w %d4, %d0
	bra.s L00d04
L00d00:
	move.w L00d5a(%pc), -(%a7)
L00d04:
	dbf d0,L00d00
	bra.s L00d3c
L00d0a:
	movea.l %a7, %a6
	move.w L00d60(%pc), -(%a7)
	lea.l L00d46(%pc), %a5
	move.w %d4, %d0
	btst.b #0x0, %d0
	beq.s L00d24
	move.w L00d5a(%pc), -(%a7)
	bclr.b #0x0, %d0
L00d24:
	tst.w %d0
	beq.s L00d3c
	cmpi.w #0x4, %d0
	bge.s L00d34
	move.w L00d5c(%pc), -(%a7)
	bra.s L00d3c
L00d34:
	move.w L00d5e(%pc), -(%a7)
	subq.w #0x4, %d0
	bra.s L00d24
L00d3c:
	movea.l %a0, %a2
	movea.l %a1, %a3
	bra.s L00d52
L00d42:
	nop
	jmp (%a7)
L00d46:
	.byte 0x20,0x4a,0x22,0x4b,0xd0,0xc6,0xd2,0xc7,0x24,0x48,0x26,0x49
L00d52:
	dbf d5,L00d42
	movea.l %a6, %a7
	bra.s L00d62
L00d5a:
	.byte 0x12,0xd8
L00d5c:
	.byte 0x32,0xd8
L00d5e:
	.byte 0x22,0xd8
L00d60:
	.byte 0x4e,0xd5
L00d62:
	movem.l (%a7)+, %d0-%d7/%a0-%a6
	bra.w L00e18
L00d6a:
	tst.w %d0
	bge.s L00d74
	neg.w %d0
	add.w %d0, %d2
	moveq #0,%d0
L00d74:
	cmp.w 0xc(%a2), %d0
	bge.w L00e14
	tst.w %d4
	ble.w L00e14
	cmp.w 0xc(%a2), %d4
	ble.s L00d8c
	move.w 0xc(%a2), %d4
L00d8c:
	tst.w %d1
	bge.s L00d96
	neg.w %d1
	add.w %d1, %d3
	moveq #0,%d1
L00d96:
	cmp.w 0xe(%a2), %d1
	bge.w L00e14
	tst.w %d5
	ble.s L00e14
	cmp.w 0xe(%a2), %d5
	ble.s L00dac
	move.w 0xe(%a2), %d5
L00dac:
	cmp.w 0x16(%a3), %d2
	bgt.s L00e14
	cmp.w 0x12(%a3), %d2
	bgt.s L00dc2
	add.w 0x12(%a3), %d0
	sub.w %d2, %d0
	move.w 0x12(%a3), %d2
L00dc2:
	move.w %d2, %d6
	add.w %d4, %d6
	sub.w %d0, %d6
	cmp.w 0x12(%a3), %d6
	blt.w L00e14
	cmp.w 0x16(%a3), %d6
	ble.s L00ddc
	sub.w %d6, %d4
	add.w 0x16(%a3), %d4
L00ddc:
	cmp.w 0x18(%a3), %d3
	bgt.w L00e14
	cmp.w 0x14(%a3), %d3
	bgt.s L00df4
	add.w 0x14(%a3), %d1
	sub.w %d3, %d1
	move.w 0x14(%a3), %d3
L00df4:
	move.w %d3, %d7
	add.w %d5, %d7
	sub.w %d1, %d7
	cmp.w 0x14(%a3), %d7
	blt.w L00e14
	cmp.w 0x18(%a3), %d7
	blt.s L00e0e
	sub.w %d7, %d5
	add.w 0x18(%a3), %d5
L00e0e:
	sub.w %d0, %d4
	sub.w %d1, %d5
	rts
L00e14:
	moveq #-1,%d0
	rts
L00e18:
	unlk %a6
	rts

GpBox:			| 0x00e1c
	link.w %a6, #0x0
	movem.l %d0-%d7/%a0-%a6, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.w (%a4), %d2
	move.w 0x4(%a4), %d4
	cmp.w %d2, %d4
	bge.s L00e3a
	move.w %d4, %d2
	move.w (%a4), %d4
L00e3a:
	sub.w %d2, %d4
	move.w 0x2(%a4), %d3
	move.w 0x6(%a4), %d5
	cmp.w %d3, %d5
	bge.s L00e4e
	move.w %d5, %d3
	move.w 0x2(%a4), %d5
L00e4e:
	sub.w %d3, %d5
	move.l 0x10(%a6), %d6
	movea.l 0x4(%a3), %a1
	andi.l #0xff, %d6
	cmp.w 0x16(%a3), %d2
	bge.w L00f5c
	cmp.w 0x12(%a3), %d2
	bge.s L00e76
	add.w %d2, %d4
	sub.w 0x12(%a3), %d0
	move.w 0x12(%a3), %d2
L00e76:
	move.w %d2, %d7
	add.w %d4, %d7
	cmp.w 0x12(%a3), %d7
	ble.w L00f5c
	cmp.w 0x16(%a3), %d7
	ble.s L00e8e
	move.w 0x16(%a3), %d4
	sub.w %d2, %d4
L00e8e:
	cmp.w 0x18(%a3), %d3
	bge.w L00f5c
	cmp.w 0x14(%a3), %d3
	bge.s L00ea6
	sub.w 0x14(%a3), %d5
	add.w %d3, %d5
	move.w 0x14(%a3), %d3
L00ea6:
	move.w %d3, %d7
	add.w %d5, %d7
	cmp.w 0x14(%a3), %d7
	ble.w L00f5c
	cmp.w 0x18(%a3), %d7
	blt.s L00ebe
	move.w 0x18(%a3), %d5
	sub.w %d3, %d5
L00ebe:
	move.w 0x10(%a3), %d7
L00ec2:
	movea.l %d7, %a4
	andi.w #0x3, %d7
	beq.s L00ed4
	move.l %a4, %d7
	andi.w #0xfffc, %d7
	addq.w #0x4, %d7
	bra.s L00ec2
L00ed4:
	move.l %a4, %d7
	mulu.w %d7, %d3
	ext.l %d2
	adda.l %d3, %a1
	adda.l %d2, %a1
	move.l %d6, %d0
	lsl.l #0x8, %d6
	or.l %d0, %d6
	move.l %d6, %d1
	lsl.l #0x8, %d6
	lsl.l #0x8, %d6
	or.l %d1, %d6
	btst.b #0x0, %d2
	bne.s L00ef4
	bra.s L00f0c
L00ef4:
	movea.l %a7, %a6
	move.w L00f5a(%pc), -(%a7)
	lea.l L00f46(%pc), %a5
	move.w %d4, %d3
	bra.s L00f06
L00f02:
	move.w L00f54(%pc), -(%a7)
L00f06:
	dbf d3,L00f02
	bra.s L00f3e
L00f0c:
	movea.l %a7, %a6
	move.w L00f5a(%pc), -(%a7)
	lea.l L00f46(%pc), %a5
	move.w %d4, %d3
	btst.b #0x0, %d3
	beq.s L00f26
	move.w L00f54(%pc), -(%a7)
	bclr.b #0x0, %d3
L00f26:
	tst.w %d3
	beq.s L00f3e
	cmpi.w #0x4, %d3
	bge.s L00f36
	move.w L00f56(%pc), -(%a7)
	bra.s L00f3e
L00f36:
	move.w L00f58(%pc), -(%a7)
	subq.w #0x4, %d3
	bra.s L00f26
L00f3e:
	movea.l %a1, %a3
	bra.s L00f4c
L00f42:
	nop
	jmp (%a7)
L00f46:
	.byte 0x22,0x4b,0xd2,0xc7,0x26,0x49
L00f4c:
	dbf d5,L00f42
	movea.l %a6, %a7
	bra.s L00f5c
L00f54:
	.byte 0x12,0xc0
L00f56:
	.byte 0x32,0xc1
L00f58:
	.byte 0x22,0xc6
L00f5a:
	.byte 0x4e,0xd5
L00f5c:
	movem.l (%a7)+, %d0-%d7/%a0-%a6
	unlk %a6
	rts

GpFrame:			| 0x00f64
	link.w %a6, #0x0
	movem.l %d0-%d7/%a0-%a6, -(%a7)
	movea.l 0x8(%a6), %a0
	movea.l 0xc(%a6), %a1
	move.w (%a1), %d2
	move.w 0x4(%a1), %d4
	cmp.w %d2, %d4
	bge.s L00f82
	move.w %d4, %d2
	move.w (%a1), %d4
L00f82:
	move.w %d2, %d1
	movea.l %d4, %a5
	move.w 0x2(%a1), %d3
	move.w 0x6(%a1), %d5
	cmp.w %d3, %d5
	bge.s L00f98
	move.w %d5, %d3
	move.w 0x2(%a1), %d5
L00f98:
	move.l 0x10(%a6), %d6
	movea.l 0x4(%a0), %a2
	andi.l #0xff, %d6
	move.w 0x10(%a0), %d7
	ext.l %d7
	cmp.w 0x16(%a0), %d2
	bge.w L01096
	cmp.w 0x12(%a0), %d4
	ble.w L01096
	cmp.w 0x12(%a0), %d2
	bge.s L00fc6
	move.w 0x12(%a0), %d2
L00fc6:
	cmp.w 0x16(%a0), %d4
	blt.s L00fd2
	move.w 0x16(%a0), %d4
	subq.w #0x1, %d4
L00fd2:
	movea.l %a2, %a3
	move.w %d3, %d0
	mulu.w %d7, %d0
	adda.l %d0, %a3
	andi.l #0xffff, %d2
	adda.l %d2, %a3
	movea.l %a3, %a4
	cmp.w 0x14(%a0), %d3
	blt.s L00ffe
	cmp.w 0x18(%a0), %d3
	bge.w L01096
	move.w %d4, %d0
	sub.w %d2, %d0
	bra.s L00ffa
L00ff8:
	move.b %d6, (%a3)+
L00ffa:
	dbf d0,L00ff8
L00ffe:
	cmp.w 0x14(%a0), %d5
	blt.w L01096
	cmp.w 0x18(%a0), %d5
	bge.s L01022
	movea.l %a4, %a3
	move.w %d5, %d0
	sub.w %d3, %d0
	mulu.w %d7, %d0
	adda.l %d0, %a3
	move.w %d4, %d0
	sub.w %d2, %d0
	bra.s L0101e
L0101c:
	move.b %d6, (%a3)+
L0101e:
	dbf d0,L0101c
L01022:
	move.w %d1, %d2
	move.l %a5, %d4
	cmp.w 0x14(%a0), %d5
	ble.w L01096
	cmp.w 0x18(%a0), %d3
	bge.w L01096
	cmp.w 0x14(%a0), %d3
	bge.s L01040
	move.w 0x14(%a0), %d3
L01040:
	cmp.w 0x18(%a0), %d5
	blt.w L0104e
	move.w 0x18(%a0), %d5
	subq.w #0x1, %d5
L0104e:
	movea.l %a2, %a3
	move.w %d3, %d0
	mulu.w %d7, %d0
	adda.l %d0, %a3
	andi.l #0xffff, %d2
	adda.l %d2, %a3
	movea.l %a3, %a4
	move.w %d5, %d0
	sub.w %d3, %d0
	cmp.w 0x12(%a0), %d2
	blt.s L01074
	bra.s L01070
L0106c:
	move.b %d6, (%a3)
	adda.l %d7, %a3
L01070:
	dbf d0,L0106c
L01074:
	cmp.w 0x16(%a0), %d4
	bge.w L01096
	movea.l %a4, %a3
	move.w %d5, %d0
	sub.w %d3, %d0
	move.w %d4, %d1
	sub.w %d2, %d1
	andi.l #0xffff, %d1
	adda.l %d1, %a3
L0108e:
	move.b %d6, (%a3)
	adda.l %d7, %a3
	dbf d0,L0108e
L01096:
	movem.l (%a7)+, %d0-%d7/%a0-%a6
	unlk %a6
	rts

GpFrame2:			| 0x0109e
	link.w %a6, #0x0
	movem.l %d0-%d7/%a0-%a6, -(%a7)
	movea.l 0x8(%a6), %a0
	movea.l 0xc(%a6), %a1
	move.w (%a1), %d2
	move.w 0x4(%a1), %d4
	cmp.w %d2, %d4
	bge.s L010bc
	move.w %d4, %d2
	move.w (%a1), %d4
L010bc:
	move.w %d2, %d1
	movea.l %d4, %a5
	move.w 0x2(%a1), %d3
	move.w 0x6(%a1), %d5
	cmp.w %d3, %d5
	bge.s L010d2
	move.w %d5, %d3
	move.w 0x2(%a1), %d5
L010d2:
	move.l 0x10(%a6), %d6
	movea.l 0x4(%a0), %a2
	andi.l #0xff, %d6
	move.w 0x10(%a0), %d7
	ext.l %d7
	cmp.w 0x16(%a0), %d2
	bge.w L011dc
	cmp.w 0x12(%a0), %d4
	ble.w L011dc
	cmp.w 0x12(%a0), %d2
	bge.s L01100
	move.w 0x12(%a0), %d2
L01100:
	cmp.w 0x16(%a0), %d4
	blt.s L0110c
	move.w 0x16(%a0), %d4
	subq.w #0x1, %d4
L0110c:
	movea.l %a2, %a3
	move.w %d3, %d0
	mulu.w %d7, %d0
	adda.l %d0, %a3
	andi.l #0xffff, %d2
	adda.l %d2, %a3
	movea.l %a3, %a4
	cmp.w 0x14(%a0), %d3
	blt.s L01138
	cmp.w 0x18(%a0), %d3
	bge.w L011dc
	move.w %d4, %d0
	sub.w %d2, %d0
	bra.s L01134
L01132:
	move.b %d6, (%a3)+
L01134:
	dbf d0,L01132
L01138:
	cmp.w 0x14(%a0), %d5
	blt.w L011dc
	cmp.w 0x18(%a0), %d5
	bge.s L01160
	move.l 0x14(%a6), %d6
	movea.l %a4, %a3
	move.w %d5, %d0
	sub.w %d3, %d0
	mulu.w %d7, %d0
	adda.l %d0, %a3
	move.w %d4, %d0
	sub.w %d2, %d0
	bra.s L0115c
L0115a:
	move.b %d6, (%a3)+
L0115c:
	dbf d0,L0115a
L01160:
	move.l 0x10(%a6), %d6
	move.w %d1, %d2
	move.l %a5, %d4
	cmp.w 0x14(%a0), %d5
	ble.w L011dc
	cmp.w 0x18(%a0), %d3
	bge.w L011dc
	cmp.w 0x14(%a0), %d3
	bge.s L01182
	move.w 0x14(%a0), %d3
L01182:
	cmp.w 0x18(%a0), %d5
	blt.w L01190
	move.w 0x18(%a0), %d5
	subq.w #0x1, %d5
L01190:
	movea.l %a2, %a3
	move.w %d3, %d0
	mulu.w %d7, %d0
	adda.l %d0, %a3
	andi.l #0xffff, %d2
	adda.l %d2, %a3
	movea.l %a3, %a4
	move.w %d5, %d0
	sub.w %d3, %d0
	cmp.w 0x12(%a0), %d2
	blt.s L011b6
	bra.s L011b2
L011ae:
	move.b %d6, (%a3)
	adda.l %d7, %a3
L011b2:
	dbf d0,L011ae
L011b6:
	move.l 0x14(%a6), %d6
	cmp.w 0x16(%a0), %d4
	bge.w L011dc
	movea.l %a4, %a3
	move.w %d5, %d0
	sub.w %d3, %d0
	move.w %d4, %d1
	sub.w %d2, %d1
	andi.l #0xffff, %d1
	adda.l %d1, %a3
L011d4:
	move.b %d6, (%a3)
	adda.l %d7, %a3
	dbf d0,L011d4
L011dc:
	movem.l (%a7)+, %d0-%d7/%a0-%a6
	unlk %a6
	rts

GpCopyTr:			| 0x011e4
	link.w %a6, #0x0
	movem.l %d0-%d7/%a0-%a6, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l 0x14(%a6), %d2
	move.l 0x18(%a6), %d3
	movea.l 0x1c(%a6), %a0
	move.w (%a4), %d0
	move.w 0x4(%a4), %d4
	cmp.w %d0, %d4
	bge.s L01214
	move.w %d0, %d4
	move.w 0x4(%a4), %d0
L01214:
	move.w 0x2(%a4), %d1
	move.w 0x6(%a4), %d5
	cmp.w %d1, %d5
	bge.s L01226
	move.w %d1, %d5
	move.w 0x6(%a4), %d1
L01226:
	bsr.w L012e6
	cmpi.w #0xffff, %d0
	beq.w L012de
	movea.l %a0, %a4
	moveq #0,%d6
	moveq #0,%d7
	move.w 0x10(%a2), %d6
	move.w 0x10(%a3), %d7
	movea.l 0x4(%a2), %a0
	movea.l 0x4(%a3), %a1
	movea.l %a4, %a2
	ext.l %d0
	ext.l %d2
	mulu.w %d6, %d1
	adda.l %d1, %a0
	adda.l %d0, %a0
	mulu.w %d7, %d3
	adda.l %d3, %a1
	adda.l %d2, %a1
	move.l %a2, %d1
	tst.b %d1
	beq.s L01288
	movea.l %a7, %a6
	move.w L012d2(%pc), -(%a7)
	lea.l L012b2(%pc), %a5
	move.w %d4, %d0
	bra.s L01282
L0126e:
	move.w L012d0(%pc), -(%a7)
	move.w L012ce(%pc), -(%a7)
	move.w L012cc(%pc), -(%a7)
	move.w L012ca(%pc), -(%a7)
	move.w L012c8(%pc), -(%a7)
L01282:
	dbf d0,L0126e
	bra.s L012aa
L01288:
	movea.l %a7, %a6
	move.w L012dc(%pc), -(%a7)
	lea.l L012b2(%pc), %a5
	move.w %d4, %d0
	bra.s L012a6
L01296:
	move.w L012da(%pc), -(%a7)
	move.w L012d8(%pc), -(%a7)
	move.w L012d6(%pc), -(%a7)
	move.w L012d4(%pc), -(%a7)
L012a6:
	dbf d0,L01296
L012aa:
	movea.l %a0, %a2
	movea.l %a1, %a3
	bra.s L012be
L012b0:
	jmp (%a7)
L012b2:
	.byte 0x20,0x4a,0x22,0x4b,0xd1,0xc6,0xd3,0xc7,0x24,0x48,0x26,0x49
L012be:
	dbf d5,L012b0
	movea.l %a6, %a7
	bra.w L012de
L012c8:
	.byte 0x14,0x18
L012ca:
	.byte 0xb2,0x02
L012cc:
	.byte 0x67,0x02
L012ce:
	.byte 0x12,0x82
L012d0:
	.byte 0x52,0x89
L012d2:
	.byte 0x4e,0xd5
L012d4:
	.byte 0x14,0x18
L012d6:
	.byte 0x67,0x02
L012d8:
	.byte 0x12,0x82
L012da:
	.byte 0x52,0x89
L012dc:
	.byte 0x4e,0xd5
L012de:
	movem.l (%a7)+, %d0-%d7/%a0-%a6
	bra.w L01394
L012e6:
	tst.w %d0
	bge.s L012f0
	neg.w %d0
	add.w %d0, %d2
	moveq #0,%d0
L012f0:
	cmp.w 0xc(%a2), %d0
	bge.w L01390
	tst.w %d4
	ble.w L01390
	cmp.w 0xc(%a2), %d4
	ble.s L01308
	move.w 0xc(%a2), %d4
L01308:
	tst.w %d1
	bge.s L01312
	neg.w %d1
	add.w %d1, %d3
	moveq #0,%d1
L01312:
	cmp.w 0xe(%a2), %d1
	bge.w L01390
	tst.w %d5
	ble.s L01390
	cmp.w 0xe(%a2), %d5
	ble.s L01328
	move.w 0xe(%a2), %d5
L01328:
	cmp.w 0x16(%a3), %d2
	bge.s L01390
	cmp.w 0x12(%a3), %d2
	bge.s L0133e
	add.w 0x12(%a3), %d0
	sub.w %d2, %d0
	move.w 0x12(%a3), %d2
L0133e:
	move.w %d2, %d6
	add.w %d4, %d6
	sub.w %d0, %d6
	cmp.w 0x12(%a3), %d6
	ble.w L01390
	cmp.w 0x16(%a3), %d6
	ble.s L01358
	sub.w %d6, %d4
	add.w 0x16(%a3), %d4
L01358:
	cmp.w 0x18(%a3), %d3
	bge.w L01390
	cmp.w 0x14(%a3), %d3
	bge.s L01370
	add.w 0x14(%a3), %d1
	sub.w %d3, %d1
	move.w 0x14(%a3), %d3
L01370:
	move.w %d3, %d7
	add.w %d5, %d7
	sub.w %d1, %d7
	cmp.w 0x14(%a3), %d7
	ble.w L01390
	cmp.w 0x18(%a3), %d7
	ble.s L0138a
	sub.w %d7, %d5
	add.w 0x18(%a3), %d5
L0138a:
	sub.w %d0, %d4
	sub.w %d1, %d5
	rts
L01390:
	moveq #-1,%d0
	rts
L01394:
	unlk %a6
	rts

RL7_Blit:			| 0x01398
	link.w %a6, #0x0
	movem.l %d0-%d7/%a0-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a1
	movea.l 0x10(%a6), %a3
	move.l 0x14(%a6), %d7
	move.l 0x18(%a6), %d2
	move.l 0x1c(%a6), %d3
	moveq #0,%d4
	move.w 0x10(%a2), %d4
	movea.l 0x4(%a2), %a2
	move.w %d4, %d5
	mulu.w %d3, %d5
	add.l %d2, %d5
	adda.l %d5, %a2
	sub.w %a3, %d4
	subq.l #0x1, %d7
L013ce:
	move.l %a3, %d6
L013d0:
	move.b (%a1)+, %d5
	blt.s L013e4
L013d4:
	move.b %d5, (%a2)+
	subq.l #0x1, %d6
	bgt.s L013d0
	adda.l %d4, %a2
	dbf d7,L013ce
	bra.w L01430
L013e4:
	andi.b #0x7f, %d5
	moveq #0,%d3
	move.b (%a1)+, %d3
	bne.s L013f0
	move.w %d6, %d3
L013f0:
	move.l %a2, %d1
	btst.b #0x0, %d1
	beq.s L013fe
	move.b %d5, (%a2)+
	subq.w #0x1, %d3
	subq.l #0x1, %d6
L013fe:
	moveq #0,%d2
	move.w %d3, %d2
	andi.w #0xfffe, %d2
	sub.w %d2, %d6
	tst.w %d2
	beq.s L01420
	move.b %d5, %d0
	lsl.w #0x8, %d0
	move.b %d5, %d0
	lsr.w #0x1, %d2
	subq.l #0x1, %d2
	blt.w L01420
L0141a:
	move.w %d0, (%a2)+
	dbf d2,L0141a
L01420:
	andi.w #0x1, %d3
	bne.s L013d4
	tst.w %d6
	bgt.s L013d0
	adda.l %d4, %a2
	dbf d7,L013ce
L01430:
	movem.l (%a7)+, %d0-%d7/%a0-%a4
	unlk %a6
	rts

ScrollRL7View:			| 0x01438
	link.w %a6, #0x0
	movem.l %d0-%d7/%a0-%a5, -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0xc(%a6), %d5
	move.l 0x14(%a6), %d3
	move.l 0x18(%a6), %d0
	lea.l (%a0), %a2
	move.w %d5, 0x1e(%a0)
	move.l 0x10(%a6), %d2
	bge.s L01460
	bra.w L014fc
L01460:
	move.w %d2, 0x20(%a0)
	movea.l 0x1c(%a6), %a1
	move.w %d0, 0x1c(%a0)
	move.w %d3, 0x1a(%a0)
	subq.l #0x1, %d0
	movea.l 0x26(%a0), %a3
	movea.l 0x22(%a0), %a4
	lsl.l #0x2, %d2
	adda.l %d2, %a4
	adda.l %d2, %a3
L01480:
	moveq #0,%d4
	move.l %d5, %d7
	move.w (%a3), %d1
	movea.l (%a4)+, %a0
	move.b 0x2(%a3), (%a0, %d1.w)
	moveq #0,%d1
L01490:
	move.b (%a0, %d1.w), %d4
	subi.b #0x80, %d4
	bmi.s L014aa
	move.b 0x1(%a0, %d1.w), %d4
	beq.s L014e6
	addq.l #0x2, %d1
	sub.w %d4, %d7
	blt.s L014b2
	beq.s L014e6
	bra.s L01490
L014aa:
	addq.l #0x1, %d1
	subq.w #0x1, %d7
	beq.s L014e6
	bra.s L01490
L014b2:
	subq.l #0x2, %d1
	neg.w %d7
	cmpi.w #0x1, %d7
	bne.w L014d6
	addq.l #0x1, %d1
	move.b (%a0, %d1.w), 0x2(%a3)
	move.w %d1, (%a3)
	move.b -0x1(%a0, %d1.w), %d7
	andi.b #0x7f, %d7
	move.b %d7, (%a0, %d1.w)
	bra.s L014e6
L014d6:
	addq.l #0x1, %d1
	move.b (%a0, %d1.w), 0x2(%a3)
	move.w %d1, (%a3)
	move.b %d7, (%a0, %d1.w)
	subq.l #0x1, %d1
L014e6:
	addq.l #0x4, %a3
	move.l %a0, (%a1)
	andi.l #0xffffff, (%a1)
	add.l %d1, (%a1)
	addi.l #0x40000000, (%a1)+
	dbf d0,L01480
L014fc:
	movem.l (%a7)+, %d0-%d7/%a0-%a5
	unlk %a6
	rts

GetStackAddr:			| 0x01504
	link.w %a6, #0x0
	move.l %a7, %d0
	unlk %a6
	rts

Move6Longs:			| 0x0150e
	link.w %a6, #0x0
	move.l %a0, %d0
	move.l %a1, %d1
	movea.l 0x8(%a6), %a0
	movea.l 0xc(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	movea.l %d0, %a0
	movea.l %d1, %a1
	unlk %a6
	rts

Move3Longs:			| 0x01532
	link.w %a6, #0x0
	move.l %a0, %d0
	move.l %a1, %d1
	movea.l 0x8(%a6), %a0
	movea.l 0xc(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	movea.l %d0, %a0
	movea.l %d1, %a1
	unlk %a6
	rts

ClearBuff:			| 0x01550
	link.w %a6, #0x0
	movem.l %d0-%d7/%a0-%a2, -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0xc(%a6), %d0
	moveq #0,%d1
	moveq #0,%d2
	moveq #0,%d3
	moveq #0,%d4
	moveq #0,%d5
	moveq #0,%d6
	suba.l %a1, %a1
	suba.l %a2, %a2
	move.l %a0, %d7
	btst.b #0x0, %d7
	beq.s L0157c
	clr.b (%a0)+
	subq.l #0x1, %d0
L0157c:
	cmpi.l #0x7fff, %d0
	ble.s L015d4
	move.w #0xff, %d7
L01588:
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	dbf d7,L01588
	subi.l #0x10000, %d0
	bra.s L0157c
L015d4:
	cmpi.l #0xff, %d0
	ble.s L01624
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	movem.l %d1-%d6/%a1-%a2, (%a0)
	adda.w #0x20, %a0
	subi.l #0x100, %d0
	bra.s L015d4
L01624:
	move.w %d0, %d7
	lsr.w #0x2, %d0
	bra.s L0162c
L0162a:
	clr.l (%a0)+
L0162c:
	dbf d0,L0162a
	andi.w #0x3, %d7
	bra.s L01638
L01636:
	clr.b (%a0)+
L01638:
	dbf d7,L01636
	movem.l (%a7)+, %d0-%d7/%a0-%a2
	unlk %a6
	rts

DeCompressDyuv:			| 0x01644
	link.w %a6, #0x0
	movem.l %d1-%d7/%a0-%a4, -(%a7)
	move.l 0xc(%a6), %d7
	move.l %d7, %d6
	lsr.l #0x3, %d6
	subq.l #0x1, %d6
	movea.l 0x8(%a6), %a1
	movea.l 0x14(%a6), %a4
	adda.l 0x18(%a6), %a4
	move.l 0x1c(%a6), %d0
	suba.l %d0, %a4
	move.l 0x10(%a6), %d1
	lsr.l #0x1, %d1
	subq.l #0x1, %d1
L01670:
	adda.l %d0, %a4
	movea.l %a4, %a2
	adda.l %d0, %a4
	movea.l %a4, %a3
	movea.l %a1, %a0
	adda.l %d7, %a1
	move.l %d6, %d2
L0167e:
	move.l (%a1)+, %d3
	move.l %d3, %d4
	andi.l #0xf0f0f0f, %d3
	move.l (%a0)+, %d5
	move.l %d5, (%a2)+
	andi.l #0xf0f0f0f0, %d5
	or.l %d3, %d5
	move.l %d5, (%a3)+
	andi.l #0xf0f0f0f0, %d4
	lsr.l #0x4, %d4
	move.l (%a0)+, %d5
	move.l %d5, (%a2)+
	andi.l #0xf0f0f0f0, %d5
	or.l %d4, %d5
	move.l %d5, (%a3)+
	dbf d2,L0167e
	dbf d1,L01670
	movem.l (%a7)+, %d1-%d7/%a0-%a4
	unlk %a6
	rts

DeCompressBWToDyuv:			| 0x016bc
	link.w %a6, #0x0
	movem.l %d0-%d7/%a0-%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d0
	move.l 0x10(%a6), %d1
	movea.l 0x14(%a6), %a0
	move.l 0x18(%a6), %d5
	move.l 0x1c(%a6), %d6
	move.l %d6, %d7
	lsr.w #0x1, %d1
	adda.l %d5, %a0
	movea.l %a0, %a1
	adda.l %d6, %a1
	sub.l %d0, %d6
	bra.s L01712
L016ea:
	move.w %d0, %d2
	lsr.w #0x2, %d2
	bra.s L01706
L016f0:
	move.l (%a2)+, %d3
	move.l %d3, %d4
	andi.l #0xf0f0f0f, %d3
	andi.l #0xf0f0f0f0, %d4
	lsr.l #0x4, %d4
	move.l %d3, (%a0)+
	move.l %d4, (%a1)+
L01706:
	dbf d2,L016f0
	adda.l %d6, %a0
	adda.l %d7, %a0
	adda.l %d6, %a1
	adda.l %d7, %a1
L01712:
	dbf d1,L016ea
	movem.l (%a7)+, %d0-%d7/%a0-%a2
	unlk %a6
	rts

DrawCLine:			| 0x0171e
	link.w %a6, #0x0
	movem.l %d0-%d7/%a0-%a4, -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0xc(%a6), %d1
	move.l 0x10(%a6), %d2
	move.l 0x14(%a6), %d3
	move.l 0x18(%a6), %d4
	movea.w 0x12(%a0), %a1
	movea.w 0x14(%a0), %a2
	movea.w 0x16(%a0), %a3
	subq.w #0x1, %a3
	movea.w 0x18(%a0), %a4
	subq.w #0x1, %a4
	add.w %a1, %d1
	ext.l %d1
	add.w %a1, %d3
	ext.l %d3
	add.w %a2, %d2
	ext.l %d2
	add.w %a2, %d4
	ext.l %d4
	cmp.w %d1, %d3
	bne.s L01782
	cmp.w %d2, %d4
	bne.s L01782
	cmp.w %a1, %d1
	blt.w L01884
	cmp.w %a3, %d1
	bgt.w L01884
	cmp.w %a2, %d2
	blt.w L01884
	cmp.w %a4, %d2
	bgt.w L01884
	beq.w L01870
L01782:
	moveq #0,%d7
	cmp.w %a1, %d1
	bge.s L0178e
	ori.w #0x1000, %d7
	bra.s L01796
L0178e:
	cmp.w %a3, %d1
	ble.s L01796
	ori.w #0x100, %d7
L01796:
	cmp.w %a2, %d2
	bge.s L017a0
	ori.w #0x10, %d7
	bra.s L017a8
L017a0:
	cmp.w %a4, %d2
	ble.s L017a8
	ori.w #0x1, %d7
L017a8:
	moveq #0,%d6
	cmp.w %a1, %d3
	bge.s L017b4
	ori.w #0x1000, %d6
	bra.s L017bc
L017b4:
	cmp.w %a3, %d3
	ble.s L017bc
	ori.w #0x100, %d6
L017bc:
	cmp.w %a2, %d4
	bge.s L017c6
	ori.w #0x10, %d6
	bra.s L017ce
L017c6:
	cmp.w %a4, %d4
	ble.s L017ce
	ori.w #0x1, %d6
L017ce:
	move.w %d6, %d0
	and.w %d7, %d0
	bne.w L01884
	move.w %d6, %d0
	or.w %d7, %d0
	bne.s L017f6
	move.l 0x1c(%a6), -(%a7)
	move.l %d4, -(%a7)
	move.l %d3, -(%a7)
	move.l %d2, -(%a7)
	move.l %d1, -(%a7)
	move.l %a0, -(%a7)
	jsr GDrawLine(%pc)
	adda.w #0x18, %a7
	bra.w L01884
L017f6:
	tst.l %d7
	beq.s L01804
	tst.l %d6
	bne.w L01884
	exg %d1, %d3
	exg %d2, %d4
L01804:
	move.w %d1, %d5
	move.w %d2, %d6
	move.l %d1, 0xc(%a6)
	move.l %d2, 0x10(%a6)
	cmp.w %a1, %d1
	beq.s L01870
	cmp.w %a3, %d1
	beq.s L01870
	cmp.w %a2, %d2
	beq.s L01870
	cmp.w %a4, %d2
	beq.s L01870
L01820:
	add.w %d3, %d5
	asr.w #0x1, %d5
	add.w %d4, %d6
	asr.w #0x1, %d6
	cmp.w %a1, %d5
	blt.s L01846
	beq.s L01850
	cmp.w %a3, %d5
	bgt.s L01846
	beq.s L01850
	cmp.w %a2, %d6
	blt.s L01846
	beq.s L01850
	cmp.w %a4, %d6
	bgt.s L01846
	beq.s L01850
	move.w %d5, %d1
	move.w %d6, %d2
	bra.s L01820
L01846:
	move.w %d5, %d3
	move.w %d6, %d4
	move.w %d1, %d5
	move.w %d2, %d6
	bra.s L01820
L01850:
	move.l 0x1c(%a6), -(%a7)
	ext.l %d6
	move.l %d6, -(%a7)
	ext.l %d5
	move.l %d5, -(%a7)
	move.l 0x10(%a6), -(%a7)
	move.l 0xc(%a6), -(%a7)
	move.l %a0, -(%a7)
	jsr GDrawLine(%pc)
	adda.w #0x18, %a7
	bra.s L01884
L01870:
	movea.l 0x4(%a0), %a1
	move.w 0x10(%a0), %d0
	ext.l %d0
	muls.w %d2, %d0
	adda.l %d0, %a1
	move.l 0x1c(%a6), %d0
	move.b %d1, (%a1)
L01884:
	movem.l (%a7)+, %d0-%d7/%a0-%a4
	unlk %a6
	rts

GDrawLine:			| 0x0188c
	link.w %a6, #0x0
	movem.l %d0-%d6/%a0-%a4, -(%a7)
	movea.l 0x8(%a6), %a0
	movea.l 0xc(%a6), %a1
	movea.l 0x10(%a6), %a2
	movea.l 0x14(%a6), %a3
	movea.l 0x18(%a6), %a4
	move.l 0x1c(%a6), %d0
	cmpa.l %a1, %a3
	bge.s L018bc
	movea.l %a3, %a1
	movea.l %a4, %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
L018bc:
	move.l %a1, %d1
	sub.l %a3, %d1
	move.l %d1, %d2
	bge.s L018c6
	neg.l %d2
L018c6:
	move.l %a4, %d3
	sub.l %a2, %d3
	bge.s L018ce
	neg.l %d3
L018ce:
	movea.l 0x4(%a0), %a3
	move.w 0x10(%a0), %d4
	ext.l %d4
	cmp.l %d3, %d2
	blt.s L01904
	move.l %d2, %d5
	sub.l %d3, %d1
	asl.l #0x1, %d2
	asl.l #0x1, %d3
	move.l %a2, %d6
	muls.w %d4, %d6
	add.l %a1, %d6
	adda.l %d6, %a3
	cmpa.l %a4, %a2
	ble.s L018f2
	neg.l %d4
L018f2:
	move.b %d0, (%a3)+
	add.l %d3, %d1
	blt.s L018fc
	adda.l %d4, %a3
	sub.l %d2, %d1
L018fc:
	dbf d5,L018f2
	bra.w L0192a
L01904:
	move.l %d3, %d5
	sub.l %d3, %d1
	asl.l #0x1, %d2
	asl.l #0x1, %d3
	move.l %a2, %d6
	muls.w %d4, %d6
	add.l %a1, %d6
	adda.l %d6, %a3
	cmpa.l %a4, %a2
	ble.s L0191a
	neg.l %d4
L0191a:
	move.b %d0, (%a3)
	adda.l %d4, %a3
	add.l %d2, %d1
	ble.s L01926
	addq.l #0x1, %a3
	sub.l %d3, %d1
L01926:
	dbf d5,L0191a
L0192a:
	movem.l (%a7)+, %d0-%d6/%a0-%a4
	unlk %a6
	rts

GDrawText:			| 0x01932
	link.w %a6, #0x0
	movem.l %d1-%d7/%a0-%a5, -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0x14(%a6), %d1
	move.l 0x18(%a6), %d2
	move.w 0x10(%a0), %d3
	ext.l %d3
	movea.l 0x4(%a0), %a1
	mulu.w %d3, %d2
	adda.l %d2, %a1
	adda.l %d1, %a1
	movea.l %d3, %a2
	movea.l %a1, %a5
	move.l 0x1c(%a6), %d0
	move.l %d0, %d1
	addq.w #0x1, %d1
	move.l %d1, %d2
	addq.w #0x1, %d2
	move.l %d2, %d3
	addq.w #0x1, %d3
	move.l %d3, %d4
	addq.w #0x1, %d4
	move.l %d4, %d5
	addq.w #0x1, %d5
	move.l %d5, %d6
	addq.w #0x1, %d6
	move.l %d6, %d7
	addq.w #0x1, %d7
	movea.l 0x10(%a6), %a4
L0197e:
	movea.l 0xc(%a6), %a3
	movea.l %a5, %a1
	move.b (%a4)+, %d0
	beq.s L019d4
	move.w 0x2(%a3), %d1
	cmp.w %d0, %d1
	bhi.s L0197e
	move.w 0x4(%a3), %d1
	cmp.w %d0, %d1
	blt.s L0197e
	move.w 0x2(%a3), %d1
	sub.w %d1, %d0
	ext.l %d0
	movea.l 0x1a(%a3), %a0
	move.l %d0, %d1
	lsl.l #0x1, %d1
	adda.l %d1, %a0
	adda.l %a3, %a0
	move.w (%a0), %d1
	sub.w 0x8(%a3), %d1
	ext.l %d1
	adda.l %d1, %a5
	movea.l 0x16(%a3), %a0
	move.l %d0, %d1
	lsl.l #0x2, %d1
	adda.l %d1, %a0
	adda.l %a3, %a0
	move.l (%a0), %d0
	adda.l %d0, %a3
	move.l 0x1c(%a6), %d0
	move.l %d0, %d1
	addq.w #0x1, %d1
	movea.l %a1, %a0
	jsr (%a3)
	bra.s L0197e
L019d4:
	movem.l (%a7)+, %d1-%d7/%a0-%a5
	moveq #0,%d0
	unlk %a6
	rts

GDrawChar:			| 0x019de
	link.w %a6, #0x0
	movem.l %d1-%d7/%a0-%a5, -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0x14(%a6), %d1
	move.l 0x18(%a6), %d2
	move.w 0x10(%a0), %d3
	ext.l %d3
	movea.l 0x4(%a0), %a1
	mulu.w %d3, %d2
	adda.l %d2, %a1
	adda.l %d1, %a1
	movea.l %d3, %a2
	movea.l %a1, %a5
	move.l 0x1c(%a6), %d0
	move.l %d0, %d1
	addq.w #0x1, %d1
	move.l %d1, %d2
	addq.w #0x1, %d2
	move.l %d2, %d3
	addq.w #0x1, %d3
	move.l %d3, %d4
	addq.w #0x1, %d4
	move.l %d4, %d5
	addq.w #0x1, %d5
	move.l %d5, %d6
	addq.w #0x1, %d6
	move.l %d6, %d7
	addq.w #0x1, %d7
	move.l 0x10(%a6), %d0
	ext.w %d0
	ext.l %d0
	movea.l 0xc(%a6), %a3
	movea.l %a5, %a1
	move.w 0x2(%a3), %d1
	cmp.w %d0, %d1
	bhi.w L01a6c
	move.w 0x4(%a3), %d1
	cmp.w %d0, %d1
	blt.w L01a6c
	move.w 0x2(%a3), %d1
	sub.w %d1, %d0
	ext.l %d0
	movea.l 0x16(%a3), %a0
	move.l %d0, %d1
	lsl.l #0x2, %d1
	adda.l %d1, %a0
	adda.l %a3, %a0
	move.l (%a0), %d0
	adda.l %d0, %a3
	move.l 0x1c(%a6), %d0
	move.l %d0, %d1
	addq.w #0x1, %d1
	movea.l %a1, %a0
	jsr (%a3)
L01a6c:
	movem.l (%a7)+, %d1-%d7/%a0-%a5
	moveq #0,%d0
	unlk %a6
	rts

GStringWidth:			| 0x01a76
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l 0xc(%a6), %a3
	moveq #0,%d2
L01a88:
	moveq #0,%d0
	move.b (%a4)+, %d0
	beq.s L01abe
	move.w 0x2(%a3), %d1
	cmp.w %d0, %d1
	bhi.s L01a88
	move.w 0x4(%a3), %d1
	cmp.w %d0, %d1
	blt.s L01a88
	move.w 0x2(%a3), %d1
	sub.w %d1, %d0
	ext.l %d0
	movea.l 0x1a(%a3), %a0
	move.l %d0, %d1
	lsl.l #0x1, %d1
	adda.l %d1, %a0
	adda.l %a3, %a0
	move.w (%a0), %d1
	sub.w 0x8(%a3), %d1
	ext.l %d1
	add.l %d1, %d2
	bra.s L01a88
L01abe:
	move.l %d2, %d0
	movem.l (%a7)+, %d1-%d2/%a0-%a4
	unlk %a6
	rts

GCharWidth:			| 0x01ac8
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l 0xc(%a6), %a3
	moveq #0,%d2
	move.l 0x8(%a6), %d0
	andi.l #0xff, %d0
	move.w 0x2(%a3), %d1
	cmp.w %d0, %d1
	bhi.w L01b12
	move.w 0x4(%a3), %d1
	cmp.w %d0, %d1
	blt.w L01b12
	move.w 0x2(%a3), %d1
	sub.w %d1, %d0
	ext.l %d0
	movea.l 0x1a(%a3), %a0
	move.l %d0, %d1
	lsl.l #0x1, %d1
	adda.l %d1, %a0
	adda.l %a3, %a0
	move.w (%a0), %d1
	ext.l %d1
	add.l %d1, %d2
L01b12:
	move.l %d2, %d0
	movem.l (%a7)+, %d1-%d2/%a0-%a4
	unlk %a6
	rts

GetEvent:			| 0x01b1c
	movem.l %d1-%d4/%a0, -(%a7)
	move.l G.022e(%a5), %d0
	move.l #0x999, %d1
	moveq #0,%d2
	move.l 0x18(%a7), %d3
	movea.l 0x1c(%a7), %a0
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L01b40
	movem.l (%a7)+, %d1-%d4/%a0
	rts
L01b40:
	moveq #-1,%d0
	movem.l (%a7)+, %d1-%d4/%a0
	rts

FlushAllEvents:			| 0x01b48
	movem.l %d1-%d4/%a0, -(%a7)
	move.l G.022e(%a5), %d0
	move.l #0x999, %d1
	moveq #2,%d2
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L01b64
	movem.l (%a7)+, %d1-%d4/%a0
	rts
L01b64:
	moveq #-1,%d0
	movem.l (%a7)+, %d1-%d4/%a0
	rts

IsPtrStillDown:			| 0x01b6c
	movem.l %d1-%d4/%a0, -(%a7)
	move.l G.022e(%a5), %d0
	move.l #0x999, %d1
	moveq #5,%d2
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L01b88
	movem.l (%a7)+, %d1-%d4/%a0
	rts
L01b88:
	moveq #-1,%d0
	movem.l (%a7)+, %d1-%d4/%a0
	rts

GetPtr:			| 0x01b90
	movem.l %d1-%d4/%a0, -(%a7)
	move.l G.022e(%a5), %d0
	move.l #0x999, %d1
	moveq #6,%d2
	movea.l 0x18(%a7), %a0
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L01bb0
	movem.l (%a7)+, %d1-%d4/%a0
	rts
L01bb0:
	moveq #-1,%d0
	movem.l (%a7)+, %d1-%d4/%a0
	rts

ConstrainRect:			| 0x01bb8
	movem.l %d1-%d4/%a0, -(%a7)
	move.l G.022e(%a5), %d0
	move.l #0x999, %d1
	moveq #13,%d2
	movea.l 0x18(%a7), %a0
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L01bd8
	movem.l (%a7)+, %d1-%d4/%a0
	rts
L01bd8:
	moveq #-1,%d0
	movem.l (%a7)+, %d1-%d4/%a0
	rts

StartCursorLess:			| 0x01be0
	movem.l %d1-%d4/%a0, -(%a7)
	move.l G.022e(%a5), %d0
	move.l #0x999, %d1
	moveq #11,%d2
	trap #0
	.short 0x8e	| I$SetStt
	movem.l (%a7)+, %d1-%d4/%a0
	rts

StopCursorLess:			| 0x01bfa
	movem.l %d1-%d4/%a0, -(%a7)
	move.l G.022e(%a5), %d0
	move.l #0x999, %d1
	moveq #12,%d2
	trap #0
	.short 0x8e	| I$SetStt
	movem.l (%a7)+, %d1-%d4/%a0
	rts
