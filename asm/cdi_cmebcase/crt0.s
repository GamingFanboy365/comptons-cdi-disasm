	.byte 0x63,0x64,0x69,0x5f,0x63,0x6d,0x65,0x62,0x63,0x61,0x73,0x65,0x00,0x00	| cdi_cmebcase\000\000

_cstart:			| 0x00056
	movem.l %d0-%d7/%a0-%a4, -(%a7)
	movea.l %a5, %a0
	lea.l -0x8000(%a6), %a5
	move.l (%a5)+, %d0
	move.l (%a5)+, %d1
	movea.l %a5, %a1
	lea.l (%a5, %d1.l), %a5
	lea.l 0x20(%a5), %a2
	move.l %d0, %d7
	subi.l #0x20, %d0
	bmi.s L00080
	bra.s L0007c
L0007a:
	move.b (%a1)+, (%a2)+
L0007c:
	dbf d0,L0007a
L00080:
	move.l %d7, G.49d0(%a5)
	movea.l %a0, %a6
	movem.l (%a7)+, %d0-%d7/%a0-%a4
	move.l G.49d0(%a5), -(%a7)
	jsr JT._DataInit(%a5)
	move.l (%a7)+, G.49d0(%a5)
	move.l %a3, G.49ae(%a5)
	move.l %d6, G.49c4(%a5)
	move.l %d6, G.49c0(%a5)
	move.w %d3, G.49b4(%a5)
	tst.l %d5
	beq.s L000c8
	btst.b #0x0, %d5
	bne.s L000c4
	lea.l (%a6, %d5.l), %a0
	tst.w -0x2(%a0)
	bne.s L000c4
	subq.l #0x4, %a0
	lea.l -0x4(%a0), %a4
	moveq #1,%d0
	bra.s L000e4
L000c4:
	clr.b -0x1(%a6, %d5.l)
L000c8:
	movea.l %a6, %a0
	adda.l 0xc(%a3), %a3
	clr.l -(%a7)
	move.l %a3, -(%a7)
	moveq #1,%d2
	jsr JT._initarg(%a5)
	bra.s L00150
L000da:
	lea.l 0x4(%a0), %a1
	move.l %a1, G.49b8(%a5)
	moveq #0,%d2
L000e4:
	movea.l -(%a0), %a1
	move.l %a1, %d7
	beq.s L000f6
	adda.l %a6, %a1
	clr.b -0x1(%a1)
	move.l %a1, (%a0)
	addq.l #0x1, %d2
	bra.s L000e4
L000f6:
	subq.l #0x1, %d0
	beq.s L000da
	tst.l %d2
	bne.s L0010e
	tst.w -0x2(%a0)
	beq.s L0010e
	clr.b -0x1(%a0)
	movea.l %a0, %a2
	addq.l #0x4, %a0
	bra.s L00114
L0010e:
	move.l %a6, (%a0)
	movea.l %a0, %a2
	addq.l #0x1, %d2
L00114:
	addq.l #0x1, %d2
	tst.l (%a4)
	beq.s L00132
	movea.l (%a4), %a4
L0011c:
	tst.b (%a4)+
	bne.s L0011c
	cmpa.l %a4, %a2
	bls.s L00142
	cmpi.b #0xfc, (%a4)+
	bne.s L00142
	addq.l #0x1, %a4
	movea.l (%a4), %a3
	adda.l %a6, %a3
	bra.s L00146
L00132:
	cmpi.b #0xfc, 0x2(%a6)
	bne.s L00142
	movea.l 0x4(%a6), %a3
	adda.l %a6, %a3
	bra.s L00146
L00142:
	adda.l 0xc(%a3), %a3
L00146:
	move.l %a3, -(%a0)
	move.l %a0, -(%a7)
	clr.b -0x1(%a0)
	move.l %d2, -(%a7)
L00150:
	jsr JT._iobinit(%a5)
	bcc.s L00166
	lea.l L00244(%pc), %a0	| "**** _iobinit error ****\015"
	bsr.w L00218
	trap #0
	.short 0x06	| F$Exit
	trap #0
	.short 0x06	| F$Exit
L00166:
	bsr.s L001b6
	movem.l (%a7)+, %d0-%d1
	suba.l %a6, %a6
	move.l G.49b8(%a5), -(%a7)
	movem.l %d0-%d1, -(%a7)
	bsr.s L00182
	jsr JT.main(%a5)
	clr.l -(%a7)
	jsr JT.exit(%a5)
L00182:
	move.l %d0, -(%a7)
	move.l %d1, -(%a7)
	bra.s L0018e
	.byte 0x00,0x00,0x46,0x55,0x5a,0x5a
L0018e:
	.short 0x203c,0x0000,0x0000	| move.l #0x0, %d0
	.short 0x223c,0x0000,0x0000	| move.l #0x0, %d1
	bra.s L001ac
L0019c:
	move.l %d0, -(%a7)
	move.l %d1, -(%a7)
	jsr (%a5, %d1.w)
	move.l (%a7)+, %d1
	move.l (%a7)+, %d0
	addq.l #0x8, %d1
	subq.l #0x1, %d0
L001ac:
	tst.l %d0
	bne.s L0019c
	move.l (%a7)+, %d1
	move.l (%a7)+, %d0
	rts
