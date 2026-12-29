CCaption..ICaption:			| 0x1e548
	link.w %a6, #0xfff8
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	movea.l %a3, %a2
	move.l 0x10(%a6), 0xc(%a2)
	moveq #30,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	beq.s L1e57c
	move.l %d0, -0x4(%a6)
	lea.l G.2f3c(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
L1e57c:
	move.l -0x8(%a6), %d0
	move.l %d0, 0x4d6(%a2)
	move.l %d0, 0x10(%a2)
	move.l %a4, 0x4de(%a2)
	moveq #0,%d0
	move.l %d0, 0x4e2(%a2)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CCaption..GetCaptionRect:			| 0x1e5a0
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l G.022a(%a5), %a0
	move.w 0x5a(%a0), %d0
	ext.l %d0
	addi.l #0xfffffec0, %d0
	bpl.s L1e5c0
	addq.l #0x1, %d0
L1e5c0:
	asr.l #0x1, %d0
	movea.l 0xc(%a6), %a2
	move.w %d0, (%a2)
	addi.w #0x140, %d0
	move.w %d0, 0x4(%a2)
	move.w #0xc1, 0x6(%a2)
	move.w 0x6(%a2), %d0
	movea.l G.3afc(%a5), %a3
	move.w 0x10(%a3), %d1
	add.w 0x12(%a3), %d1
	asl.w #0x2, %d1
	sub.w %d1, %d0
	subq.w #0x6, %d0
	move.w %d0, 0x2(%a2)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CCaption..StartCaption:			| 0x1e5fc
	link.w %a6, #0xffdc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	move.l 0x14(%a6), %d4
	lea.l G.1c82(%a5), %a0
	move.l %a0, -0x8(%a6)
	lea.l G.29a2(%a5), %a0
	move.l %a0, -0x4(%a6)
	movea.l 0x8(%a6), %a2
	move.l 0x1c(%a6), 0x4da(%a2)
	move.w %d4, 0x51a(%a2)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d5, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, G.3af8(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d3, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, G.3af0(%a5)
	pea.l -0x18(%a6)
	move.l %a2, -(%a7)
	jsr CCaption..GetCaptionRect(%pc)
	move.w -0x12(%a6), %d0
	ext.l %d0
	move.w -0x16(%a6), %d1
	ext.l %d1
	sub.l %d1, %d0
	movea.l G.3afc(%a5), %a2
	move.w 0x10(%a2), %d1
	ext.l %d1
	move.w 0x12(%a2), %d2
	ext.l %d2
	add.l %d2, %d1
	add.l %d1, %d0
	movea.l G.022a(%a5), %a0
	move.w 0x5a(%a0), %d1
	ext.l %d1
	jsr JT.ULMULT(%a5)
	move.l %d0, -0xc(%a6)
	move.l 0x10(%a6), %d0
	bne.s L1e6e6
	clr.l -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	move.l -0xc(%a6), -(%a7)
	movea.l 0x8(%a6), %a0
	move.w 0x51a(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, 0x10(%a6)
	tst.l %d0
	bne.s L1e6da
	pea.l G.337a(%a5)	| "Caption: Not enough memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L1e6da:
	moveq #1,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x4e6(%a0)
	bra.s L1e6f0
L1e6e6:
	moveq #0,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x4e6(%a0)
L1e6f0:
	movea.l G.022a(%a5), %a0
	move.w 0x5a(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x12(%a6), %d0
	ext.l %d0
	move.w -0x16(%a6), %d1
	ext.l %d1
	sub.l %d1, %d0
	movea.l G.3afc(%a5), %a2
	move.w 0x10(%a2), %d1
	ext.l %d1
	move.w 0x12(%a2), %d2
	ext.l %d2
	add.l %d2, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	movea.l 0x8(%a6), %a2
	lea.l 0x51a(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l 0x10(%a6), -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0x10(%a0), -(%a7)
	jsr JT.CGrafport..Create(%a5)
	lea.l -0x18(%a6), %a0
	lea.l -0x20(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	moveq #3,%d0
	move.w %d0, -0x1e(%a6)
	movea.l G.3afc(%a5), %a3
	move.w 0x10(%a3), %d1
	add.w 0x12(%a3), %d1
	asl.w #0x2, %d1
	add.w %d0, %d1
	move.w %d1, -0x1a(%a6)
	movea.l 0x8(%a6), %a0
	move.l 0xc(%a0), -(%a7)
	pea.l -0x20(%a6)
	move.l 0x10(%a0), -(%a7)
	movea.l 0x18(%a6), %a1
	move.l 0xc(%a1), -(%a7)
	move.l 0x4de(%a0), -(%a7)
	clr.l -(%a7)
	move.l %a0, -(%a7)
	jsr CScrollList..IScrollList(%pc)
	move.w -0x16(%a6), %d0
	ext.l %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x254(%a0)
	clr.l -(%a7)
	movea.l 0x10(%a0), %a1
	moveq #18,%d0
	adda.l %d0, %a1
	move.l %a1, -(%a7)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetSResource(%a5)
	move.l %d0, -0x24(%a6)
	move.w (%a2), %d0
	ext.l %d0
	asl.l #0x1, %d0
	addi.l #0xc3000000, %d0
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l %d0, (%a0)
	move.w (%a2), %d0
	ext.l %d0
	asl.l #0x7, %d0
	moveq #24,%d1
	asl.l %d1, %d0
	ori.l #0x80ffff00, %d0
	ori.l #0xff, %d0
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l %d0, (%a0)
	movea.l 0x8(%a6), %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, %d5
L1e80c:
	movea.l 0x8(%a6), %a2
	move.w 0x30(%a2), %d0
	ext.l %d0
	addq.l #0x8, %d0
	move.l %d5, %d3
	cmp.l %d3, %d0
	ble.w L1e8da
	movea.l -0x24(%a6), %a3
	addq.w #0x4, %a3
	move.l %d3, %d1
	mulu.w #0x3, %d3
	swap %d1
	mulu.w #0x3, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d3
	addq.l #0x1, %d3
	adda.l %d3, %a3
	move.b (%a3), %d1
	moveq #0,%d0
	move.b %d1, %d0
	andi.l #0xff, %d0
	asl.l #0x8, %d0
	movea.l %d0, %a4
	move.l %d5, %d2
	move.l %d2, %d3
	mulu.w #0x3, %d2
	swap %d3
	mulu.w #0x3, %d3
	swap %d3
	clr.w %d3
	add.l %d3, %d2
	movea.l -0x24(%a6), %a0
	addq.w #0x4, %a0
	add.l %a0, %d2
	movea.l %d2, %a0
	move.b (%a0), %d2
	moveq #0,%d1
	move.b %d2, %d1
	andi.l #0xff, %d1
	moveq #16,%d2
	asl.l %d2, %d1
	movea.l %d1, %a3
	move.w 0x51a(%a2), %d0
	ext.l %d0
	asl.l #0x7, %d0
	add.l %d5, %d0
	moveq #64,%d1
	jsr JT.LMODT(%a5)
	moveq #24,%d2
	asl.l %d2, %d0
	ori.l #0x80000000, %d0
	move.l %a3, %d1
	or.l %d0, %d1
	move.l %a4, %d0
	or.l %d1, %d0
	movea.l -0x24(%a6), %a0
	addq.w #0x4, %a0
	move.l %d5, %d2
	move.l %d2, %d3
	mulu.w #0x3, %d2
	swap %d3
	mulu.w #0x3, %d3
	swap %d3
	clr.w %d3
	add.l %d3, %d2
	addq.l #0x2, %d2
	adda.l %d2, %a0
	move.b (%a0), %d2
	moveq #0,%d1
	move.b %d2, %d1
	andi.l #0xff, %d1
	or.l %d1, %d0
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l %d0, (%a0)
	addq.l #0x1, %d5
	bra.w L1e80c
L1e8da:
	movea.l 0x8(%a6), %a0
	move.w 0x2e(%a0), %d0
	ext.l %d0
	move.l %d0, %d5
L1e8e6:
	movea.l 0x8(%a6), %a2
	move.w 0x2e(%a2), %d0
	ext.l %d0
	addq.l #0x8, %d0
	move.l %d5, %d3
	cmp.l %d3, %d0
	ble.w L1e9b4
	movea.l -0x24(%a6), %a3
	addq.w #0x4, %a3
	move.l %d3, %d1
	mulu.w #0x3, %d3
	swap %d1
	mulu.w #0x3, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d3
	addq.l #0x1, %d3
	adda.l %d3, %a3
	move.b (%a3), %d1
	moveq #0,%d0
	move.b %d1, %d0
	andi.l #0xff, %d0
	asl.l #0x8, %d0
	movea.l %d0, %a4
	move.l %d5, %d2
	move.l %d2, %d3
	mulu.w #0x3, %d2
	swap %d3
	mulu.w #0x3, %d3
	swap %d3
	clr.w %d3
	add.l %d3, %d2
	movea.l -0x24(%a6), %a0
	addq.w #0x4, %a0
	add.l %a0, %d2
	movea.l %d2, %a0
	move.b (%a0), %d2
	moveq #0,%d1
	move.b %d2, %d1
	andi.l #0xff, %d1
	moveq #16,%d2
	asl.l %d2, %d1
	movea.l %d1, %a3
	move.w 0x51a(%a2), %d0
	ext.l %d0
	asl.l #0x7, %d0
	add.l %d5, %d0
	moveq #64,%d1
	jsr JT.LMODT(%a5)
	moveq #24,%d2
	asl.l %d2, %d0
	ori.l #0x80000000, %d0
	move.l %a3, %d1
	or.l %d0, %d1
	move.l %a4, %d0
	or.l %d1, %d0
	movea.l -0x24(%a6), %a0
	addq.w #0x4, %a0
	move.l %d5, %d2
	move.l %d2, %d3
	mulu.w #0x3, %d2
	swap %d3
	mulu.w #0x3, %d3
	swap %d3
	clr.w %d3
	add.l %d3, %d2
	addq.l #0x2, %d2
	adda.l %d2, %a0
	move.b (%a0), %d2
	moveq #0,%d1
	move.b %d2, %d1
	andi.l #0xff, %d1
	or.l %d1, %d0
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l %d0, (%a0)
	addq.l #0x1, %d5
	bra.w L1e8e6
L1e9b4:
	movea.l 0x8(%a6), %a0
	move.w 0x32(%a0), %d0
	ext.l %d0
	move.l %d0, %d5
L1e9c0:
	movea.l 0x8(%a6), %a2
	move.w 0x32(%a2), %d0
	ext.l %d0
	addq.l #0x8, %d0
	move.l %d5, %d3
	cmp.l %d3, %d0
	ble.w L1ea8e
	movea.l -0x24(%a6), %a3
	addq.w #0x4, %a3
	move.l %d3, %d1
	mulu.w #0x3, %d3
	swap %d1
	mulu.w #0x3, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d3
	addq.l #0x1, %d3
	adda.l %d3, %a3
	move.b (%a3), %d1
	moveq #0,%d0
	move.b %d1, %d0
	andi.l #0xff, %d0
	asl.l #0x8, %d0
	movea.l %d0, %a4
	move.l %d5, %d2
	move.l %d2, %d3
	mulu.w #0x3, %d2
	swap %d3
	mulu.w #0x3, %d3
	swap %d3
	clr.w %d3
	add.l %d3, %d2
	movea.l -0x24(%a6), %a0
	addq.w #0x4, %a0
	add.l %a0, %d2
	movea.l %d2, %a0
	move.b (%a0), %d2
	moveq #0,%d1
	move.b %d2, %d1
	andi.l #0xff, %d1
	moveq #16,%d2
	asl.l %d2, %d1
	movea.l %d1, %a3
	move.w 0x51a(%a2), %d0
	ext.l %d0
	asl.l #0x7, %d0
	add.l %d5, %d0
	moveq #64,%d1
	jsr JT.LMODT(%a5)
	moveq #24,%d2
	asl.l %d2, %d0
	ori.l #0x80000000, %d0
	move.l %a3, %d1
	or.l %d0, %d1
	move.l %a4, %d0
	or.l %d1, %d0
	movea.l -0x24(%a6), %a0
	addq.w #0x4, %a0
	move.l %d5, %d2
	move.l %d2, %d3
	mulu.w #0x3, %d2
	swap %d3
	mulu.w #0x3, %d3
	swap %d3
	clr.w %d3
	add.l %d3, %d2
	addq.l #0x2, %d2
	adda.l %d2, %a0
	move.b (%a0), %d2
	moveq #0,%d1
	move.b %d2, %d1
	andi.l #0xff, %d1
	or.l %d1, %d0
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l %d0, (%a0)
	addq.l #0x1, %d5
	bra.w L1e9c0
L1ea8e:
	movea.l -0x8(%a6), %a0
	lea.l G.1c82(%a5), %a1
	suba.l %a1, %a0
	move.l %a0, %d0
	bpl.s L1ea9e
	addq.l #0x3, %d0
L1ea9e:
	asr.l #0x2, %d0
	move.l %d0, %d6
	moveq #8,%d1
	jsr JT.LMODT(%a5)
	tst.l %d0
	beq.s L1eabe
	move.l %d6, %d0
	bpl.s L1eab2
	addq.l #0x7, %d0
L1eab2:
	asr.l #0x3, %d0
	addq.l #0x1, %d0
	asl.l #0x3, %d0
	sub.l %d6, %d0
	move.l %d0, %d6
	bra.s L1eac2
L1eabe:
	moveq #0,%d0
	move.l %d0, %d6
L1eac2:
	moveq #0,%d0
	move.l %d0, %d5
L1eac6:
	move.l %d5, %d0
	cmp.l %d6, %d0
	bge.s L1eade
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l #0x10000000, (%a0)
	addq.l #0x1, %d5
	bra.s L1eac6
L1eade:
	move.w -0x16(%a6), %d0
	ext.l %d0
	subq.l #0x3, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	moveq #8,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l 0x8(%a6), %a2
	lea.l 0x51a(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.w -0x16(%a6), %d0
	ext.l %d0
	subq.l #0x3, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	moveq #8,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	clr.l -(%a7)
	move.w (%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	lea.l G.1c82(%a5), %a0
	move.l %a0, -0x8(%a6)
	movea.l 0x8(%a6), %a0
	move.w 0x2c8(%a0), %d0
	ext.l %d0
	move.w 0x2c4(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, %d6
	move.l 0x10(%a6), -0x10(%a6)
	andi.l #0xffffff, -0x10(%a6)
	moveq #0,%d0
	move.l %d0, %d5
L1eb7a:
	move.l %d5, %d0
	cmp.l %d6, %d0
	bge.s L1ebca
	moveq #0,%d0
	move.l %d0, %d7
L1eb84:
	cmpi.l #0x7, %d7
	bge.s L1eb9e
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l #0x10000000, (%a0)
	addq.l #0x1, %d7
	bra.s L1eb84
L1eb9e:
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x180, %d0
	swap %d1
	mulu.w #0x180, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l -0x10(%a6), %d0
	ori.l #0x40000000, %d0
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l %d0, (%a0)
	addq.l #0x1, %d5
	bra.s L1eb7a
L1ebca:
	movea.l 0x8(%a6), %a2
	lea.l 0x254(%a2), %a2
	move.l (%a2), -(%a7)
	clr.l -(%a7)
	move.l %d6, -(%a7)
	moveq #8,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l 0x8(%a6), %a3
	lea.l 0x51a(%a3), %a3
	move.w (%a3), %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.l (%a2), -(%a7)
	clr.l -(%a7)
	move.l %d6, -(%a7)
	moveq #8,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	clr.l -(%a7)
	move.w (%a3), %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	lea.l G.1c82(%a5), %a0
	move.l %a0, -0x8(%a6)
	moveq #0,%d0
	move.l %d0, %d5
L1ec38:
	move.l %d5, %d0
	cmp.l %d6, %d0
	bge.s L1ec50
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l #0xc0081313, (%a0)
	addq.l #0x1, %d5
	bra.s L1ec38
L1ec50:
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l %d6, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x6a(%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l %d6, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	clr.l -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x6a(%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	lea.l G.1c82(%a5), %a0
	move.l %a0, -0x8(%a6)
	moveq #0,%d0
	move.l %d0, %d5
L1eca6:
	move.l %d5, %d0
	cmp.l %d6, %d0
	bge.s L1ecbe
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l #0x78000400, (%a0)
	addq.l #0x1, %d5
	bra.s L1eca6
L1ecbe:
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #6,%d0
	move.l %d0, -(%a7)
	move.l %d6, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l 0x8(%a6), %a2
	lea.l 0x51a(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #6,%d0
	move.l %d0, -(%a7)
	move.l %d6, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	clr.l -(%a7)
	move.w (%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	lea.l G.1c82(%a5), %a0
	move.l %a0, -0x8(%a6)
	moveq #0,%d0
	move.l %d0, %d5
L1ed34:
	move.l %d6, %d0
	subq.l #0x1, %d0
	cmp.l %d5, %d0
	ble.s L1ed68
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l #0xc1800101, (%a0)
	movea.l 0x8(%a6), %a0
	move.w 0x51a(%a0), %d0
	ext.l %d0
	ori.l #0xc2000000, %d0
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l %d0, (%a0)
	addq.l #0x1, %d5
	bra.s L1ed34
L1ed68:
	movea.l 0x8(%a6), %a2
	lea.l 0x51a(%a2), %a2
	move.w (%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	ori.l #0xc2000000, %d0
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l %d0, (%a0)
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %d6, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x6a(%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %d6, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	clr.l -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x6a(%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	move.w (%a2), %d1
	cmp.w %d1, %d0
	bne.s L1ee3a
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	moveq #12,%d0
	move.l %d0, -(%a7)
	moveq #9,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #11,%d0
	move.l %d0, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	bra.s L1ee86
L1ee3a:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	moveq #12,%d0
	move.l %d0, -(%a7)
	moveq #9,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #11,%d0
	move.l %d0, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
L1ee86:
	moveq #-1,%d0
	movea.l 0x8(%a6), %a2
	move.l %d0, 0x260(%a2)
	clr.w %d0
	move.w %d0, 0x222(%a2)
	clr.w %d0
	move.w %d0, 0x220(%a2)
	clr.w %d0
	move.w %d0, 0x22a(%a2)
	clr.w %d0
	move.w %d0, 0x228(%a2)
	movea.l 0x4da(%a2), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, 0x250(%a2)
	moveq #0,%d0
	move.l %d0, 0x24c(%a2)
	lea.l 0x2c2(%a2), %a2
	lea.l -0x18(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.l (%a2)+, (%a0)+
	movea.l 0x8(%a6), %a2
	lea.l 0x254(%a2), %a2
	move.l (%a2), %d0
	add.w %d0, -0x16(%a6)
	move.l (%a2), %d0
	add.w %d0, -0x12(%a6)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr CText..ResetLCT(%pc)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l 0x8(%a6), -(%a7)
	movea.l 0x8(%a6), %a0
	movea.l (%a0), %a1
	movea.l 0x34(%a1), %a1
	jsr (%a1)
	moveq #1,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x4e2(%a0)
	movea.l G.34c4(%a5), %a1
	move.l %a0, 0x356(%a1)
	moveq #22,%d0
	movea.l G.34c4(%a5), %a1
	move.w %d0, 0x40e(%a1)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.w 0x2e(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr CText..DrawPage(%pc)
	moveq #6,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x258(%a0)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x18(%a7), %a7
	jmp (%a0)

CCaption..DoCommand:			| 0x1ef48
	link.w %a6, #0xfff8
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L1ef76
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L1ef76
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L1ef76
	cmpi.l #0x101, %d0
	beq.s L1ef8c
	bra.s L1efa6
L1ef76:
	move.l %d3, -(%a7)
	movea.l %a3, %a2
	move.l 0xc(%a2), -(%a7)
	movea.l 0xc(%a2), %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	bra.s L1efae
L1ef8c:
	move.l #0x102, -(%a7)
	movea.l %a3, %a2
	move.l 0xc(%a2), -(%a7)
	movea.l 0xc(%a2), %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	bra.s L1efae
L1efa6:
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr CScrollList..DoCommand(%pc)
L1efae:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CCaption..CloseCaption:			| 0x1efba
	link.w %a6, #0xffe8
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	movea.l 0x8(%a6), %a0
	tst.l 0x4e2(%a0)
	bne.s L1efe8
	jmp L1f22c(%pc)
L1efe8:
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a2), %d0
	movea.l G.34c4(%a5), %a0
	move.l %d0, 0x356(%a0)
	lea.l 0x2c2(%a2), %a2
	move.w (%a2), %d0
	movea.l 0xc(%a6), %a3
	move.w %d0, (%a3)
	movea.l 0x8(%a6), %a0
	move.w 0x2c6(%a0), %d0
	move.w %d0, 0x4(%a3)
	movea.l %a0, %a4
	lea.l 0x2c4(%a4), %a4
	move.w (%a4), %d0
	movea.l %a0, %a3
	lea.l 0x254(%a3), %a3
	move.l (%a3), %d1
	add.w %d1, %d0
	movea.l 0xc(%a6), %a1
	move.w %d0, 0x2(%a1)
	move.l %a2, -0x4(%a6)
	movea.l %a0, %a2
	lea.l 0x2c8(%a2), %a2
	move.w (%a2), %d0
	move.l (%a3), %d1
	add.w %d1, %d0
	move.w %d0, 0x6(%a1)
	movea.l -0x4(%a6), %a1
	lea.l -0x18(%a6), %a0
	move.l (%a1)+, (%a0)+
	move.l (%a1)+, (%a0)+
	move.l (%a3), %d0
	move.w %d0, %d3
	subq.w #0x2, %d3
	add.w %d3, -0x16(%a6)
	addq.w #0x2, %d0
	add.w %d0, -0x12(%a6)
	pea.l -0x10(%a6)
	move.l 0x8(%a6), -(%a7)
	jsr CCaption..GetCaptionRect(%pc)
	lea.l G.1c82(%a5), %a0
	move.l %a0, -0x8(%a6)
	move.w (%a2), %d0
	ext.l %d0
	move.w (%a4), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, %d5
	moveq #0,%d0
	move.l %d0, %d4
L1f07e:
	move.l %d4, %d0
	cmp.l %d5, %d0
	bge.s L1f0b6
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l #0xc1800101, (%a0)
	movea.l 0x8(%a6), %a0
	move.w 0x51a(%a0), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	ori.l #0xc2000000, %d0
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L1f07e
L1f0b6:
	move.w -0xe(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %d5, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x6a(%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.w -0xe(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %d5, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	clr.l -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x6a(%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	lea.l G.1c82(%a5), %a0
	move.l %a0, -0x8(%a6)
	moveq #32,%d0
	move.l %d0, %d5
	moveq #0,%d0
	move.l %d0, %d4
L1f110:
	move.l %d4, %d0
	cmp.l %d5, %d0
	bge.s L1f128
	movea.l -0x8(%a6), %a0
	addq.l #0x4, -0x8(%a6)
	move.l #0x10000000, (%a0)
	addq.l #0x1, %d4
	bra.s L1f110
L1f128:
	clr.w %d0
	movea.l 0xc(%a6), %a2
	move.w %d0, (%a2)
	movea.l G.022a(%a5), %a0
	move.w 0x5a(%a0), %d0
	move.w %d0, 0x4(%a2)
	move.w 0x2(%a2), %d0
	ext.l %d0
	subq.l #0x3, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	moveq #8,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l 0x8(%a6), %a3
	lea.l 0x51a(%a3), %a3
	move.w (%a3), %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.w 0x2(%a2), %d0
	ext.l %d0
	subq.l #0x3, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	moveq #8,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	clr.l -(%a7)
	move.w (%a3), %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.w 0x6(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	moveq #8,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.w (%a3), %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.w 0x6(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	moveq #8,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	clr.l -(%a7)
	move.w (%a3), %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	movea.l 0x8(%a6), %a0
	tst.l 0x4e6(%a0)
	beq.s L1f22c
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	clr.l -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
L1f22c:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CCaption..ListSelection:			| 0x1f238
	link.w %a6, #0xfeb4
	move.l %a2, -(%a7)
	move.l 0x10(%a6), -(%a7)
	move.w 0xc(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x130(%a6)
	pea.l -0x14c(%a6)
	move.l 0x8(%a6), -(%a7)
	jsr CText..GetWord(%pc)
	move.w -0x14c(%a6), %d0
	bne.s L1f2ac
	pea.l -0x130(%a6)
	pea.l -0x30(%a6)
	movea.l G.34c4(%a5), %a0
	move.l 0x424(%a0), -(%a7)
	jsr JT.CFlexion..FindClosestWord(%a5)
	tst.l %d0
	bne.s L1f27a
	bra.s L1f2ac
L1f27a:
	movea.l G.34c4(%a5), %a0
	move.l 0x3da(%a0), -(%a7)
	pea.l -0x30(%a6)
	moveq #48,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	move.l #0x103, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a2), -(%a7)
	movea.l 0xc(%a2), %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
L1f2ac:
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CCaption..ReadBlock:			| 0x1f2b8
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l #0x914, -(%a7)
	move.l %d3, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	movea.l %a3, %a0
	move.l 0x4da(%a0), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)
