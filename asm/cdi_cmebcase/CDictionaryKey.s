CDictionaryKey..Initialize:			| 0x0a9ba
	link.w %a6, #0xfff0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
	lea.l G.3d34(%a5), %a0
	lea.l -0x10(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l G.3d2c(%a5), %a0
	lea.l -0x8(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.l 0x18(%a6), -(%a7)
	move.l 0x14(%a6), -(%a7)
	move.l %a4, -(%a7)
	pea.l -0x8(%a6)
	pea.l -0x10(%a6)
	move.l %a3, -(%a7)
	moveq #6,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CKeyboard..IKeyboard(%a5)
	lea.l -0x10(%a6), %a0
	movea.l %a2, %a1
	lea.l 0x626(%a1), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l -0x8(%a6), %a0
	movea.l %a2, %a1
	lea.l 0x62e(%a1), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CDictionaryKey..Start:			| 0x0aa2e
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
	moveq #6,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #6,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	move.l #0x49464620, -(%a7)	| 'IFF '
	move.l #0x400, -(%a7)
	movea.l %a3, %a0
	movea.l 0x10(%a0), %a1
	move.l 0x4(%a1), -(%a7)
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
	movea.l %a3, %a0
	movea.l 0x10(%a0), %a1
	move.b 0x1b(%a1), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	movea.l %a3, %a2
	lea.l 0x384(%a2), %a2
	move.l (%a2), -(%a7)
	move.l #0x100, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a2), -(%a7)
	move.l #0x101, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a2), -(%a7)
	move.l #0x102, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CKeyboard..StartKeyboard(%a5)
	move.l %a3, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	movea.l G.30b4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x30(%a0), %a0
	jsr (%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	jsr JT.WebsterName(%a5)
	move.l #0x400, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.l 0x636(%a0), -(%a7)
	jsr JT.CMatch..AllocateBlocks(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L0abbe
	pea.l G.3d24(%a5)	| "No memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0abbe:
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x3c(%a0), %a0
	jsr (%a0)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CDictionaryKey..Close:			| 0x0abd6
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	clr.l -(%a7)
	jsr JT.WebsterName(%a5)
	movea.l %a3, %a2
	move.l 0x636(%a2), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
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

CDictionaryKey..DoCommand:			| 0x0ac46
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L0ac6c
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L0ac84
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L0aca2
	bra.s L0acb6
L0ac6c:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0ac84
	moveq #101,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	bra.s L0acbe
L0ac84:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0ac9c
	moveq #102,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	bra.s L0acbe
L0ac9c:
	move.l %a2, -(%a7)
	jsr CDictionaryKey..Close(%pc)
L0aca2:
	move.l %d3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.s L0acbe
L0acb6:
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CKeyboard..DoCommand(%a5)
L0acbe:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CDictionaryKey..DoClick:			| 0x0acca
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

CDictionaryKey..DisplayMatching:			| 0x0acfa
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x24c(%a2)
	moveq #0,%d0
	move.l %d0, 0x250(%a2)
	moveq #0,%d0
	lea.l 0x636(%a2), %a2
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
	move.l %a3, -(%a7)
	jsr JT.CText..StartText(%a5)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CDictionaryKey..ReadBlock:			| 0x0ad4c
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
	move.l 0x636(%a0), -(%a7)
	jsr JT.CMatch..ReadOneBlock(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x250(%a0)
	moveq #0,%d0
	move.l %d0, %d6
L0ad86:
	move.l %d6, %d3
	moveq #4,%d0
	cmp.l %d0, %d3
	bge.s L0adb2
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
	bra.s L0ad86
L0adb2:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CDictionaryKey..ListSelection:			| 0x0adc0
	link.w %a6, #0xfbc4
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l 0x14(%a6), %d4
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0adee
	moveq #106,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0aec2(%pc)
L0adee:
	movea.l %a4, %a0
	tst.b (%a0)
	bne.s L0ae6e
	addq.w #0x1, %a4
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, %d5
	moveq #127,%d1
	cmp.l %d1, %d0
	bne.s L0ae12
	jmp L0aec2(%pc)
L0ae12:
	cmpi.l #0x89, %d5
	bne.s L0ae5a
	moveq #6,%d0
	move.l %d0, -(%a7)
	pea.l -0x3c(%a6)
	movea.l %a4, %a2
	addq.w #0x2, %a2
	move.l %a2, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	pea.l -0x43c(%a6)
	pea.l -0x3c(%a6)
	movea.l %a3, %a0
	move.l 0x636(%a0), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	move.l %a4, -(%a7)
	pea.l -0x23c(%a6)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	bra.s L0ae74
L0ae5a:
	cmpi.l #0x7f, %d5
	ble.s L0adee
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	bra.s L0adee
L0ae6e:
	addq.w #0x1, %a4
	bra.w L0adee
L0ae74:
	move.l %a3, -(%a7)
	jsr CDictionaryKey..Close(%pc)
	moveq #48,%d0
	move.l %d0, -(%a7)
	pea.l -0x34(%a6)
	pea.l -0x43c(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #-1,%d0
	move.w %d0, -0x4(%a6)
	movea.l G.34c4(%a5), %a0
	move.l 0x3da(%a0), -(%a7)
	pea.l -0x34(%a6)
	moveq #52,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	move.l 0x3da(%a0), %d3
	move.l %d3, -(%a7)
	movea.l %d3, %a0
	movea.l (%a0), %a0
	movea.l 0x8(%a0), %a0
	jsr (%a0)
L0aec2:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)
