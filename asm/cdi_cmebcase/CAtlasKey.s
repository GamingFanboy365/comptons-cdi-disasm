CAtlasKey..Initialize:			| 0x0513a
	link.w %a6, #0xffe4
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	lea.l G.4028(%a5), %a0
	lea.l -0x1c(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l G.4020(%a5), %a0
	lea.l -0x14(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.l 0x18(%a6), -(%a7)
	move.l 0x14(%a6), -(%a7)
	move.l 0x10(%a6), -(%a7)
	pea.l -0x14(%a6)
	pea.l -0x1c(%a6)
	move.l 0xc(%a6), -(%a7)
	moveq #14,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CKeyboard..IKeyboard(%a5)
	lea.l -0x1c(%a6), %a0
	movea.l %a4, %a1
	lea.l 0x626(%a1), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l -0x14(%a6), %a0
	movea.l %a4, %a1
	lea.l 0x62e(%a1), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	pea.l G.4018(%a5)	| "ATLAS_LABELS"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %a4, %a2
	lea.l 0x636(%a2), %a2
	move.l %d0, (%a2)
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.s L051d6
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a3
	movea.l %d0, %a0
	move.l %a3, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a3, (%a0)
L051d6:
	move.l -0xc(%a6), %d0
	movea.l %a4, %a0
	move.l %d0, 0x63a(%a0)
	clr.l -(%a7)
	move.l (%a2), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	moveq #2,%d0
	movea.l %a4, %a0
	move.l %d0, 0x61a(%a0)
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CAtlasKey..Start:			| 0x05200
	link.w %a6, #0xfffc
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
	moveq #14,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #14,%d0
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
	move.l %d0, -0x4(%a6)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetSResource(%a5)
	move.l %d0, -0x4(%a6)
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
	move.l #0x400, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.l 0x63a(%a0), -(%a7)
	jsr JT.CMatch..AllocateBlocks(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L053e0
	pea.l G.400a(%a5)	| "CAtlaskey: No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L053e0:
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	move.l 0x63a(%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	move.l %a4, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CKeyboard..StartKeyboard(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x3c(%a0), %a0
	jsr (%a0)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CAtlasKey..Close:			| 0x0542a
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l %a2, -(%a7)
	jsr JT.CKeyboard..CloseKeyboard(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	moveq #8,%d0
	move.l %d0, -(%a7)
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransparency(%a5)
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

CAtlasKey..DoCommand:			| 0x05496
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L054ca
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L054ca
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L054ca
	cmpi.l #0x10f, %d0
	beq.s L054ca
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L054d0
	bra.s L054e4
L054ca:
	move.l %a2, -(%a7)
	jsr CAtlasKey..Close(%pc)
L054d0:
	move.l %d3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.s L054ec
L054e4:
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CKeyboard..DoCommand(%a5)
L054ec:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CAtlasKey..DoClick:			| 0x054f8
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	move.l 0x14(%a6), -(%a7)
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CKeyboard..DoClick(%a5)
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CAtlasKey..DisplayMatching:			| 0x05528
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	movea.l %a3, %a2
	lea.l 0x63a(%a2), %a2
	movea.l (%a2), %a0
	move.l %d0, 0x72(%a0)
	movea.l %a3, %a0
	lea.l 0x4d6(%a0), %a0
	move.l %a0, -(%a7)
	movea.l (%a2), %a2
	move.l 0x5e(%a2), -(%a7)
	pea.l JT.PrepareName(%a5)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CMatch..StartMatching(%a5)
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x24c(%a0)
	move.l %a0, -(%a7)
	jsr JT.CText..StartText(%a5)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CAtlasKey..ReadBlock:			| 0x05576
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l %d5, -(%a7)
	move.l %d4, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	movea.l %a3, %a0
	move.l 0x63a(%a0), -(%a7)
	jsr JT.CMatch..ReadOneBlock(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x250(%a0)
	moveq #0,%d0
	move.l %d0, %d6
L055b0:
	move.l %d6, %d3
	moveq #4,%d0
	cmp.l %d0, %d3
	bge.s L055dc
	move.l %d4, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w 0x2(%a0), %d0
	asl.l #0x2, %d3
	add.l %a2, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.w %d0, 0x2(%a0)
	addq.l #0x1, %d6
	bra.s L055b0
L055dc:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CAtlasKey..ListSelection:			| 0x055ea
	link.w %a6, #0xfbf8
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l 0x14(%a6), %d3
L055fe:
	movea.l %a4, %a0
	tst.b (%a0)
	bne.s L0567e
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
	bne.s L05622
	jmp L056b6(%pc)
L05622:
	cmpi.l #0x89, %d4
	bne.s L0566a
	moveq #6,%d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	movea.l %a4, %a2
	addq.w #0x2, %a2
	move.l %a2, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	pea.l -0x408(%a6)
	pea.l -0x8(%a6)
	movea.l %a3, %a0
	move.l 0x63a(%a0), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	move.l %a4, -(%a7)
	pea.l -0x208(%a6)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	bra.s L05684
L0566a:
	cmpi.l #0x7f, %d4
	ble.s L055fe
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	bra.s L055fe
L0567e:
	addq.w #0x1, %a4
	bra.w L055fe
L05684:
	move.l %a3, -(%a7)
	jsr CAtlasKey..Close(%pc)
	movea.l G.34c4(%a5), %a0
	move.l 0x3ee(%a0), -(%a7)
	pea.l -0x408(%a6)
	moveq #48,%d0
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
L056b6:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)