L001b6:
	move.l G.49d0(%a5), %d0
	lea.l (%a5, %d0.l), %a0
	move.l %a0, G.49d0(%a5)
	move.l %a7, G.49d4(%a5)
	move.l %a7, G.49cc(%a5)
	move.l #0xffffff04, -(%a7)
	bsr.s _stkcheck
	addq.l #0x4, %a7
	rts

_stkchec:
_stkcheck:			| 0x001d6
	move.l 0x4(%a7), %d0
	move.l %a0, -(%a7)
	lea.l (%a7, %d0.l), %a0
	cmpa.l G.49cc(%a5), %a0
	bcc.s L001f0
	cmpa.l G.49d0(%a5), %a0
	bcs.s L001f4
	move.l %a0, G.49cc(%a5)
L001f0:
	movea.l (%a7)+, %a0
	rts
L001f4:
	lea.l L0022a(%pc), %a0	| "**** stack overflow ****\015"
	bsr.s L00218
	move.l #0x101, -(%a7)
	jsr JT._exit(%a5)

stacksiz:			| 0x00204
	move.l G.49d4(%a5), %d0
	sub.l G.49cc(%a5), %d0
	rts

freemem:			| 0x0020e
	move.l G.49cc(%a5), %d0
	sub.l G.49d0(%a5), %d0
	rts
L00218:
	move.w %d1, -(%a7)
	moveq #100,%d1
	moveq #2,%d0
	trap #0
	.short 0x8c	| I$WritLn
	move.w (%a7)+, %d1
	rts
	.byte 0x4a,0xfb,0x00,0x38
L0022a:
	.byte 0x2a,0x2a,0x2a,0x2a,0x20,0x73,0x74,0x61,0x63,0x6b,0x20,0x6f,0x76,0x65,0x72,0x66	| **** stack overf
	.byte 0x6c,0x6f,0x77,0x20,0x2a,0x2a,0x2a,0x2a,0x0d,0x00	| low ****\015\000
L00244:
	.byte 0x2a,0x2a,0x2a,0x2a,0x20,0x5f,0x69,0x6f,0x62,0x69,0x6e,0x69,0x74,0x20,0x65,0x72	| **** _iobinit er
	.byte 0x72,0x6f,0x72,0x20,0x2a,0x2a,0x2a,0x2a,0x0d,0x00	| ror ****\015\000

evnull:			| 0x0025e
	ori.b #0x0, %d0

POSDIV:			| 0x00262
	cmpi.l #0xffff, %d2
	bhi.s L00282
	movea.w %d1, %a1
	clr.w %d1
	swap %d1
	divu.w %d2, %d1
	move.l %d1, %d0
	swap %d1
	move.w %a1, %d0
	divu.w %d2, %d0
	move.w %d0, %d1
	clr.w %d0
	swap %d0
	rts
L00282:
	move.l %d1, %d0
	clr.w %d0
	swap %d0
	swap %d1
	clr.w %d1
	movea.l %d2, %a1
	moveq #15,%d2
L00290:
	add.l %d1, %d1
	addx.l %d0, %d0
	cmpa.l %d0, %a1
	bhi.s L0029c
	sub.l %a1, %d0
	addq.w #0x1, %d1
L0029c:
	dbf d2,L00290
	rts

ULMULT:			| 0x002a2
	move.l %d2, -(%a7)
	move.l %d1, %d2
	move.l %d0, %d1
	move.l %d2, %d0
	mulu.w %d1, %d2
	movea.l %d2, %a0
	move.l %d0, %d2
	swap %d2
	mulu.w %d1, %d2
	swap %d1
	mulu.w %d1, %d0
	add.l %d2, %d0
	swap %d0
	clr.w %d0
	adda.l %d0, %a0
	move.l %a0, %d0
	move.l (%a7)+, %d2
	rts

ULMODT:			| 0x002c6
	move.l %d2, -(%a7)
	move.l %d1, %d2
	move.l %d0, %d1
	jsr POSDIV(%pc)
	move.l (%a7)+, %d2
	rts

ULDIVT:			| 0x002d4
	move.l %d2, -(%a7)
	move.l %d1, %d2
	move.l %d0, %d1
	jsr POSDIV(%pc)
	move.l %d1, %d0
	move.l (%a7)+, %d2
	rts

LMODT:			| 0x002e4
	move.l %d2, -(%a7)
	move.l %d1, %d2
	move.l %d0, %d1
	tst.l %d2
	bge.s L002f0
	neg.l %d2
L002f0:
	moveq #0,%d0
	tst.l %d1
	bge.s L002fa
	neg.l %d1
	not.l %d0
L002fa:
	movea.l %d0, %a0
	jsr POSDIV(%pc)
	move.w %a0, %d2
	beq.s L00306
	neg.l %d0
L00306:
	move.l (%a7)+, %d2
	rts

LDIVT:			| 0x0030a
	move.l %d2, -(%a7)
	move.l %d1, %d2
	move.l %d0, %d1
	moveq #0,%d0
	tst.l %d2
	bge.s L0031a
	neg.l %d2
	not.l %d0
L0031a:
	tst.l %d1
	bge.s L00322
	neg.l %d1
	not.l %d0
L00322:
	movea.l %d0, %a0
	jsr POSDIV(%pc)
	move.l %a0, %d2
	beq.s L0032e
	neg.l %d1
L0032e:
	move.l %d1, %d0
	move.l (%a7)+, %d2
	rts
