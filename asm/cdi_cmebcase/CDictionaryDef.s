CDictionaryDef..Initialize:			| 0x0a120
	link.w %a6, #0xfff8
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
	lea.l G.3d8c(%a5), %a0
	lea.l -0x8(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.l 0x18(%a6), -(%a7)
	pea.l -0x8(%a6)
	move.l 0x14(%a6), -(%a7)
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CScrollList..IScrollList(%a5)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CText..SetHiliteMode(%a5)
	pea.l G.3d84(%a5)	| "DICTIONARY"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %a2, %a0
	move.l %d0, 0x4ee(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CDictionaryDef..Start:			| 0x0a184
	link.w %a6, #0xffd4
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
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
	moveq #7,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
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
	move.l %d0, -0x2c(%a6)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetSResource(%a5)
	move.l %d0, -0x2c(%a6)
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
	move.l #0x13e, -(%a7)
	move.l #0x147, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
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
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..UseSegment(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, G.3ae8(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d1, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, G.3ae4(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d2, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, G.3af4(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d4, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, G.3aec(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d5, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, G.3af8(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d3, -(%a7)
	pea.l -0x1c(%a6)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResInfo(%a5)
	move.l -0x10(%a6), -(%a7)
	clr.l -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x4(%a6)
	tst.l %d0
	bne.s L0a422
	pea.l G.3d78(%a5)	| "No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0a422:
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d3, -(%a7)
	move.l -0x4(%a6), -(%a7)
	clr.l -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..LoadResource(%a5)
	move.l %d0, G.3af0(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d6, -(%a7)
	pea.l -0x1c(%a6)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResInfo(%a5)
	move.l -0x10(%a6), -(%a7)
	clr.l -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x4(%a6)
	tst.l %d0
	bne.s L0a478
	pea.l G.3d78(%a5)	| "No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0a478:
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d6, -(%a7)
	move.l -0x4(%a6), -(%a7)
	clr.l -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..LoadResource(%a5)
	move.l %d0, G.3ae0(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d7, -(%a7)
	pea.l -0x1c(%a6)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResInfo(%a5)
	move.l -0x10(%a6), -(%a7)
	clr.l -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x4(%a6)
	tst.l %d0
	bne.s L0a4ce
	pea.l G.3d78(%a5)	| "No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0a4ce:
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d7, -(%a7)
	move.l -0x4(%a6), -(%a7)
	clr.l -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..LoadResource(%a5)
	move.l %d0, G.3adc(%a5)
	movea.l %a3, %a2
	move.l 0x4ee(%a2), -(%a7)
	clr.l -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x28(%a6)
	movea.l %d0, %a0
	move.l 0x3e(%a0), %d0
	move.l %d0, 0x4f2(%a2)
	clr.l -(%a7)
	pea.l -0x24(%a6)
	pea.l -0x20(%a6)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	move.l -0x24(%a6), -(%a7)
	move.l %a2, -(%a7)
	jsr CDictionaryDef..GotoEntry(%pc)
	jsr JT.FlushAllEvents(%a5)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CDictionaryDef..GotoEntry:			| 0x0a536
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	moveq #48,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	lea.l 0x4f6(%a2), %a2
	move.l %a2, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0x216(%a0)
	moveq #-1,%d0
	move.l %d0, 0x260(%a0)
	moveq #-1,%d0
	move.w %d0, 0x2a(%a0)
	move.l %a0, -(%a7)
	jsr JT.CText..ClearPage(%a5)
	moveq #0,%d0
	move.l %d0, %d4
L0a57a:
	move.l %d4, %d3
	moveq #4,%d0
	cmp.l %d0, %d3
	bge.s L0a598
	moveq #-1,%d0
	asl.l #0x2, %d3
	movea.l %a3, %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.w %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L0a57a
L0a598:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x222(%a2)
	move.w 0x522(%a2), %d0
	move.w %d0, 0x220(%a2)
	clr.w %d0
	move.w %d0, 0x22a(%a2)
	clr.w %d0
	move.w %d0, 0x228(%a2)
	move.l 0x51a(%a2), %d0
	move.l %d0, 0x250(%a2)
	move.l 0x51e(%a2), %d0
	move.l %d0, 0x24c(%a2)
	move.w 0x524(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x34(%a0), %a0
	jsr (%a0)
	move.l %a2, -(%a7)
	jsr JT.CText..ClearOffscreen(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CText..ResetLCT(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.w 0x2e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CText..DrawPage(%a5)
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CDictionaryDef..Close:			| 0x0a60c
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

CDictionaryDef..DoCommand:			| 0x0a668
	link.w %a6, #0xfffc
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	cmpi.l #0x147, %d0
	beq.s L0a698
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L0a6c8
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L0a700
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L0a706
	bra.w L0a71a
L0a698:
	move.l %a2, -(%a7)
	jsr CDictionaryDef..Close(%pc)
	movea.l G.34c4(%a5), %a0
	move.l 0x3d6(%a0), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.s L0a722
L0a6c8:
	move.l %a2, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..CompareType(%a5)
	tst.l %d0
	beq.s L0a700
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Pop(%a5)
	clr.l -(%a7)
	pea.l -0x4(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	move.l -0x4(%a6), -(%a7)
	move.l %a2, -(%a7)
	jsr CDictionaryDef..GotoEntry(%pc)
	bra.s L0a722
L0a700:
	move.l %a2, -(%a7)
	jsr CDictionaryDef..Close(%pc)
L0a706:
	move.l %d3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.s L0a722
L0a71a:
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CScrollList..DoCommand(%a5)
L0a722:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CDictionaryDef..DoClick:			| 0x0a72e
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0a74e
	bra.s L0a75c
L0a74e:
	move.l 0x14(%a6), -(%a7)
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CScrollList..DoClick(%a5)
L0a75c:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CDictionaryDef..ReadBlock:			| 0x0a76a
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	movea.l %a3, %a2
	move.l 0x4ee(%a2), -(%a7)
	move.l 0x4f2(%a2), %d0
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

CDictionaryDef..ListSelection:			| 0x0a7c2
	link.w %a6, #0xfd7c
	movem.l %d3-%d6/%a2, -(%a7)
	move.l 0x10(%a6), -(%a7)
	move.w 0xc(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x184(%a6)
	pea.l -0x84(%a6)
	move.l 0x8(%a6), -(%a7)
	jsr JT.CText..GetWord(%a5)
	moveq #0,%d0
	move.l %d0, %d4
	moveq #0,%d0
	move.l %d0, %d5
L0a7ee:
	move.l %d4, %d3
	lea.l -0x184(%a6), %a2
	tst.b (%a2, %d3.w)
	bne.s L0a808
	addq.l #0x1, %d3
	move.b (%a2, %d3.w), %d0
	moveq #127,%d1
	cmp.b %d1, %d0
	beq.w L0a890
L0a808:
	move.l %d4, %d0
	lea.l -0x184(%a6), %a0
	tst.b (%a0, %d0.w)
	bne.s L0a874
	move.l %d4, %d0
	addq.l #0x1, %d0
	lea.l -0x184(%a6), %a0
	move.b (%a0, %d0.w), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, %d6
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L0a83e
	moveq #23,%d1
	cmp.l %d1, %d0
	beq.s L0a83e
	moveq #24,%d1
	cmp.l %d1, %d0
	beq.s L0a83e
	moveq #2,%d1
	cmp.l %d1, %d0
	bne.s L0a850
L0a83e:
	addq.l #0x2, %d4
L0a840:
	move.l %d4, %d0
	lea.l -0x184(%a6), %a0
	tst.b (%a0, %d0.w)
	beq.s L0a7ee
	addq.l #0x1, %d4
	bra.s L0a840
L0a850:
	cmpi.l #0x7f, %d6
	ble.s L0a86e
	move.l %d4, %d0
	addq.l #0x2, %d0
	lea.l -0x184(%a6), %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	add.l %d0, %d4
	bra.s L0a7ee
L0a86e:
	addq.l #0x2, %d4
	bra.w L0a7ee
L0a874:
	move.l %d4, %d0
	addq.l #0x1, %d4
	lea.l -0x184(%a6), %a0
	move.b (%a0, %d0.w), %d0
	move.l %d5, %d1
	addq.l #0x1, %d5
	lea.l -0x284(%a6), %a0
	move.b %d0, (%a0, %d1.w)
	bra.w L0a7ee
L0a890:
	move.l %d5, %d3
	lea.l -0x284(%a6), %a2
	clr.b (%a2, %d3.w)
	addq.l #0x1, %d3
	move.b #0x7f, (%a2, %d3.w)
	move.w -0x84(%a6), %d0
	bne.w L0a9ac
	move.b -0x284(%a6), %d0
	bne.s L0a8bc
	cmpi.b #0x7f, -0x283(%a6)
	bne.s L0a8bc
	jmp L0a9ac(%pc)
L0a8bc:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0a8d6
	moveq #106,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0a9ac(%pc)
L0a8d6:
	pea.l -0x284(%a6)
	pea.l -0x68(%a6)
	movea.l G.34c4(%a5), %a0
	move.l 0x424(%a0), -(%a7)
	jsr JT.CFlexion..FindClosestWord(%a5)
	tst.l %d0
	bne.s L0a8f2
	jmp L0a9ac(%pc)
L0a8f2:
	clr.l -(%a7)
	pea.l -0x4(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l -0x4(%a6), %a0
	move.w 0xc(%a6), 0x30(%a0)
	movea.l 0x8(%a6), %a0
	move.w 0x220(%a0), %d0
	add.w 0xe(%a6), %d0
	movea.l -0x4(%a6), %a0
	move.w %d0, 0x32(%a0)
	movea.l 0x8(%a6), %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w (%a0), %d0
	movea.l -0x4(%a6), %a0
	move.w %d0, 0x2e(%a0)
	movea.l 0x8(%a6), %a0
	move.w 0x220(%a0), %d0
	movea.l -0x4(%a6), %a0
	move.w %d0, 0x2c(%a0)
	moveq #-1,%d0
	move.w %d0, -0x8(%a6)
	clr.w %d0
	move.w %d0, -0x6(%a6)
	moveq #48,%d0
	move.l %d0, -(%a7)
	pea.l -0x38(%a6)
	pea.l -0x68(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l -0x4(%a6), %a0
	move.l 0x20(%a0), %d0
	cmp.l -0x48(%a6), %d0
	bne.s L0a98c
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Pop(%a5)
L0a98c:
	move.l 0x8(%a6), -(%a7)
	pea.l -0x38(%a6)
	moveq #52,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	pea.l -0x68(%a6)
	move.l 0x8(%a6), -(%a7)
	jsr CDictionaryDef..GotoEntry(%pc)
L0a9ac:
	movem.l (%a7)+, %d3-%d6/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)
