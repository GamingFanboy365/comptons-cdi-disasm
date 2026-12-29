CTimeMachEvents..Initialize:			| 0x14ea0
	link.w %a6, #0xffe4
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	lea.l G.3844(%a5), %a0
	lea.l -0x1c(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l G.383c(%a5), %a0
	lea.l -0x14(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	moveq #8,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	lea.l 0x4d6(%a2), %a2
	move.l %a2, -(%a7)
	pea.l -0x1c(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l 0x14(%a6), -(%a7)
	pea.l -0x14(%a6)
	move.l 0x10(%a6), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l %a4, -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CScrollList..IScrollList(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CText..SetHiliteMode(%a5)
	movea.l %a3, %a0
	move.l #0x100, 0x4fe(%a0)
	move.w -0x10(%a6), %d0
	ext.l %d0
	move.w -0x14(%a6), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, 0x502(%a0)
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.s L14f4e
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a2, (%a0)
L14f4e:
	move.l -0xc(%a6), %d0
	movea.l %a3, %a2
	lea.l 0x4f2(%a2), %a2
	move.l %d0, (%a2)
	pea.l G.3834(%a5)	| "TIMELINE"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x4ee(%a0)
	clr.l -(%a7)
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CTimeMachEvents..Start:			| 0x14f84
	link.w %a6, #0xfff4
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	move.l %a4, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x30(%a0), %a0
	jsr (%a0)
	moveq #10,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #9,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	move.l #0x7800, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a4, %a0
	move.l %d0, 0x4fa(%a0)
	tst.l %d0
	bne.s L14ff2
	pea.l G.382a(%a5)	| "CTimeMachEvents: No memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L14ff2:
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
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0xc(%a6)
	movea.l %d0, %a0
	clr.b 0x4(%a0)
	clr.b 0x5(%a0)
	clr.b 0x6(%a0)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetSResource(%a5)
	move.l %d0, -0xc(%a6)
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
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x100, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x101, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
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
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x13d, -(%a7)
	move.l #0x145, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x13c, -(%a7)
	move.l #0x144, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x12d, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0xa00, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #15,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #28,%d0
	move.l %d0, -(%a7)
	moveq #28,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateScrollBar(%a5)
	move.l #0x42494e20, -(%a7)	| 'BIN '
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	movea.l %a4, %a2
	move.l %d0, 0x4f6(%a2)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a3
	movea.l 0xc(%a3), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a3), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransCol(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransCol(%a5)
	move.l %a2, -(%a7)
	jsr JT.CScrollList..StartList(%a5)
	clr.l -(%a7)
	pea.l -0x4(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l -0x4(%a6), %a0
	move.w (%a0), %d0
	ext.l %d0
	lea.l 0x4e6(%a2), %a2
	move.l %d0, (%a2)
	movea.l -0x4(%a6), %a0
	move.w 0x2(%a0), %d0
	ext.l %d0
	movea.l %a4, %a0
	move.l %d0, 0x24c(%a0)
	move.l (%a2), %d0
	bpl.s L15284
	moveq #0,%d0
	move.l %d0, (%a2)
L15284:
	movea.l %a4, %a2
	move.l 0x4ee(%a2), %d0
	lea.l 0x4f2(%a2), %a2
	movea.l (%a2), %a0
	move.l %d0, 0x4(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	movea.l %a4, %a2
	lea.l 0x24c(%a2), %a2
	move.l (%a2), %d3
	move.l %d3, %d4
	tst.l %d3
	bpl.s L152b0
	moveq #0,%d0
	move.l %d0, (%a2)
L152b0:
	move.l %a4, -(%a7)
	jsr CTimeMachEvents..DisplayEventList(%pc)
	movea.l %a4, %a0
	move.l 0x4e6(%a0), %d0
	ble.s L152cc
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L152cc:
	movea.l %a4, %a0
	move.l 0x4e6(%a0), %d0
	moveq #28,%d1
	cmp.l %d1, %d0
	bge.s L152e6
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L152e6:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CTimeMachEvents..Close:			| 0x152f2
	link.w %a6, #0xfffc
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	clr.l -(%a7)
	pea.l -0x4(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l %a3, %a2
	move.l 0x4e6(%a2), %d0
	movea.l -0x4(%a6), %a0
	move.w %d0, (%a0)
	move.l 0x24c(%a2), %d0
	movea.l -0x4(%a6), %a0
	move.w %d0, 0x2(%a0)
	move.l 0x4f2(%a2), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
	move.l %a2, -(%a7)
	jsr JT.CScrollList..CloseList(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransCol(%a5)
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
	jsr JT.CBureaucrat..FreeResource(%a5)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CTimeMachEvents..DoCommand:			| 0x153b2
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L153fa
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L153fa
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L153fa
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L15400
	moveq #15,%d1
	cmp.l %d1, %d0
	beq.s L15416
	cmpi.l #0x145, %d0
	beq.w L15498
	cmpi.l #0x144, %d0
	beq.w L154d8
	bra.w L1551c
L153fa:
	move.l %a3, -(%a7)
	jsr CTimeMachEvents..Close(%pc)
L15400:
	move.l %d3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L15524
L15416:
	move.l #0xa00, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..GetCtlValue(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x4e6(%a0)
	tst.l %d0
	bgt.s L15446
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x4e6(%a0)
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L15454
L15446:
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L15454:
	movea.l %a3, %a0
	move.l 0x4e6(%a0), %d0
	moveq #28,%d1
	cmp.l %d1, %d0
	blt.s L15478
	moveq #28,%d0
	movea.l %a3, %a0
	move.l %d0, 0x4e6(%a0)
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L15486
L15478:
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L15486:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x24c(%a2)
	move.l %a2, -(%a7)
	jsr CTimeMachEvents..DisplayEventList(%pc)
	bra.w L15524
L15498:
	movea.l %a3, %a0
	subq.l #0x1, 0x4e6(%a0)
	move.l 0x4e6(%a0), %d0
	bgt.s L154ba
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x4e6(%a0)
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L154ba:
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x24c(%a2)
	move.l %a2, -(%a7)
	jsr CTimeMachEvents..DisplayEventList(%pc)
	bra.s L15524
L154d8:
	movea.l %a3, %a0
	addq.l #0x1, 0x4e6(%a0)
	move.l 0x4e6(%a0), %d0
	moveq #28,%d1
	cmp.l %d1, %d0
	blt.s L154fe
	moveq #28,%d0
	movea.l %a3, %a0
	move.l %d0, 0x4e6(%a0)
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L154fe:
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x24c(%a2)
	move.l %a2, -(%a7)
	jsr CTimeMachEvents..DisplayEventList(%pc)
	bra.s L15524
L1551c:
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CScrollList..DoCommand(%a5)
L15524:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CTimeMachEvents..DoClick:			| 0x15530
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L15550
	bra.s L1555e
L15550:
	move.l 0x14(%a6), -(%a7)
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CScrollList..DoClick(%a5)
L1555e:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CTimeMachEvents..DisplayEventList:			| 0x1556c
	link.w %a6, #0xfebc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	moveq #0,%d0
	move.l %d0, %d7
	moveq #0,%d0
	move.l %d0, -0x2c(%a6)
	moveq #0,%d0
	move.l %d0, -0x28(%a6)
	movea.l 0x8(%a6), %a2
	move.l 0x4fe(%a2), %d0
	lsl.l #0x1, %d0
	lea.l 0x4fa(%a2), %a2
	movea.l (%a2), %a0
	moveq #14,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	move.l %d0, -0x18(%a6)
	movea.l 0x8(%a6), %a0
	move.l 0x4ee(%a0), -(%a7)
	clr.l -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x10(%a6)
	movea.l %d0, %a0
	moveq #74,%d1
	adda.l %d1, %a0
	move.l %a0, -0xc(%a6)
	lea.l G.380e(%a5), %a1
	lea.l -0x8(%a6), %a3
	move.l (%a1)+, (%a3)+
	move.l (%a1)+, (%a3)+
	pea.l G.3ca2(%a5)
	clr.l -(%a7)
	moveq #16,%d1
	move.l %d1, -(%a7)
	moveq #16,%d1
	move.l %d1, -(%a7)
	move.l G.3c7e(%a5), -(%a7)
	move.l G.3c82(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
	move.l G.3c7a(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_col(%a5)
	addq.w #0x8, %a7
	move.l #0x54455854, -(%a7)	| 'TEXT'
	movea.l 0x8(%a6), %a3
	lea.l 0x4e6(%a3), %a3
	move.l (%a3), -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x40(%a6)
	moveq #101,%d1
	move.l %d1, -(%a7)
	pea.l -0x8(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.w -0x4(%a6), %d0
	ext.l %d0
	move.w -0x8(%a6), %d1
	ext.l %d1
	sub.l %d1, %d0
	movea.l %d0, %a4
	move.l G.3afc(%a5), -(%a7)
	move.l -0x40(%a6), -(%a7)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	move.l %d0, %d1
	move.l %a4, %d0
	sub.l %d1, %d0
	asr.l #0x1, %d0
	move.w -0x8(%a6), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, %d6
	moveq #1,%d1
	move.l %d1, -(%a7)
	move.w -0x6(%a6), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	move.l -0x40(%a6), -(%a7)
	move.l G.3afc(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	move.l #0xa00, -(%a7)
	move.l (%a3), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	clr.w %d0
	movea.l (%a2), %a0
	move.w %d0, 0x4(%a0)
	move.l (%a3), %d0
	addq.l #0x1, %d0
	asl.l #0x1, %d0
	add.l -0xc(%a6), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	andi.l #0xffff, %d0
	move.l %d0, -0x24(%a6)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L156d0
	movea.l -0x10(%a6), %a0
	move.l 0x26(%a0), %d0
	move.l %d0, -0x24(%a6)
L156d0:
	movea.l -0x10(%a6), %a0
	move.l 0x2a(%a0), %d0
	add.l -0x24(%a6), %d0
	move.l %d0, %d5
	move.l -0x24(%a6), -0x38(%a6)
L156e4:
	move.l -0x38(%a6), %d0
	cmp.l %d5, %d0
	bgt.w L15888
	move.l -0x2c(%a6), %d0
	bne.w L15888
	movea.l 0x8(%a6), %a0
	move.l 0x4ee(%a0), -(%a7)
	move.l -0x38(%a6), -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x144(%a6)
	tst.l %d0
	bne.s L15716
	bra.w L15888
L15716:
	movea.l -0x144(%a6), %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0x3c(%a6)
	addq.l #0x2, -0x144(%a6)
	moveq #0,%d0
	move.l %d0, %d4
L1572a:
	move.l %d4, %d0
	cmp.l -0x3c(%a6), %d0
	bge.w L15880
	move.l -0x2c(%a6), %d0
	bne.w L15880
	move.l -0x144(%a6), %d0
	move.l %d0, -0x20(%a6)
	movea.l %d0, %a0
	move.w 0x14(%a0), %d1
	ext.l %d1
	add.l %d1, -0x144(%a6)
	move.l %a0, -0x14(%a6)
	move.l %d0, -0x1c(%a6)
	movea.l %d0, %a1
	move.w 0x12(%a1), %d0
	ext.l %d0
	add.l %d0, -0x1c(%a6)
	move.l 0x24(%a0), %d0
	moveq #16,%d1
	asr.l %d1, %d0
	movea.l 0x8(%a6), %a0
	move.l 0x4e6(%a0), %d1
	addq.l #0x1, %d1
	cmp.l %d1, %d0
	bne.w L15870
	moveq #1,%d0
	move.l %d0, %d7
	move.l -0x1c(%a6), -(%a7)
	jsr JT.strlen(%a5)
	addq.w #0x4, %a7
	move.l %d0, -0x34(%a6)
	move.l -0x18(%a6), %d0
	movea.l 0x8(%a6), %a2
	lea.l 0x4fa(%a2), %a2
	move.l (%a2), %d3
	sub.w %d3, %d0
	movea.l %d3, %a0
	move.w 0x4(%a0), %d1
	addq.w #0x1, 0x4(%a0)
	ext.l %d1
	asl.l #0x1, %d1
	movea.l (%a2), %a0
	moveq #12,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.w %d0, (%a0)
	moveq #54,%d0
	move.l %d0, -0x30(%a6)
	movea.l -0x18(%a6), %a0
	addq.l #0x1, -0x18(%a6)
	clr.b (%a0)
	movea.l -0x18(%a6), %a0
	addq.l #0x1, -0x18(%a6)
	move.b #0x89, (%a0)
	move.l -0x30(%a6), %d1
	addq.l #0x2, %d1
	andi.l #0xff00, %d1
	lsr.l #0x8, %d1
	movea.l -0x18(%a6), %a0
	addq.l #0x1, -0x18(%a6)
	move.b %d1, (%a0)
	move.b -0x2d(%a6), %d1
	addq.b #0x2, %d1
	andi.b #0xff, %d1
	movea.l -0x18(%a6), %a0
	addq.l #0x1, -0x18(%a6)
	move.b %d1, (%a0)
	moveq #54,%d1
	move.l %d1, -(%a7)
	move.l -0x18(%a6), -(%a7)
	move.l -0x14(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l -0x30(%a6), %d0
	add.l %d0, -0x18(%a6)
	movea.l 0x8(%a6), %a0
	move.l 0x502(%a0), -(%a7)
	pea.l -0x140(%a6)
	move.l -0x1c(%a6), -(%a7)
	jsr JT.ReduceText(%a5)
	lea.l 0xc(%a7), %a7
	pea.l -0x140(%a6)
	jsr JT.strlen(%a5)
	addq.w #0x4, %a7
	move.l %d0, -0x34(%a6)
	pea.l -0x140(%a6)
	move.l -0x18(%a6), -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	move.l -0x34(%a6), %d0
	add.l %d0, -0x18(%a6)
	movea.l -0x18(%a6), %a0
	addq.l #0x1, -0x18(%a6)
	clr.b (%a0)
	movea.l -0x18(%a6), %a0
	addq.l #0x1, -0x18(%a6)
	move.b #0x7f, (%a0)
	bra.s L1587a
L15870:
	move.l %d7, %d0
	beq.s L1587a
	moveq #1,%d0
	move.l %d0, -0x2c(%a6)
L1587a:
	addq.l #0x1, %d4
	bra.w L1572a
L15880:
	addq.l #0x1, -0x38(%a6)
	bra.w L156e4
L15888:
	clr.w %d0
	movea.l 0x8(%a6), %a2
	lea.l 0x4fa(%a2), %a2
	movea.l (%a2), %a0
	move.w %d0, (%a0)
	moveq #1,%d0
	movea.l (%a2), %a0
	move.w %d0, 0x2(%a0)
	moveq #0,%d0
	movea.l (%a2), %a0
	move.l %d0, 0x6(%a0)
	movea.l (%a2), %a0
	clr.b 0xa(%a0)
	movea.l (%a2), %a0
	move.b #0x1, 0xb(%a0)
	movea.l (%a2), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x250(%a0)
	clr.w %d0
	move.w %d0, 0x226(%a0)
	move.w %d0, 0x222(%a0)
	movea.l %a0, %a2
	lea.l 0x24c(%a2), %a2
	move.l (%a2), %d0
	move.w %d0, 0x220(%a0)
	move.l (%a2), %d0
	move.w %d0, 0x224(%a0)
	clr.w %d0
	move.w %d0, 0x228(%a0)
	clr.w %d0
	move.w %d0, 0x22a(%a0)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %a0, -(%a7)
	movea.l (%a0), %a1
	movea.l 0x34(%a1), %a1
	jsr (%a1)
	move.l 0x8(%a6), -(%a7)
	jsr JT.CText..ClearPage(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr JT.CText..ResetLCT(%a5)
	move.l 0x8(%a6), -(%a7)
	jsr JT.CText..ClearOffscreen(%a5)
	move.l (%a2), -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr JT.CScrollList..ScrollToLine(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l 0x8(%a6), %a0
	move.w 0x2e(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr JT.CText..DrawPage(%a5)
	pea.l G.3c76(%a5)
	clr.l -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	move.l G.3c52(%a5), -(%a7)
	move.l G.3c56(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
	move.l G.3c4e(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_col(%a5)
	addq.w #0x8, %a7
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CTimeMachEvents..ReadBlock:			| 0x15978
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	moveq #0,%d0
	move.l %d0, %d5
L15990:
	cmpi.l #0x4, %d5
	bge.s L159b0
	movea.l %a3, %a2
	move.l 0x4fa(%a2), %d0
	move.l %d3, %d1
	asl.l #0x2, %d1
	lea.l 0x230(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d5
	bra.s L15990
L159b0:
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CTimeMachEvents..ListSelection:			| 0x159be
	link.w %a6, #0xfbb0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l 0x14(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L159ee
	move.l #0xd0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L15ab2(%pc)
L159ee:
	movea.l %a4, %a0
	tst.b (%a0)
	bne.s L15a46
	addq.w #0x1, %a4
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, %d4
	moveq #127,%d1
	cmp.l %d1, %d0
	bne.s L15a12
	jmp L15ab2(%pc)
L15a12:
	cmpi.l #0x89, %d4
	bne.s L15a32
	moveq #54,%d0
	move.l %d0, -(%a7)
	pea.l -0x48(%a6)
	movea.l %a4, %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L15a4a
L15a32:
	cmpi.l #0x7f, %d4
	ble.s L159ee
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	bra.s L159ee
L15a46:
	addq.w #0x1, %a4
	bra.s L159ee
L15a4a:
	clr.l -(%a7)
	pea.l -0x4(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l %a3, %a2
	move.l 0x24c(%a2), %d0
	movea.l -0x4(%a6), %a0
	move.w %d0, 0x2(%a0)
	move.l %a2, -(%a7)
	jsr CTimeMachEvents..Close(%pc)
	move.w -0x14(%a6), %d0
	ext.l %d0
	move.l %d0, -0x12(%a6)
	moveq #-1,%d0
	move.w %d0, -0xc(%a6)
	move.l 0x4ee(%a2), %d0
	move.l %d0, -0x8(%a6)
	movea.l G.34c4(%a5), %a0
	move.l 0x3d2(%a0), -(%a7)
	pea.l -0x48(%a6)
	moveq #68,%d0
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
L15ab2:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CTimeMachEvents..DoIdle:			| 0x15ac0
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l %a2, -(%a7)
	jsr JT.CScrollList..DoIdle(%a5)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
