CDiscAnimation..Signal:			| 0x1f2fe
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	cmpi.l #0x7cf, %d3
	bne.s L1f340
	movea.l %a2, %a0
	move.w 0x44(%a0), %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	beq.s L1f32c
	movea.l %a2, %a0
	addq.b #0x1, 0x42(%a0)
	bra.s L1f340
L1f32c:
	movea.l %a2, %a0
	move.w 0x44(%a0), %d0
	ext.l %d0
	moveq #16,%d1
	and.l %d1, %d0
	beq.s L1f340
	movea.l %a2, %a0
	addq.b #0x1, 0x43(%a0)
L1f340:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CDiscAnimation..IAnimation:			| 0x1f34c
	link.w %a6, #0xfff0
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	movea.l 0x10(%a6), %a4
	move.l 0x18(%a6), %d5
	movea.l %a3, %a2
	move.l %d5, 0xc(%a2)
	move.l 0x1c(%a6), 0x4(%a2)
	moveq #0,%d0
	move.l %d0, 0x3a(%a2)
	moveq #0,%d0
	move.l %d0, 0x3e(%a2)
	move.l 0x14(%a6), %d0
	beq.s L1f38a
	move.l 0x14(%a6), 0x24(%a2)
	bra.s L1f3b6
L1f38a:
	moveq #30,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x10(%a6)
	tst.l %d0
	beq.s L1f3a6
	move.l %d0, -0x8(%a6)
	lea.l G.2f3c(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
L1f3a6:
	move.l -0x10(%a6), %d0
	movea.l %a3, %a2
	move.l %d0, 0x24(%a2)
	moveq #1,%d0
	move.l %d0, 0x3a(%a2)
L1f3b6:
	move.l %a4, %d0
	beq.s L1f3c2
	movea.l %a3, %a0
	move.l %a4, 0x28(%a0)
	bra.s L1f3ee
L1f3c2:
	moveq #30,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.s L1f3de
	move.l %d0, -0x4(%a6)
	lea.l G.2f3c(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
L1f3de:
	move.l -0xc(%a6), %d0
	movea.l %a3, %a2
	move.l %d0, 0x28(%a2)
	moveq #1,%d0
	move.l %d0, 0x3e(%a2)
L1f3ee:
	moveq #0,%d0
	move.l %d0, %d6
L1f3f2:
	move.l %d6, %d3
	moveq #2,%d0
	cmp.l %d0, %d3
	bge.s L1f40e
	moveq #0,%d0
	asl.l #0x2, %d3
	movea.l %a3, %a0
	moveq #44,%d1
	adda.l %d1, %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d6
	bra.s L1f3f2
L1f40e:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x14(%a2)
	move.l %d4, 0x10(%a2)
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x18(%a7), %a7
	jmp (%a0)

CDiscAnimation..PrepareAnimation:			| 0x1f428
	link.w %a6, #0xfff0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d5
	move.l 0x14(%a6), %d6
	movea.l 0x10(%a6), %a2
	move.w 0x4(%a2), %d0
	sub.w (%a2), %d0
	move.w %d0, -0xc(%a6)
	move.w 0x6(%a2), %d0
	sub.w 0x2(%a2), %d0
	move.w %d0, -0xa(%a6)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	movea.l %a4, %a0
	tst.l 0x3a(%a0)
	beq.s L1f4e4
	move.w -0xc(%a6), %d0
	muls.w -0xa(%a6), %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	move.l 0x10(%a0), -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x4(%a6)
	tst.l %d0
	bne.s L1f49e
	pea.l G.3322(%a5)	| "CDiscAnimation : Cannot allocate memory\015"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L1f49e:
	move.w -0xc(%a6), %d3
	move.w %d3, %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0xa(%a6), %d4
	move.w %d4, %d0
	ext.l %d0
	move.l %d0, -(%a7)
	muls.w %d4, %d3
	move.l %d3, -(%a7)
	movea.l %a4, %a2
	move.l 0x10(%a2), -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	move.l 0x24(%a2), -(%a7)
	jsr JT.CGrafport..Create(%a5)
	clr.l -(%a7)
	movea.l 0x24(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0x24(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
L1f4e4:
	movea.l %a4, %a0
	tst.l 0x3e(%a0)
	beq.s L1f55c
	move.w -0xc(%a6), %d0
	muls.w -0xa(%a6), %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	move.l 0x10(%a0), -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x4(%a6)
	tst.l %d0
	bne.s L1f516
	pea.l G.3322(%a5)	| "CDiscAnimation : Cannot allocate memory\015"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L1f516:
	move.w -0xc(%a6), %d3
	move.w %d3, %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0xa(%a6), %d4
	move.w %d4, %d0
	ext.l %d0
	move.l %d0, -(%a7)
	muls.w %d4, %d3
	move.l %d3, -(%a7)
	movea.l %a4, %a2
	move.l 0x10(%a2), -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	move.l 0x28(%a2), -(%a7)
	jsr JT.CGrafport..Create(%a5)
	clr.l -(%a7)
	movea.l 0x28(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0x28(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
L1f55c:
	moveq #0,%d0
	move.l %d0, %d7
L1f560:
	cmpi.l #0x2, %d7
	bge.s L1f5c0
	move.l %d6, %d0
	move.l #0x914, %d1
	jsr JT.LDIVT(%a5)
	movea.l %d0, %a2
	move.l %d6, %d0
	move.l #0x914, %d1
	jsr JT.LMODT(%a5)
	move.l %d0, %d1
	bgt.s L1f58a
	moveq #0,%d1
	bra.s L1f58c
L1f58a:
	moveq #1,%d1
L1f58c:
	move.l %d1, %d1
	move.l %a2, %d0
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %d5, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d7, %d1
	asl.l #0x2, %d1
	movea.l %a4, %a0
	moveq #44,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	tst.l %d0
	bne.s L1f5bc
	pea.l G.32f8(%a5)	| "CDiscAnimation : Cannot allocate memory for load buffers\015"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L1f5bc:
	addq.l #0x1, %d7
	bra.s L1f560
L1f5c0:
	move.l #0x914, -(%a7)
	move.l %d5, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a4, %a0
	move.l %d0, 0x20(%a0)
	tst.l %d0
	bne.s L1f5e4
	pea.l G.32be(%a5)	| "CDiscAnimation : Cannot allocate memory for clut\015"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L1f5e4:
	movea.l %a4, %a2
	move.l 0x24(%a2), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l 0x10(%a6), %a3
	move.w 0x2(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0xa(%a6), %d3
	ext.l %d3
	move.l %d3, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l 0x10(%a2), %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..InsertGrafport(%a5)
	move.l 0x28(%a2), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.w 0x2(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %d3, -(%a7)
	clr.l -(%a7)
	move.l 0x10(%a2), %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..InsertGrafport(%a5)
	move.l %a2, G.3246(%a5)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CDiscAnimation..FreeAnimation:			| 0x1f65c
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l %a2, -(%a7)
	jsr CDiscAnimation..DoStopAnimation(%pc)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CDiscAnimation..ResetAnimationPcb:			| 0x1f68c
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x44(%a2)
	move.w #0x7cf, 0x46(%a2)
	moveq #1,%d0
	move.l %d0, 0x48(%a2)
	move.l %d4, 0x4c(%a2)
	move.w %d4, 0x50(%a2)
	lea.l 0x3de(%a2), %a2
	movea.l %a3, %a0
	move.l %a2, 0x52(%a0)
	move.l %a2, 0x56(%a0)
	move.l %a2, 0x5a(%a0)
	moveq #0,%d0
	move.l %d0, %d5
L1f6ce:
	cmpi.l #0x20, %d5
	bge.w L1f802
	move.l %d5, %d3
	move.l %d3, %d0
	mulu.w #0x1c, %d3
	swap %d0
	mulu.w #0x1c, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a3, %a2
	moveq #94,%d0
	adda.l %d0, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	clr.b (%a0)
	clr.w %d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l %a3, %a0
	moveq #94,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.w %d0, 0x4(%a0)
	moveq #0,%d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l %a3, %a0
	moveq #94,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, 0x6(%a0)
	moveq #0,%d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l %a3, %a0
	moveq #94,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, 0x12(%a0)
	moveq #0,%d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l %a3, %a0
	moveq #94,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, 0x18(%a0)
	moveq #0,%d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l %a3, %a0
	moveq #94,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, 0xa(%a0)
	moveq #0,%d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l %a3, %a0
	moveq #94,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, 0xe(%a0)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	moveq #94,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	move.l %d5, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	lea.l 0x3de(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d5
	bra.w L1f6ce
L1f802:
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CDiscAnimation..SetAnimationPcl:			| 0x1f80e
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	movea.l 0x10(%a6), %a4
	move.l 0x14(%a6), %d5
	movea.l %a3, %a2
	moveq #1,%d0
	move.l %d5, %d3
	asl.l %d3, %d0
	or.l %d0, 0x4c(%a2)
	move.l %d3, %d0
	mulu.w #0x1c, %d3
	swap %d0
	mulu.w #0x1c, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	moveq #94,%d0
	adda.l %d0, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l %a4, 0xa(%a0)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	moveq #94,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l %d4, 0xe(%a0)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	moveq #94,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	clr.b (%a0)
	moveq #0,%d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l %a3, %a0
	moveq #94,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, 0x18(%a0)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	moveq #94,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	move.l %d5, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	lea.l 0x3de(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CDiscAnimation..IsAnimationFinished:			| 0x1f8f0
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	tst.l 0x36(%a2)
	beq.s L1f90a
	tst.l 0x14(%a2)
	bne.s L1f90e
L1f90a:
	moveq #1,%d0
	bra.s L1f924
L1f90e:
	movea.l %a3, %a0
	move.w 0x44(%a0), %d0
	ext.l %d0
	andi.l #0x100, %d0
	beq.s L1f922
	moveq #1,%d0
	bra.s L1f924
L1f922:
	moveq #0,%d0
L1f924:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CDiscAnimation..EorReceived:			| 0x1f930
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	move.b 0x42(%a0), %d0
	ble.s L1f94c
	movea.l %a2, %a0
	subq.b #0x1, 0x42(%a0)
	moveq #1,%d0
	bra.s L1f94e
L1f94c:
	moveq #0,%d0
L1f94e:
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CDiscAnimation..TriggerReceived:			| 0x1f958
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	move.b 0x43(%a0), %d0
	ble.s L1f974
	movea.l %a2, %a0
	subq.b #0x1, 0x43(%a0)
	moveq #1,%d0
	bra.s L1f976
L1f974:
	moveq #0,%d0
L1f976:
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CDiscAnimation..DoStopAnimation:			| 0x1f980
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	tst.l 0x14(%a0)
	bne.s L1f996
	bra.s L1f9f4
L1f996:
	move.l %a3, -(%a7)
	jsr CDiscAnimation..IsAnimationFinished(%pc)
	tst.l %d0
	bne.s L1f9d4
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x48(%a0)
L1f9a8:
	movea.l %a3, %a0
	move.w 0x44(%a0), %d0
	ext.l %d0
	andi.l #0x100, %d0
	bne.s L1f9ba
	bra.s L1f9a8
L1f9ba:
	movea.l %a3, %a0
	move.w 0x44(%a0), %d0
	ext.l %d0
	andi.l #0x8000, %d0
	beq.s L1f9d4
	pea.l G.328c(%a5)	| "error in ss_play\015"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L1f9d4:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x36(%a2)
	moveq #0,%d0
	move.l %d0, 0x14(%a2)
	tst.b 0x34(%a2)
	beq.s L1f9f4
	move.l 0x10(%a2), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SwitchOneLct(%a5)
L1f9f4:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CDiscAnimation..DoIdleAnimation:			| 0x1fa00
	link.w %a6, #0xfffc
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	tst.l 0x14(%a0)
	bne.s L1fa18
	jmp L1fb6e(%pc)
L1fa18:
	move.l %a3, -(%a7)
	jsr CDiscAnimation..IsAnimationFinished(%pc)
	tst.l %d0
	bne.s L1fa2c
	move.l %a3, -(%a7)
	jsr CDiscAnimation..EorReceived(%pc)
	tst.l %d0
	beq.s L1fa36
L1fa2c:
	move.l %a3, -(%a7)
	jsr CDiscAnimation..DoStopAnimation(%pc)
	bra.w L1fb6e
L1fa36:
	move.l %a3, -(%a7)
	jsr CDiscAnimation..TriggerReceived(%pc)
	tst.l %d0
	beq.w L1fb6e
	movea.l %a3, %a2
	movea.l 0x14(%a2), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l 0x14(%a2), %a0
	move.w 0x6(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	move.b 0x34(%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #44,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	movea.l G.2f38(%a5), %a0
	move.l 0x31c(%a0), -(%a7)
	jsr JT.CGrafport..Create(%a5)
	movea.l %a3, %a0
	move.w 0x1a(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x18(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l G.2f38(%a5), %a1
	movea.l 0x31c(%a1), %a2
	moveq #18,%d0
	move.l %a2, -0x4(%a6)
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.b 0x34(%a0), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #36,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	movea.l -0x4(%a6), %a0
	move.l %a0, -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SwitchOneLct(%a5)
	movea.l %a3, %a0
	move.b 0x34(%a0), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.b 0x34(%a0), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #44,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	movea.l %a3, %a0
	movea.l 0x14(%a0), %a1
	move.l 0x8(%a1), %d0
	move.l #0x914, %d1
	jsr JT.LDIVT(%a5)
	movea.l %d0, %a2
	movea.l %a3, %a0
	movea.l 0x14(%a0), %a1
	move.l 0x8(%a1), %d0
	move.l #0x914, %d1
	jsr JT.LMODT(%a5)
	move.l %d0, %d1
	bgt.s L1fb3a
	moveq #0,%d1
	bra.s L1fb3c
L1fb3a:
	moveq #1,%d1
L1fb3c:
	move.l %d1, %d1
	move.l %a2, %d0
	add.l %d1, %d0
	move.l %d0, %d1
	mulu.w #0x914, %d0
	swap %d1
	mulu.w #0x914, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CDiscAnimation..SetAnimationPcl(%pc)
	movea.l %a3, %a0
	move.b 0x34(%a0), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	move.b %d0, 0x34(%a0)
L1fb6e:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CDiscAnimation..GetCurrAnim:			| 0x1fb7a
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	move.l 0x14(%a0), %d0
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CDiscAnimation..PlayAnimation:			| 0x1fb94
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l %a3, -(%a7)
	jsr CDiscAnimation..DoStopAnimation(%pc)
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x36(%a0)
	move.b #0x1, 0x34(%a0)
	clr.b 0x42(%a0)
	clr.b 0x43(%a0)
	move.l 0x10(%a6), %d3
	move.l %d3, 0x14(%a0)
	moveq #12,%d0
	move.l %d0, -(%a7)
	move.l 0x14(%a0), -(%a7)
	move.l %d3, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #0,%d0
	move.l %d0, %d4
	addq.l #0x1, %d0
	move.l %d0, %d5
	moveq #8,%d1
	move.l %d1, -(%a7)
	movea.l %a3, %a0
	moveq #24,%d1
	adda.l %d1, %a0
	move.l %a0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a3, %a0
	move.l 0xc(%a0), -(%a7)
	movea.l 0x14(%a0), %a1
	move.l (%a1), -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CDiscAnimation..ResetAnimationPcb(%pc)
	move.l %d4, -(%a7)
	movea.l %a3, %a0
	move.l 0x2c(%a0), -(%a7)
	movea.l 0x14(%a0), %a1
	move.l 0x8(%a1), %d0
	move.l #0x914, %d1
	jsr JT.LDIVT(%a5)
	movea.l %d0, %a2
	movea.l %a3, %a0
	movea.l 0x14(%a0), %a1
	move.l 0x8(%a1), %d0
	move.l #0x914, %d1
	jsr JT.LMODT(%a5)
	move.l %d0, %d1
	bgt.s L1fc50
	moveq #0,%d1
	bra.s L1fc52
L1fc50:
	moveq #1,%d1
L1fc52:
	move.l %d1, %d1
	move.l %a2, %d0
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CDiscAnimation..SetAnimationPcl(%pc)
	move.l %d5, -(%a7)
	movea.l %a3, %a0
	move.l 0x30(%a0), -(%a7)
	movea.l 0x14(%a0), %a1
	move.l 0x8(%a1), %d0
	move.l #0x914, %d1
	jsr JT.LDIVT(%a5)
	movea.l %d0, %a2
	movea.l %a3, %a0
	movea.l 0x14(%a0), %a1
	move.l 0x8(%a1), %d0
	move.l #0x914, %d1
	jsr JT.LMODT(%a5)
	move.l %d0, %d1
	bgt.s L1fc98
	moveq #0,%d1
	bra.s L1fc9a
L1fc98:
	moveq #1,%d1
L1fc9a:
	move.l %d1, %d1
	move.l %a2, %d0
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CDiscAnimation..SetAnimationPcl(%pc)
	moveq #3,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.l 0x20(%a0), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr CDiscAnimation..SetAnimationPcl(%pc)
	movea.l %a3, %a0
	clr.b 0x42(%a0)
	clr.b 0x43(%a0)
	moveq #1,%d0
	move.l %d0, 0x36(%a0)
	move.l 0x10(%a0), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SwitchOneLct(%a5)
	movea.l %a3, %a0
	move.l 0xc(%a0), -(%a7)
	moveq #68,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SS_Play(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L1fcfc
	pea.l G.328c(%a5)	| "error in ss_play\015"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L1fcfc:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)
