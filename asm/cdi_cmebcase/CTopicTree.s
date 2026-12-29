CTopicTree..Initialize:			| 0x1748a
	link.w %a6, #0xffe8
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	lea.l G.36b8(%a5), %a0
	lea.l -0x18(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l G.36b0(%a5), %a0
	lea.l -0x10(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l -0x10(%a6), %a0
	movea.l %a3, %a2
	lea.l 0x4ee(%a2), %a2
	move.l (%a0)+, (%a2)+
	move.l (%a0)+, (%a2)+
	move.l 0x18(%a6), -(%a7)
	pea.l -0x18(%a6)
	move.l 0x14(%a6), -(%a7)
	move.l 0x10(%a6), -(%a7)
	move.l %a4, -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CScrollList..IScrollList(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CText..SetHiliteMode(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3e6(%a0), %a0
	move.l 0x2c2(%a0), %d0
	movea.l %a3, %a0
	move.l %d0, 0x4f6(%a0)
	movea.l G.34c4(%a5), %a1
	movea.l 0x3e6(%a1), %a1
	move.l 0x2c6(%a1), %d0
	move.l %d0, 0x4fe(%a0)
	moveq #30,%d0
	move.l %d0, -(%a7)
	jsr __nw(%pc)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	beq.s L17522
	move.l %d0, -0x4(%a6)
	lea.l G.2f3c(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
L17522:
	move.l -0x8(%a6), %d0
	movea.l %a3, %a0
	move.l %d0, 0x534(%a0)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CTopicTree..Start:			| 0x1753a
	link.w %a6, #0xfff4
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l %a4, %d0
	move.l %d0, -0x4(%a6)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	move.l %a3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x30(%a0), %a0
	jsr (%a0)
	moveq #12,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #12,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	clr.l -(%a7)
	movea.l %a3, %a2
	lea.l 0x4fe(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	movea.l (%a2), %a0
	movea.l 0x8(%a0), %a0
	move.l 0x3e(%a0), %d0
	movea.l %a3, %a0
	move.l %d0, 0x4fa(%a0)
	movea.l G.34c4(%a5), %a1
	movea.l 0x3b2(%a1), %a1
	movea.l 0xc(%a1), %a1
	move.b 0x1b(%a1), %d0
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
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetSResource(%a5)
	move.l %d0, -0xc(%a6)
	movea.l %a3, %a0
	movea.l 0x10(%a0), %a1
	move.b 0x1b(%a1), %d1
	ext.w %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	clr.l -(%a7)
	movea.l %a3, %a0
	movea.l 0x10(%a0), %a1
	moveq #18,%d0
	adda.l %d0, %a1
	move.l %a1, -(%a7)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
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
	move.l #0x103, -(%a7)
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
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x104, -(%a7)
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
	move.l #0x132, -(%a7)
	move.l #0x11c, -(%a7)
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
	move.l #0x131, -(%a7)
	move.l #0x11b, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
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
	move.l %a3, -(%a7)
	jsr JT.CScrollList..StartList(%a5)
	moveq #46,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	lea.l 0x502(%a0), %a0
	move.l %a0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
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
	moveq #-1,%d0
	movea.l %a3, %a0
	move.w %d0, 0x554(%a0)
	move.l #0x8ca0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	bne.s L17816
	pea.l G.36a8(%a5)	| "no memory"
	jsr PanicExit(%pc)
	addq.w #0x4, %a7
L17816:
	move.l #0x960, -(%a7)
	moveq #15,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l -0x8(%a6), -(%a7)
	movea.l %a3, %a2
	move.l 0x534(%a2), -(%a7)
	jsr JT.CGrafport..Create(%a5)
	clr.w %d0
	move.w %d0, 0x552(%a2)
	move.l #0x3c2, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, 0x530(%a2)
	tst.l %d0
	bne.s L17862
	pea.l G.369e(%a5)	| "No memory"
	jsr PanicExit(%pc)
	addq.w #0x4, %a7
L17862:
	clr.w %d0
	movea.l %a3, %a2
	lea.l 0x530(%a2), %a2
	movea.l (%a2), %a0
	move.w %d0, (%a0)
	move.l (%a2), %d0
	move.l %d0, -0x8(%a6)
	movea.l %d0, %a0
	clr.b 0x1e2(%a0)
	move.b #0x7f, 0x1e3(%a0)
	move.l -0x4(%a6), -(%a7)
	movea.l G.2f30(%a5), %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CTopicTree..BuildPathFromStack(%pc)
	movea.l (%a2), %a0
	move.w %d0, (%a0)
	movea.l (%a2), %a0
	move.w (%a0), %d0
	subq.w #0x1, %d0
	movea.l %a3, %a2
	lea.l 0x556(%a2), %a2
	move.w %d0, (%a2)
	move.l %a3, -(%a7)
	jsr CTopicTree..DisplayIdentifier(%pc)
	move.w (%a2), %d0
	ble.s L178c2
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L178c2:
	move.l %a3, -(%a7)
	jsr CTopicTree..DisplayTopicList(%pc)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CTopicTree..BuildPathFromStack:			| 0x178d4
	link.w %a6, #0xfff8
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	movea.l 0x10(%a6), %a3
	moveq #0,%d0
	move.l %d0, %d4
	move.l %d3, %d0
	subq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetEntry(%a5)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	beq.s L1792a
	movea.l -0x8(%a6), %a0
	movea.l (%a0), %a0
	cmpa.l %a2, %a0
	bne.s L1792a
	move.l -0x8(%a6), %d0
	move.l %d0, -0x4(%a6)
	movea.l %d0, %a0
	addq.w #0x8, %a0
	movea.l %a0, %a4
	move.l %a0, -(%a7)
	move.l %d3, %d0
	subq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CTopicTree..BuildPathFromStack(%pc)
	move.l %d0, %d4
L1792a:
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	moveq #46,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l %a2, -(%a7)
	jsr CTopicTree..AddPath(%pc)
	move.l %d4, %d0
	addq.l #0x1, %d0
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CTopicTree..Close:			| 0x1794c
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l %a2, -(%a7)
	jsr JT.CScrollList..CloseList(%a5)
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
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CTopicTree..DoCommand:			| 0x179a8
	link.w %a6, #0xffec
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L179f0
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L17a82
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L17a82
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L17a88
	cmpi.l #0x11c, %d0
	beq.w L17a9c
	cmpi.l #0x11b, %d0
	beq.w L17ad0
	bra.w L17b10
L179f0:
	move.l %a3, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..CompareType(%a5)
	tst.l %d0
	beq.w L17a82
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Pop(%a5)
	clr.l -(%a7)
	pea.l -0x14(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	moveq #46,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	lea.l 0x502(%a2), %a2
	move.l %a2, -(%a7)
	move.l -0x14(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l %a3, -(%a7)
	jsr CTopicTree..RemoveLastPath(%pc)
	movea.l %a3, %a0
	movea.l 0x530(%a0), %a1
	move.w (%a1), %d0
	subq.w #0x1, %d0
	movea.l %a0, %a2
	lea.l 0x556(%a2), %a2
	move.w %d0, (%a2)
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.w (%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bgt.s L17a72
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L17a72:
	move.l %a3, -(%a7)
	jsr CTopicTree..DisplayIdentifier(%pc)
	move.l %a3, -(%a7)
	jsr CTopicTree..DisplayTopicList(%pc)
	bra.w L17b18
L17a82:
	move.l %a3, -(%a7)
	jsr CTopicTree..Close(%pc)
L17a88:
	move.l %d3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.s L17b18
L17a9c:
	movea.l %a3, %a0
	subq.w #0x1, 0x556(%a0)
	move.w 0x556(%a0), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bgt.s L17aba
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L17aba:
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l %a3, -(%a7)
	jsr CTopicTree..DisplayIdentifier(%pc)
	bra.s L17b18
L17ad0:
	movea.l %a3, %a2
	addq.w #0x1, 0x556(%a2)
	move.w 0x556(%a2), %d0
	movea.l 0x530(%a2), %a0
	move.w (%a0), %d1
	ext.l %d1
	subq.l #0x1, %d1
	move.w %d0, %d2
	ext.l %d2
	cmp.l %d2, %d1
	bgt.s L17afa
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L17afa:
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l %a3, -(%a7)
	jsr CTopicTree..DisplayIdentifier(%pc)
	bra.s L17b18
L17b10:
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CScrollList..DoCommand(%a5)
L17b18:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CTopicTree..DisplayTopicList:			| 0x17b24
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	clr.w %d0
	movea.l %a4, %a2
	move.w %d0, 0x216(%a2)
	moveq #-1,%d0
	move.l %d0, 0x260(%a2)
	moveq #-1,%d0
	move.w %d0, 0x2a(%a2)
	move.l %a2, -(%a7)
	jsr JT.CText..ClearPage(%a5)
	moveq #0,%d0
	move.l %d0, %d4
L17b4e:
	move.l %d4, %d3
	moveq #4,%d0
	cmp.l %d0, %d3
	bge.s L17b6c
	moveq #-1,%d0
	asl.l #0x2, %d3
	movea.l %a4, %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.w %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L17b4e
L17b6c:
	clr.w %d0
	movea.l %a4, %a2
	move.w %d0, 0x222(%a2)
	lea.l 0x52c(%a2), %a2
	move.w (%a2), %d0
	movea.l %a4, %a0
	move.w %d0, 0x220(%a0)
	move.w 0x52e(%a0), %d0
	movea.l %a0, %a3
	lea.l 0x22a(%a3), %a3
	move.w %d0, (%a3)
	move.w (%a2), %d0
	move.w %d0, 0x228(%a0)
	move.w 0x52a(%a0), %d0
	ext.l %d0
	move.l %d0, 0x250(%a0)
	moveq #0,%d0
	move.l %d0, 0x24c(%a0)
	move.w (%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a0, -(%a7)
	movea.l (%a0), %a1
	movea.l 0x34(%a1), %a1
	jsr (%a1)
	move.l %a4, -(%a7)
	jsr JT.CText..ClearOffscreen(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CText..ResetLCT(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	move.w 0x2e(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr JT.CText..DrawPage(%a5)
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CTopicTree..ReadBlock:			| 0x17bea
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	movea.l %a3, %a2
	move.l 0x4f6(%a2), -(%a7)
	move.l 0x4fa(%a2), %d0
	add.l %d4, %d0
	move.l %d0, -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	movea.l %d0, %a4
	move.l #0x800, -(%a7)
	move.l %d3, %d1
	asl.l #0x2, %d1
	lea.l 0x230(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	move.l (%a0), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CTopicTree..ListSelection:			| 0x17c42
	link.w %a6, #0xfd34
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l 0x14(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L17c72
	move.l #0x515, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L17f36(%pc)
L17c72:
	move.l %a4, -0xac(%a6)
	moveq #0,%d0
	move.l %d0, %d6
L17c7a:
	move.l %d6, %d0
	bne.w L17d00
	movea.l %a4, %a0
	tst.b (%a0)
	bne.s L17cfa
	addq.w #0x1, %a4
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, -0x2cc(%a6)
	moveq #127,%d1
	cmp.l %d1, %d0
	beq.s L17caa
	moveq #19,%d1
	cmp.l %d1, %d0
	beq.s L17cae
	bra.s L17ce4
L17caa:
	jmp L17f36(%pc)
L17cae:
	addq.w #0x1, %a4
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -0x2cc(%a6)
	andi.l #0xff, -0x2cc(%a6)
	moveq #2,%d0
	move.w %d0, -0x2c8(%a6)
	move.w -0x2ca(%a6), -0x2c6(%a6)
	movea.l %a4, %a0
	addq.w #0x2, %a0
	move.l %a0, -0x2b2(%a6)
	moveq #1,%d0
	move.l %d0, %d6
	moveq #127,%d0
	move.l %d0, -0x2cc(%a6)
L17ce4:
	cmpi.l #0x7f, -0x2cc(%a6)
	ble.s L17c7a
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	bra.s L17c7a
L17cfa:
	addq.w #0x1, %a4
	bra.w L17c7a
L17d00:
	movea.l -0xac(%a6), %a4
	cmpi.w #0x8a, -0x2c6(%a6)
	bne.w L17e82
	moveq #46,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	lea.l 0x502(%a0), %a0
	move.l %a0, -(%a7)
	move.l -0x2b2(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #46,%d0
	move.l %d0, -(%a7)
	pea.l -0x64(%a6)
	move.l -0x2b2(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #0,%d0
	move.l %d0, %d6
	moveq #0,%d0
	move.l %d0, %d4
L17d42:
	move.l %d6, %d0
	bne.w L17de0
	movea.l %a4, %a0
	tst.b (%a0)
	bne.s L17dca
	addq.w #0x1, %a4
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, -0x2cc(%a6)
	moveq #127,%d1
	cmp.l %d1, %d0
	beq.s L17d96
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L17d9c
	moveq #9,%d1
	cmp.l %d1, %d0
	beq.s L17d9c
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L17d9c
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L17d9c
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L17d9c
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.s L17d9c
	moveq #6,%d1
	cmp.l %d1, %d0
	beq.s L17d9c
	bra.s L17db2
L17d96:
	moveq #1,%d0
	move.l %d0, %d6
	bra.s L17db2
L17d9c:
	move.l %d4, %d0
	addq.l #0x1, %d4
	lea.l -0x2ac(%a6), %a2
	clr.b (%a2, %d0.w)
	move.l %d4, %d0
	addq.l #0x1, %d4
	move.b -0x2c9(%a6), (%a2, %d0.w)
L17db2:
	cmpi.l #0x7f, -0x2cc(%a6)
	ble.s L17d42
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	bra.w L17d42
L17dca:
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	move.l %d4, %d1
	addq.l #0x1, %d4
	lea.l -0x2ac(%a6), %a0
	move.b %d0, (%a0, %d1.w)
	bra.w L17d42
L17de0:
	move.l %d4, %d0
	addq.l #0x1, %d4
	lea.l -0x2ac(%a6), %a2
	clr.b (%a2, %d0.w)
	move.l %d4, %d0
	addq.l #0x1, %d4
	move.b #0x7f, (%a2, %d0.w)
	move.l %d4, %d0
	move.l %d0, %d5
	move.l %d0, -(%a7)
	pea.l -0x36(%a6)
	pea.l -0x2ac(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #46,%d0
	move.l %d0, -(%a7)
	pea.l -0x64(%a6)
	pea.l -0x64(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l %a3, -(%a7)
	pea.l -0x64(%a6)
	moveq #94,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	pea.l -0x64(%a6)
	pea.l -0x36(%a6)
	move.l %a3, -(%a7)
	jsr CTopicTree..AddPath(%pc)
	movea.l %a3, %a0
	movea.l 0x530(%a0), %a1
	move.w (%a1), %d0
	subq.w #0x1, %d0
	movea.l %a0, %a2
	lea.l 0x556(%a2), %a2
	move.w %d0, (%a2)
	move.l %a0, -(%a7)
	jsr CTopicTree..DisplayIdentifier(%pc)
	move.l %a3, -(%a7)
	jsr CTopicTree..DisplayTopicList(%pc)
	move.w (%a2), %d0
	ble.s L17e70
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L17e70:
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	jmp L17f36(%pc)
L17e82:
	cmpi.w #0x83, -0x2c6(%a6)
	bne.w L17f36
	clr.l -(%a7)
	pea.l -0x4(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	moveq #46,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	movea.l %a3, %a0
	lea.l 0x502(%a0), %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #54,%d0
	move.l %d0, -(%a7)
	pea.l -0xa8(%a6)
	move.l -0x2b2(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l -0xa8(%a6), %d0
	beq.s L17ee0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3d2(%a0), %a0
	move.l 0x4fa(%a0), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L17ee2
L17ee0:
	bra.s L17f36
L17ee2:
	move.l %a3, -(%a7)
	jsr CTopicTree..Close(%pc)
	move.w -0x74(%a6), %d0
	ext.l %d0
	move.l %d0, -0x72(%a6)
	moveq #-1,%d0
	move.w %d0, -0x6c(%a6)
	movea.l G.34c4(%a5), %a2
	lea.l 0x3d2(%a2), %a2
	movea.l (%a2), %a0
	move.l 0x4fa(%a0), %d0
	move.l %d0, -0x68(%a6)
	moveq #-1,%d0
	move.w %d0, -0x6a(%a6)
	move.l (%a2), -(%a7)
	pea.l -0xa8(%a6)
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
L17f36:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CTopicTree..DisplayIdentifier:			| 0x17f44
	link.w %a6, #0xfff8
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	movea.l 0x530(%a0), %a0
	tst.w (%a0)
	bne.s L17f5e
	jmp L18050(%pc)
L17f5e:
	clr.w %d0
	move.w %d0, -0x8(%a6)
	clr.w %d0
	move.w %d0, -0x6(%a6)
	moveq #15,%d0
	move.w %d0, -0x2(%a6)
	move.w #0x960, -0x4(%a6)
	clr.l -(%a7)
	pea.l -0x8(%a6)
	movea.l %a3, %a0
	move.l 0x534(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	moveq #0,%d0
	move.l %d0, %d4
	moveq #0,%d0
	move.l %d0, %d5
L17f92:
	movea.l %a3, %a0
	movea.l 0x530(%a0), %a0
	move.w (%a0), %d0
	ext.l %d0
	cmp.l %d5, %d0
	ble.s L17fca
	move.l %d5, -(%a7)
	movea.l %a3, %a2
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %d4, -(%a7)
	move.l %a2, -(%a7)
	jsr CTopicTree..DisplayPath(%pc)
	move.l %d0, %d3
	move.l %d5, %d1
	asl.l #0x1, %d1
	lea.l 0x53e(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w %d4, (%a0)
	add.l %d0, %d4
	addq.l #0x1, %d5
	bra.s L17f92
L17fca:
	movea.l %a3, %a2
	movea.l 0x530(%a2), %a0
	move.w (%a0), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	ble.s L17fec
	tst.w 0x556(%a2)
	beq.s L17fec
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L17fec:
	movea.l %a3, %a2
	move.w 0x556(%a2), %d0
	ext.l %d0
	asl.l #0x1, %d0
	lea.l 0x53e(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	move.w %d0, -0x8(%a6)
	clr.w %d0
	move.w %d0, -0x6(%a6)
	moveq #14,%d0
	move.w %d0, -0x2(%a6)
	movea.l %a3, %a0
	move.w 0x4f2(%a0), %d0
	movea.l %a0, %a2
	lea.l 0x4ee(%a2), %a2
	sub.w (%a2), %d0
	add.w -0x8(%a6), %d0
	move.w %d0, -0x4(%a6)
	move.w 0x4f0(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	move.l 0x10(%a0), -(%a7)
	move.l 0x534(%a0), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	moveq #-1,%d0
	movea.l %a3, %a0
	move.w %d0, 0x554(%a0)
L18050:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CTopicTree..DisplayPath:			| 0x1805c
	link.w %a6, #0xfef0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	movea.l %a3, %a2
	lea.l 0x530(%a2), %a2
	move.l (%a2), %d0
	move.l %d0, -0xc(%a6)
	moveq #0,%d1
	move.l %d1, %d7
	movea.l %a3, %a0
	move.l 0x10(%a0), %d1
	move.l %d1, -0x4(%a6)
	move.l 0x534(%a0), %d1
	move.l %d1, 0x10(%a0)
	movea.l (%a2), %a0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x30, %d1
	swap %d2
	mulu.w #0x30, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l %d0, %a1
	addq.w #0x2, %a1
	add.l %a1, %d1
	movea.l %d1, %a1
	move.w (%a1), %d0
	ext.l %d0
	adda.l %d0, %a0
	movea.l %a0, %a4
	lea.l -0x110(%a6), %a0
	move.l %a0, -0x10(%a6)
L180c4:
	cmpi.l #0xc8, %d7
	bge.s L1813e
	movea.l %a4, %a0
	tst.b (%a0)
	bne.s L1810e
	addq.w #0x1, %a4
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, %d6
	moveq #127,%d1
	cmp.l %d1, %d0
	bne.s L180ee
	bra.s L1813e
L180ee:
	movea.l %a4, %a2
	move.b -0x2(%a2), %d0
	movea.l -0x10(%a6), %a0
	addq.l #0x1, -0x10(%a6)
	move.b %d0, (%a0)
	move.b -0x1(%a2), %d0
	movea.l -0x10(%a6), %a0
	addq.l #0x1, -0x10(%a6)
	move.b %d0, (%a0)
	bra.s L180c4
L1810e:
	movea.l %a4, %a0
	move.b (%a0), %d0
	moveq #22,%d1
	cmp.b %d1, %d0
	bne.s L1812a
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	movea.l -0x10(%a6), %a0
	addq.l #0x1, -0x10(%a6)
	move.b %d0, (%a0)
	bra.s L1813e
L1812a:
	addq.l #0x1, %d7
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	movea.l -0x10(%a6), %a0
	addq.l #0x1, -0x10(%a6)
	move.b %d0, (%a0)
	bra.s L180c4
L1813e:
	movea.l -0x10(%a6), %a0
	addq.l #0x1, -0x10(%a6)
	clr.b (%a0)
	movea.l -0x10(%a6), %a0
	addq.l #0x1, -0x10(%a6)
	move.b #0x7f, (%a0)
	movea.l %a3, %a2
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, -0x8(%a6)
	move.w %d4, 0x30(%a2)
	pea.l -0x110(%a6)
	move.l %d3, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CText..DrawLine(%a5)
	move.w -0x6(%a6), 0x30(%a2)
	move.l -0x4(%a6), 0x10(%a2)
	pea.l -0x110(%a6)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CText..LineSize(%a5)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CTopicTree..GetPath:			| 0x181a0
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	moveq #48,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	move.l %d3, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a2, %a0
	movea.l 0x530(%a0), %a0
	addq.w #0x2, %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CTopicTree..GetPathSelection:			| 0x181f0
	link.w %a6, #0xfffc
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	move.w 0x556(%a2), %d0
	ext.l %d0
	move.l %d0, %d3
	moveq #0,%d0
	move.l %d0, %d6
	move.l G.3afc(%a5), -0x4(%a6)
	movea.l 0x530(%a2), %a0
	tst.w (%a0)
	bne.s L1821c
	moveq #-1,%d0
	jmp L1835e(%pc)
L1821c:
	movea.l 0x8(%a6), %a0
	lea.l 0x4ee(%a0), %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L1823a
	moveq #-1,%d0
	jmp L1835e(%pc)
L1823a:
	movea.l 0x8(%a6), %a2
	movea.l 0x530(%a2), %a3
	movea.l %a3, %a1
	move.l %d3, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	addq.w #0x2, %a3
	add.l %a3, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	movea.l %a1, %a3
	adda.l %d0, %a3
	movea.l %a3, %a4
	move.w 0xc(%a6), %d0
	ext.l %d0
	move.w 0x4ee(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, %d5
L18278:
	movea.l %a4, %a0
	tst.b (%a0)
	bne.w L1831a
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
	beq.s L182c6
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L182cc
	moveq #9,%d1
	cmp.l %d1, %d0
	beq.s L182d4
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L182dc
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L182e4
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L182ec
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.s L182f4
	moveq #6,%d1
	cmp.l %d1, %d0
	beq.s L182fc
	bra.s L18302
L182c6:
	moveq #-1,%d0
	jmp L1835e(%pc)
L182cc:
	move.l G.3afc(%a5), -0x4(%a6)
	bra.s L18302
L182d4:
	move.l G.3af8(%a5), -0x4(%a6)
	bra.s L18302
L182dc:
	move.l G.3af4(%a5), -0x4(%a6)
	bra.s L18302
L182e4:
	move.l G.3af0(%a5), -0x4(%a6)
	bra.s L18302
L182ec:
	move.l G.3aec(%a5), -0x4(%a6)
	bra.s L18302
L182f4:
	move.l G.3ae8(%a5), -0x4(%a6)
	bra.s L18302
L182fc:
	move.l G.3ae4(%a5), -0x4(%a6)
L18302:
	cmpi.l #0x7f, %d4
	ble.w L18278
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	bra.w L18278
L1831a:
	move.l -0x4(%a6), -(%a7)
	movea.l %a4, %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr JT.GCharWidth(%a5)
	addq.w #0x8, %a7
	add.l %d0, %d6
	move.l %d6, %d0
	cmp.l %d5, %d0
	ble.s L1833a
	move.l %d3, %d0
	bra.s L1835e
L1833a:
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	moveq #22,%d1
	cmp.b %d1, %d0
	bne.w L18278
	addq.l #0x1, %d3
	movea.l 0x8(%a6), %a0
	movea.l 0x530(%a0), %a0
	move.w (%a0), %d0
	ext.l %d0
	cmp.l %d3, %d0
	bne.w L18278
	moveq #-1,%d0
L1835e:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CTopicTree..DoIdle:			| 0x1836a
	link.w %a6, #0xfff4
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	move.l %d0, %d6
	pea.l -0xc(%a6)
	jsr JT.GetPtr(%a5)
	addq.w #0x4, %a7
	move.l -0xc(%a6), -(%a7)
	move.l %a3, -(%a7)
	jsr CTopicTree..GetPathSelection(%pc)
	move.l %d0, %d5
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L18400
	movea.l %a3, %a0
	move.w 0x554(%a0), %d1
	ext.l %d1
	cmp.l %d0, %d1
	beq.s L18400
	movea.l %a3, %a2
	move.w 0x554(%a2), %d3
	moveq #-1,%d0
	cmp.w %d0, %d3
	beq.s L183d2
	move.w %d3, %d4
	ext.l %d4
	move.l %d4, -(%a7)
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	asl.l #0x1, %d4
	lea.l 0x53e(%a2), %a2
	add.l %a2, %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CTopicTree..DisplayPath(%pc)
L183d2:
	move.l %d5, -(%a7)
	movea.l %a3, %a2
	move.w 0x2e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %d5, %d0
	asl.l #0x1, %d0
	lea.l 0x53e(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CTopicTree..DisplayPath(%pc)
	movea.l %a3, %a0
	move.w %d5, 0x554(%a0)
	moveq #1,%d0
	move.l %d0, %d6
L18400:
	cmpi.l #0xffffffff, %d5
	bne.s L18448
	movea.l %a3, %a0
	move.w 0x554(%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	beq.s L18448
	movea.l %a3, %a2
	lea.l 0x554(%a2), %a2
	move.w (%a2), %d3
	ext.l %d3
	move.l %d3, -(%a7)
	movea.l %a3, %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	asl.l #0x1, %d3
	lea.l 0x53e(%a0), %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CTopicTree..DisplayPath(%pc)
	moveq #-1,%d0
	move.w %d0, (%a2)
	moveq #1,%d0
	move.l %d0, %d6
L18448:
	move.l %d6, %d0
	beq.s L184a8
	movea.l %a3, %a2
	move.w 0x556(%a2), %d0
	ext.l %d0
	asl.l #0x1, %d0
	lea.l 0x53e(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	move.w %d0, -0x8(%a6)
	clr.w %d0
	move.w %d0, -0x6(%a6)
	moveq #14,%d0
	move.w %d0, -0x2(%a6)
	movea.l %a3, %a0
	move.w 0x4f2(%a0), %d0
	movea.l %a0, %a2
	lea.l 0x4ee(%a2), %a2
	sub.w (%a2), %d0
	add.w -0x8(%a6), %d0
	move.w %d0, -0x4(%a6)
	move.w 0x4f0(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	move.l 0x10(%a0), -(%a7)
	move.l 0x534(%a0), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
L184a8:
	move.l %a3, -(%a7)
	jsr JT.CScrollList..DoIdle(%a5)
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CTopicTree..DoClick:			| 0x184ba
	link.w %a6, #0xff58
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x10(%a6), %d4
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L184dc
	jmp L18620(%pc)
L184dc:
	move.l 0x14(%a6), -(%a7)
	move.l %a3, -(%a7)
	jsr CTopicTree..GetPathSelection(%pc)
	move.l %d0, %d5
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.w L18612
	move.l %d5, -(%a7)
	pea.l -0x94(%a6)
	move.l %a3, -(%a7)
	jsr CTopicTree..GetPath(%pc)
	moveq #46,%d0
	move.l %d0, -(%a7)
	pea.l -0x64(%a6)
	pea.l -0x92(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #46,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	lea.l 0x502(%a0), %a0
	move.l %a0, -(%a7)
	pea.l -0x92(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a3, %a0
	movea.l 0x530(%a0), %a2
	movea.l %a2, %a1
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	addq.w #0x2, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	movea.l %a1, %a2
	adda.l %d0, %a2
	move.l %a2, -0x4(%a6)
	moveq #0,%d0
	move.l %d0, %d6
L1855a:
	movea.l -0x4(%a6), %a2
	move.b (%a2), %d3
	moveq #22,%d0
	cmp.b %d0, %d3
	beq.s L1858c
	tst.b %d3
	bne.s L18574
	move.b 0x1(%a2), %d0
	moveq #127,%d1
	cmp.b %d1, %d0
	beq.s L1858c
L18574:
	movea.l -0x4(%a6), %a0
	addq.l #0x1, -0x4(%a6)
	move.b (%a0), %d0
	move.l %d6, %d1
	addq.l #0x1, %d6
	lea.l -0x36(%a6), %a0
	move.b %d0, (%a0, %d1.w)
	bra.s L1855a
L1858c:
	move.l %d6, %d0
	addq.l #0x1, %d6
	lea.l -0x36(%a6), %a2
	clr.b (%a2, %d0.w)
	move.l %d6, %d0
	move.b #0x7f, (%a2, %d0.w)
	movea.l -0x4(%a6), %a0
	addq.l #0x1, -0x4(%a6)
	clr.b (%a0)
	movea.l -0x4(%a6), %a0
	addq.l #0x1, -0x4(%a6)
	move.b #0x7f, (%a0)
	move.l %d5, %d0
	addq.l #0x1, %d0
	move.l %d0, %d6
L185bc:
	movea.l %a3, %a0
	movea.l 0x530(%a0), %a0
	move.w (%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	ble.s L185dc
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Pop(%a5)
	addq.l #0x1, %d6
	bra.s L185bc
L185dc:
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.w %d5, %d0
	addq.w #0x1, %d0
	movea.l %a3, %a2
	lea.l 0x530(%a2), %a2
	movea.l (%a2), %a0
	move.w %d0, (%a0)
	movea.l (%a2), %a0
	move.w (%a0), %d0
	subq.w #0x1, %d0
	movea.l %a3, %a0
	move.w %d0, 0x556(%a0)
	move.l %a0, -(%a7)
	jsr CTopicTree..DisplayTopicList(%pc)
	move.l %a3, -(%a7)
	jsr CTopicTree..DisplayIdentifier(%pc)
	bra.s L18620
L18612:
	move.l 0x14(%a6), -(%a7)
	move.l %d4, -(%a7)
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CScrollList..DoClick(%a5)
L18620:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CTopicTree..AddPath:			| 0x1862e
	link.w %a6, #0xfffc
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a0
	movea.l 0x530(%a0), %a0
	move.w (%a0), %d0
	moveq #9,%d1
	cmp.w %d1, %d0
	bne.s L1864c
	jmp L1874e(%pc)
L1864c:
	movea.l %a4, %a0
	move.l 0x530(%a0), %d3
	move.l %d3, -0x4(%a6)
	movea.l %d3, %a0
	move.w (%a0), %d4
	beq.s L18680
	move.w %d4, %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	addq.w #0x2, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	bra.s L18686
L18680:
	move.l #0x1e2, %d0
L18686:
	add.l %d0, -0x4(%a6)
	tst.w %d4
	beq.s L186b4
L1868e:
	movea.l -0x4(%a6), %a2
	tst.b (%a2)
	bne.s L186a2
	move.b 0x1(%a2), %d0
	moveq #127,%d1
	cmp.b %d1, %d0
	bne.s L186a2
	bra.s L186a8
L186a2:
	addq.l #0x1, -0x4(%a6)
	bra.s L1868e
L186a8:
	movea.l -0x4(%a6), %a0
	addq.l #0x1, -0x4(%a6)
	move.b #0x16, (%a0)
L186b4:
	movea.l -0x4(%a6), %a0
	movea.l %a4, %a1
	suba.l 0x530(%a1), %a0
	move.l %a0, %d5
L186c0:
	movea.l 0xc(%a6), %a0
	addq.l #0x1, 0xc(%a6)
	move.b (%a0), %d0
	movea.l -0x4(%a6), %a0
	addq.l #0x1, -0x4(%a6)
	move.b %d0, (%a0)
	tst.b %d0
	bne.s L186c0
	movea.l 0xc(%a6), %a0
	addq.l #0x1, 0xc(%a6)
	move.b (%a0), %d0
	movea.l -0x4(%a6), %a0
	addq.l #0x1, -0x4(%a6)
	move.b %d0, (%a0)
	moveq #127,%d1
	cmp.b %d1, %d0
	bne.s L186c0
	moveq #46,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a2
	lea.l 0x530(%a2), %a2
	movea.l (%a2), %a3
	move.w (%a3), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	addq.w #0x2, %a3
	add.l %a3, %d0
	movea.l %d0, %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	move.l 0x10(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l (%a2), %a0
	move.w (%a0), %d0
	addq.w #0x1, (%a0)
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l (%a2), %a0
	addq.w #0x2, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w %d5, (%a0)
L1874e:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CTopicTree..RemoveLastPath:			| 0x1875c
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	movea.l 0x530(%a0), %a0
	tst.w (%a0)
	bne.s L18774
	bra.s L187c2
L18774:
	movea.l %a3, %a2
	lea.l 0x530(%a2), %a2
	movea.l (%a2), %a0
	subq.w #0x1, (%a0)
	move.l (%a2), %d3
	movea.l %d3, %a4
	movea.l %d3, %a0
	move.w (%a0), %d4
	beq.s L187aa
	move.w %d4, %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	addq.w #0x2, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	bra.s L187b0
L187aa:
	move.l #0x1e2, %d0
L187b0:
	adda.l %d0, %a4
	subq.w #0x1, %a4
	movea.l %a4, %a0
	addq.w #0x1, %a4
	clr.b (%a0)
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b #0x7f, (%a0)
L187c2:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
