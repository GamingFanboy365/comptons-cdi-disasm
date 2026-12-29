CMainMenu..Initialize:			| 0x0aed0
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l %a3, -(%a7)
	movea.l G.34c4(%a5), %a2
	move.l 0x3ba(%a2), -(%a7)
	movea.l 0x3b2(%a2), %a2
	move.l 0xc(%a2), -(%a7)
	clr.l -(%a7)
	movea.l 0xc(%a2), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CDiscAnimation..IAnimation(%a5)
	moveq #-1,%d0
	movea.l %a3, %a0
	move.l %d0, 0x45e(%a0)
	moveq #1,%d0
	move.l %d0, 0x492(%a0)
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CMainMenu..Start:			| 0x0af1e
	link.w %a6, #0xffe4
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	movea.l %a3, %a0
	tst.l 0x492(%a0)
	beq.s L0af3e
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..HideContext(%a5)
L0af3e:
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	move.l #0x3e8, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0xc(%a6)
	move.l %a3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x30(%a0), %a0
	jsr (%a0)
	clr.w %d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	moveq #0,%d0
	move.l %d0, %d4
L0af92:
	cmpi.l #0x6, %d4
	bcc.w L0b054
	move.l #0x44415441, -(%a7)	| 'DATA'
	move.l %d4, %d3
	addi.l #0x101, %d3
	move.l %d3, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x8(%a6)
	move.l #0x42494e20, -(%a7)	| 'BIN '
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x4(%a6)
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0xc, %d0
	swap %d1
	mulu.w #0xc, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l %d0, -0x4(%a6)
	movea.l -0x8(%a6), %a0
	addq.l #0x2, -0x8(%a6)
	move.w (%a0), %d0
	move.l %d4, %d1
	asl.l #0x3, %d1
	movea.l %a3, %a2
	lea.l 0x462(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w %d0, (%a0)
	movea.l -0x8(%a6), %a0
	move.w (%a0), %d0
	move.l %d4, %d1
	asl.l #0x3, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w %d0, 0x2(%a0)
	move.l %d4, %d0
	asl.l #0x3, %d0
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	movea.l -0x4(%a6), %a0
	add.w 0x4(%a0), %d0
	move.l %d4, %d1
	asl.l #0x3, %d1
	add.l %a2, %d1
	movea.l %d1, %a1
	move.w %d0, 0x4(%a1)
	move.l %d4, %d0
	asl.l #0x3, %d0
	add.l %a2, %d0
	movea.l %d0, %a1
	move.w 0x2(%a1), %d0
	add.w 0x6(%a0), %d0
	move.l %d4, %d1
	asl.l #0x3, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w %d0, 0x6(%a0)
	addq.l #0x1, %d4
	bra.w L0af92
L0b054:
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x101, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x14(%a6)
	movea.l %a3, %a0
	tst.l 0x492(%a0)
	beq.s L0b0dc
	move.l #0x49464620, -(%a7)	| 'IFF '
	move.l #0x400, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.l 0x4(%a0), -(%a7)
	clr.l -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..LoadResource(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l -0x14(%a6), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	bra.s L0b12c
L0b0dc:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	move.l #0x49464620, -(%a7)	| 'IFF '
	move.l #0x400, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.l 0x4(%a0), -(%a7)
	clr.l -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..LoadResource(%a5)
	move.l -0x14(%a6), -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
L0b12c:
	moveq #-1,%d0
	movea.l %a3, %a0
	move.l %d0, 0x45e(%a0)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x10(%a6)
	clr.l -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransCol(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransCol(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.s L0b1be
	move.l #0x80, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	bra.s L0b1da
L0b1be:
	clr.l -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
L0b1da:
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransparency(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l -0x10(%a6), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a2
	movea.l 0xc(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	move.l #0x3a98, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CDiscAnimation..PrepareAnimation(%a5)
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a2
	movea.l 0xc(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	movea.l %a3, %a0
	move.l 0x28(%a0), -(%a7)
	move.l 0xc(%a2), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b #0x4, 0x1c(%a0)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b #0x4, 0x1c(%a0)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l %d0, 0x4c(%a0)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l %d0, 0x4c(%a0)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l %d0, 0x24(%a0)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l %d0, 0x24(%a0)
	movea.l %a3, %a0
	tst.l 0x492(%a0)
	beq.w L0b432
	move.l #0x49464620, -(%a7)	| 'IFF '
	move.l #0x7d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.l 0x4(%a0), -(%a7)
	clr.l -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..LoadResource(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x102, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x14(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d1
	ext.w %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	moveq #8,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l %d0, 0x4c(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..ShowContext(%a5)
	move.l #0x7d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..Dissolve(%a5)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a2
	movea.l 0xc(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l -0x10(%a6), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l %d0, 0x4c(%a0)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_show(%a5)
	addq.w #0x4, %a7
	clr.l -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x492(%a0)
L0b432:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x102, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x104, -(%a7)
	move.l #0x100, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x10f, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x13a, -(%a7)
	moveq #14,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMainMenu..Close:			| 0x0b4e0
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisposeControls(%a5)
	move.l %a2, -(%a7)
	jsr JT.CDiscAnimation..FreeAnimation(%a5)
	move.l %a2, -(%a7)
	jsr JT.CBureaucrat..FreeResource(%a5)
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

CMainMenu..DoClick:			| 0x0b53c
	link.w %a6, #0xff04
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d4
	move.l %a2, -(%a7)
	jsr CMainMenu..StopIconAnim(%pc)
	moveq #0,%d0
	move.l %d0, -0xfc(%a6)
L0b55c:
	cmpi.l #0x6, -0xfc(%a6)
	bcc.w L0b750
	move.l -0xfc(%a6), %d0
	asl.l #0x3, %d0
	movea.l %a2, %a0
	lea.l 0x462(%a0), %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	move.l 0x14(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.w L0b748
	move.l -0xfc(%a6), %d0
	beq.s L0b5b8
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L0b600
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L0b632
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L0b694
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L0b6c4
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.w L0b6fc
	bra.w L0b72a
L0b5b8:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0b5d2
	moveq #5,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0b750(%pc)
L0b5d2:
	moveq #0,%d0
	move.l %d0, -0x40(%a6)
	moveq #0,%d0
	move.l %d0, -0x44(%a6)
	moveq #0,%d0
	move.l %d0, -0x3c(%a6)
	movea.l G.34c4(%a5), %a0
	move.l 0x3ee(%a0), -(%a7)
	pea.l -0x68(%a6)
	moveq #48,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.w L0b72c
L0b600:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0b61a
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0b750(%pc)
L0b61a:
	movea.l G.34c4(%a5), %a0
	move.l 0x3d6(%a0), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.w L0b72c
L0b632:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0b64c
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0b750(%pc)
L0b64c:
	moveq #0,%d0
	move.l %d0, %d5
L0b650:
	move.l %d5, %d3
	moveq #3,%d0
	cmp.l %d0, %d3
	bge.s L0b676
	move.l %d3, %d0
	mulu.w #0x30, %d3
	swap %d0
	mulu.w #0x30, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	lea.l -0xf8(%a6), %a0
	clr.b (%a0, %d3.w)
	addq.l #0x1, %d5
	bra.s L0b650
L0b676:
	movea.l G.34c4(%a5), %a0
	move.l 0x3ca(%a0), -(%a7)
	pea.l -0xf8(%a6)
	move.l #0x90, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.w L0b72c
L0b694:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0b6ae
	moveq #6,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0b750(%pc)
L0b6ae:
	movea.l G.34c4(%a5), %a0
	move.l 0x3de(%a0), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.s L0b72c
L0b6c4:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0b6dc
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	bra.s L0b750
L0b6dc:
	moveq #0,%d0
	move.l %d0, -0xfc(%a6)
	movea.l G.34c4(%a5), %a0
	move.l 0x406(%a0), -(%a7)
	pea.l -0xfc(%a6)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.s L0b72c
L0b6fc:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0b714
	moveq #9,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	bra.s L0b750
L0b714:
	movea.l G.34c4(%a5), %a0
	move.l 0x3e6(%a0), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.s L0b72c
L0b72a:
	bra.s L0b750
L0b72c:
	move.l %a2, -(%a7)
	jsr CMainMenu..Close(%pc)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.s L0b750
L0b748:
	addq.l #0x1, -0xfc(%a6)
	bra.w L0b55c
L0b750:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CMainMenu..DoCommand:			| 0x0b75e
	link.w %a6, #0xffc8
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	moveq #14,%d1
	cmp.l %d1, %d0
	beq.s L0b784
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L0b7be
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L0b7c4
	bra.s L0b7d6
L0b784:
	move.l %a2, -(%a7)
	jsr CMainMenu..Close(%pc)
	moveq #-1,%d0
	move.l %d0, -0x18(%a6)
	movea.l G.34c4(%a5), %a0
	move.l 0x402(%a0), -(%a7)
	pea.l -0x38(%a6)
	moveq #56,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.s L0b7d6
L0b7be:
	move.l %a2, -(%a7)
	jsr CMainMenu..Close(%pc)
L0b7c4:
	move.l %d3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
L0b7d6:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMainMenu..DoIdle:			| 0x0b7e2
	link.w %a6, #0xffd8
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0b7fc
	jmp L0ba84(%pc)
L0b7fc:
	pea.l -0x28(%a6)
	jsr JT.GetPtr(%a5)
	addq.w #0x4, %a7
	move.l %a4, -(%a7)
	jsr JT.CDiscAnimation..GetCurrAnim(%a5)
	move.l %d0, -0x20(%a6)
	moveq #0,%d0
	move.l %d0, %d4
L0b814:
	cmpi.l #0x6, %d4
	bcc.w L0b9c2
	move.l %d4, %d0
	asl.l #0x3, %d0
	movea.l %a4, %a0
	lea.l 0x462(%a0), %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	move.l -0x28(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.w L0b9bc
	move.l #0x42494e20, -(%a7)	| 'BIN '
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x24(%a6)
	move.l %d4, %d3
	move.l %d3, %d0
	mulu.w #0xc, %d3
	swap %d0
	mulu.w #0xc, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	add.l %d3, -0x24(%a6)
	movea.l -0x24(%a6), %a0
	cmpa.l -0x20(%a6), %a0
	beq.w L0b9c2
	movea.l %a4, %a0
	move.l 0x45e(%a0), %d0
	cmp.l %d4, %d0
	beq.w L0b9c2
	move.l %a4, -(%a7)
	jsr CMainMenu..StopIconAnim(%pc)
	move.l #0x44415441, -(%a7)	| 'DATA'
	movea.l %a4, %a2
	lea.l 0x45e(%a2), %a2
	move.l (%a2), %d0
	addi.l #0x12c, %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x1c(%a6)
	move.l (%a2), %d0
	addi.l #0x190, %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreatePort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L0b912
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	lea.l -0x18(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	movea.l -0x1c(%a6), %a2
	move.w (%a2), %d0
	add.w %d0, -0x18(%a6)
	move.w (%a2), %d0
	add.w %d0, -0x14(%a6)
	move.w 0x2(%a2), %d0
	add.w %d0, -0x16(%a6)
	move.w 0x2(%a2), %d0
	add.w %d0, -0x12(%a6)
	clr.l -(%a7)
	pea.l -0x18(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
L0b912:
	moveq #20,%d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	move.l #0x44415441, -(%a7)	| 'DATA'
	move.l %d4, %d3
	addi.l #0x12c, %d3
	move.l %d3, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x1c(%a6)
	move.l %d4, %d0
	addi.l #0x190, %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreatePort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L0b996
	movea.l G.2f38(%a5), %a2
	lea.l 0x31c(%a2), %a2
	movea.l (%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	lea.l -0x10(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l -0x1c(%a6), %a3
	move.w 0x2(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w (%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x10(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.GpCopyTr(%a5)
	lea.l 0x18(%a7), %a7
L0b996:
	moveq #1,%d0
	move.l %d0, G.3ca6(%a5)
	move.l -0x24(%a6), -(%a7)
	move.l %d4, %d3
	asl.l #0x3, %d3
	movea.l %a4, %a2
	lea.l 0x462(%a2), %a2
	add.l %a2, %d3
	move.l %d3, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CDiscAnimation..PlayAnimation(%a5)
	movea.l %a4, %a0
	move.l %d4, 0x45e(%a0)
	bra.s L0b9c2
L0b9bc:
	addq.l #0x1, %d4
	bra.w L0b814
L0b9c2:
	cmpi.l #0x6, %d4
	bne.w L0ba70
	movea.l %a4, %a0
	move.l 0x45e(%a0), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.w L0ba70
	move.l %a4, -(%a7)
	jsr CMainMenu..StopIconAnim(%pc)
	move.l #0x44415441, -(%a7)	| 'DATA'
	movea.l %a4, %a2
	lea.l 0x45e(%a2), %a2
	move.l (%a2), %d0
	addi.l #0x12c, %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x1c(%a6)
	move.l (%a2), %d0
	addi.l #0x190, %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreatePort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L0ba68
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	lea.l -0x8(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	movea.l -0x1c(%a6), %a2
	move.w (%a2), %d0
	add.w %d0, -0x8(%a6)
	move.w (%a2), %d0
	add.w %d0, -0x4(%a6)
	move.w 0x2(%a2), %d0
	add.w %d0, -0x6(%a6)
	move.w 0x2(%a2), %d0
	add.w %d0, -0x2(%a6)
	clr.l -(%a7)
	pea.l -0x8(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
L0ba68:
	moveq #-1,%d0
	movea.l %a4, %a0
	move.l %d0, 0x45e(%a0)
L0ba70:
	move.l %a4, -(%a7)
	jsr JT.CDiscAnimation..DoIdleAnimation(%a5)
	movea.l %a4, %a0
	tst.l 0x14(%a0)
	bne.s L0ba84
	move.l %a0, -(%a7)
	jsr CMainMenu..StopIconAnim(%pc)
L0ba84:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CMainMenu..StopIconAnim:			| 0x0ba90
	link.w %a6, #0xffe8
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0x45e(%a0), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L0baaa
	jmp L0bbba(%pc)
L0baaa:
	movea.l 0x8(%a6), %a0
	move.l 0x45e(%a0), %d0
	addi.l #0x12c, %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreatePort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.w L0bbb2
	move.l G.3ca6(%a5), %d0
	beq.w L0bbb2
	move.l #0x42494e20, -(%a7)	| 'BIN '
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x18(%a6)
	movea.l 0x8(%a6), %a2
	lea.l 0x45e(%a2), %a2
	move.l (%a2), %d3
	move.l %d3, -0x10(%a6)
	move.l %d3, %d0
	mulu.w #0xc, %d3
	swap %d0
	mulu.w #0xc, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	add.l %d3, -0x18(%a6)
	move.l -0x10(%a6), %d0
	asl.l #0x3, %d0
	movea.l 0x8(%a6), %a3
	lea.l 0x462(%a3), %a3
	add.l %a3, %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l -0x10(%a6), %d0
	asl.l #0x3, %d0
	add.l %a3, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a4
	moveq #18,%d0
	move.l %a4, -0xc(%a6)
	adda.l %d0, %a4
	move.l %a4, -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0x24(%a0), -(%a7)
	movea.l -0xc(%a6), %a1
	move.l %a1, -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	move.l (%a2), %d3
	move.l %d3, -0x8(%a6)
	asl.l #0x3, %d3
	add.l %a3, %d3
	movea.l %d3, %a0
	move.w 0x2(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l -0x8(%a6), %d0
	asl.l #0x3, %d0
	add.l %a3, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a2
	moveq #18,%d0
	move.l %a2, -0x4(%a6)
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0x28(%a0), -(%a7)
	movea.l -0x4(%a6), %a0
	move.l %a0, -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	moveq #0,%d0
	move.l %d0, G.3ca6(%a5)
L0bbb2:
	move.l 0x8(%a6), -(%a7)
	jsr JT.CDiscAnimation..DoStopAnimation(%a5)
L0bbba:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
