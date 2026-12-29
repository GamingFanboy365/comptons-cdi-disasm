CSearchResult..Initialize:			| 0x117e6
	link.w %a6, #0xffe4
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	lea.l G.399c(%a5), %a0
	lea.l -0x1c(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l G.3994(%a5), %a0
	lea.l -0x14(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.s L11834
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a2, (%a0)
L11834:
	move.l -0xc(%a6), %d0
	movea.l %a3, %a2
	move.l %d0, 0x4da(%a2)
	move.l %a2, -(%a7)
	pea.l -0x14(%a6)
	move.l 0x14(%a6), -(%a7)
	move.l 0x10(%a6), -(%a7)
	move.l %a4, -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CScrollList..IScrollList(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CText..SetHiliteMode(%a5)
	lea.l -0x1c(%a6), %a0
	lea.l 0x4f6(%a2), %a2
	move.l (%a0)+, (%a2)+
	move.l (%a0)+, (%a2)+
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CSearchResult..Start:			| 0x1187a
	link.w %a6, #0xfdec
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ca(%a0), %a0
	move.l 0x63e(%a0), %d0
	movea.l 0x8(%a6), %a2
	move.l %d0, 0x4d6(%a2)
	clr.l -(%a7)
	move.l %d0, -(%a7)
	lea.l 0x4da(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	move.l 0x8(%a6), -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x30(%a0), %a0
	jsr (%a0)
	moveq #3,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #22,%d0
	move.l %d0, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	moveq #22,%d0
	movea.l 0x8(%a6), %a0
	move.w %d0, 0x21e(%a0)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, G.3af8(%a5)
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
	move.l %d0, -0x214(%a6)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x12c, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x214(%a6)
	movea.l 0x8(%a6), %a0
	movea.l 0x10(%a0), %a1
	move.b 0x1b(%a1), %d1
	ext.w %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	clr.l -(%a7)
	movea.l 0x8(%a6), %a0
	movea.l 0x10(%a0), %a1
	moveq #18,%d0
	adda.l %d0, %a1
	move.l %a1, -(%a7)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l 0x8(%a6), %a3
	lea.l 0x384(%a3), %a3
	move.l (%a3), -(%a7)
	move.l #0x100, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a3), -(%a7)
	move.l #0x101, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a3), -(%a7)
	move.l #0x102, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a3), -(%a7)
	move.l #0x106, -(%a7)
	move.l #0x124, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a3), -(%a7)
	move.l #0x10d, -(%a7)
	move.l #0x125, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a3), -(%a7)
	move.l #0x10a, -(%a7)
	move.l #0x126, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a3), -(%a7)
	move.l #0x109, -(%a7)
	move.l #0x127, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a3), -(%a7)
	move.l #0x10b, -(%a7)
	move.l #0x128, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a3), -(%a7)
	move.l #0x10c, -(%a7)
	move.l #0x129, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l 0x8(%a6), -(%a7)
	jsr JT.CScrollList..StartList(%a5)
	clr.l -(%a7)
	movea.l 0x8(%a6), %a3
	lea.l 0x542(%a3), %a3
	move.l %a3, -(%a7)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l (%a3), %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	movea.l 0x8(%a6), %a4
	lea.l 0x506(%a4), %a4
	move.l %d0, (%a4)
	movea.l (%a3), %a0
	move.b 0x1(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %a2, -0x10(%a6)
	movea.l 0x8(%a6), %a2
	lea.l 0x50a(%a2), %a2
	move.l %d0, (%a2)
	movea.l (%a3), %a0
	move.b 0x2(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %a2, -0xc(%a6)
	movea.l 0x8(%a6), %a2
	lea.l 0x50e(%a2), %a2
	move.l %d0, (%a2)
	movea.l (%a3), %a0
	move.b 0x3(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %a2, -0x8(%a6)
	movea.l 0x8(%a6), %a2
	lea.l 0x512(%a2), %a2
	move.l %d0, (%a2)
	movea.l (%a3), %a0
	move.b 0x4(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %a2, -0x4(%a6)
	movea.l 0x8(%a6), %a2
	lea.l 0x516(%a2), %a2
	move.l %d0, (%a2)
	movea.l (%a3), %a0
	move.b 0x5(%a0), %d0
	ext.w %d0
	ext.l %d0
	movea.l 0x8(%a6), %a3
	lea.l 0x51a(%a3), %a3
	move.l %d0, (%a3)
	move.l #0x106, -(%a7)
	move.l (%a4), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x109, -(%a7)
	movea.l -0xc(%a6), %a0
	move.l (%a0), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10c, -(%a7)
	movea.l -0x8(%a6), %a0
	move.l (%a0), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10a, -(%a7)
	movea.l -0x4(%a6), %a0
	move.l (%a0), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10d, -(%a7)
	move.l (%a2), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10b, -(%a7)
	move.l (%a3), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l -0x10(%a6), %a0
	move.l (%a0), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	movea.l -0x10(%a6), %a0
	movea.l (%a0), %a1
	movea.l 0x8(%a1), %a1
	move.l 0x3e(%a1), %d0
	movea.l 0x8(%a6), %a1
	move.l %d0, 0x51e(%a1)
	move.l #0x400, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l (%a0), -(%a7)
	jsr JT.CMatch..AllocateBlocks(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L11c2c
	pea.l G.398c(%a5)	| "No memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L11c2c:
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
	moveq #0,%d0
	move.l %d0, %d3
L11c6e:
	cmpi.l #0x3, %d3
	bge.s L11cc0
	move.l #0x3e80, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d3, %d1
	asl.l #0x2, %d1
	movea.l 0x8(%a6), %a0
	lea.l 0x522(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	tst.l %d0
	bne.s L11ca8
	pea.l G.3982(%a5)	| "No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L11ca8:
	moveq #0,%d0
	move.l %d3, %d1
	asl.l #0x2, %d1
	movea.l 0x8(%a6), %a0
	lea.l 0x532(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d3
	bra.s L11c6e
L11cc0:
	move.l #0x3e80, -(%a7)
	clr.l -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x52e(%a0)
	tst.l %d0
	bne.s L11ce6
	pea.l G.397a(%a5)	| "no mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L11ce6:
	moveq #0,%d0
	movea.l 0x8(%a6), %a2
	move.l %d0, 0x53e(%a2)
	lea.l 0x542(%a2), %a2
	movea.l (%a2), %a0
	moveq #14,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	pea.l -0x210(%a6)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	movea.l (%a2), %a0
	tst.b 0x3e(%a0)
	beq.s L11d34
	pea.l G.3972(%a5)
	pea.l -0x210(%a6)
	jsr JT.strcat(%a5)
	addq.w #0x8, %a7
	movea.l 0x8(%a6), %a0
	movea.l 0x542(%a0), %a0
	moveq #62,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	pea.l -0x210(%a6)
	jsr JT.strcat(%a5)
	addq.w #0x8, %a7
L11d34:
	movea.l 0x8(%a6), %a0
	movea.l 0x542(%a0), %a0
	tst.b 0x6e(%a0)
	beq.s L11d68
	pea.l G.3972(%a5)
	pea.l -0x210(%a6)
	jsr JT.strcat(%a5)
	addq.w #0x8, %a7
	movea.l 0x8(%a6), %a0
	movea.l 0x542(%a0), %a0
	moveq #110,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	pea.l -0x210(%a6)
	jsr JT.strcat(%a5)
	addq.w #0x8, %a7
L11d68:
	movea.l 0x8(%a6), %a2
	move.w 0x4fa(%a2), %d0
	ext.l %d0
	lea.l 0x4f6(%a2), %a2
	move.w (%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, -(%a7)
	pea.l -0x110(%a6)
	pea.l -0x210(%a6)
	jsr JT.ReduceText(%a5)
	lea.l 0xc(%a7), %a7
	movea.l 0x8(%a6), %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x4f8(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x110(%a6)
	move.l G.3afc(%a5), -(%a7)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	move.l 0x8(%a6), -(%a7)
	jsr CSearchResult..GetIndice(%pc)
	move.l 0x8(%a6), -(%a7)
	jsr CSearchResult..DisplayMatching(%pc)
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CSearchResult..Close:			| 0x11dd8
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.l 0x4da(%a2), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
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

CSearchResult..DoCommand:			| 0x11e3c
	link.w %a6, #0xfffc
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L11eac
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L11f04
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L11f04
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L11f0a
	cmpi.l #0x124, %d0
	beq.w L11f20
	cmpi.l #0x125, %d0
	beq.w L11f4a
	cmpi.l #0x126, %d0
	beq.w L11f74
	cmpi.l #0x127, %d0
	beq.w L11f9e
	cmpi.l #0x128, %d0
	beq.w L11fc6
	cmpi.l #0x129, %d0
	beq.w L11fee
	bra.w L12016
L11eac:
	clr.l -(%a7)
	pea.l -0x4(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l %a3, %a2
	move.l 0x506(%a2), %d0
	movea.l -0x4(%a6), %a0
	move.b %d0, (%a0)
	move.l 0x50a(%a2), %d0
	movea.l -0x4(%a6), %a0
	move.b %d0, 0x1(%a0)
	move.l 0x50e(%a2), %d0
	movea.l -0x4(%a6), %a0
	move.b %d0, 0x2(%a0)
	move.l 0x512(%a2), %d0
	movea.l -0x4(%a6), %a0
	move.b %d0, 0x3(%a0)
	move.l 0x516(%a2), %d0
	movea.l -0x4(%a6), %a0
	move.b %d0, 0x4(%a0)
	move.l 0x51a(%a2), %d0
	movea.l -0x4(%a6), %a0
	move.b %d0, 0x5(%a0)
L11f04:
	move.l %a3, -(%a7)
	jsr CSearchResult..Close(%pc)
L11f0a:
	move.l %d3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L1201e
L11f20:
	movea.l %a3, %a2
	lea.l 0x506(%a2), %a2
	move.l (%a2), %d0
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, (%a2)
	move.l #0x106, -(%a7)
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l %a3, -(%a7)
	jsr CSearchResult..DisplayMatching(%pc)
	bra.w L1201e
L11f4a:
	movea.l %a3, %a2
	lea.l 0x516(%a2), %a2
	move.l (%a2), %d0
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, (%a2)
	move.l #0x10d, -(%a7)
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l %a3, -(%a7)
	jsr CSearchResult..DisplayMatching(%pc)
	bra.w L1201e
L11f74:
	movea.l %a3, %a2
	lea.l 0x512(%a2), %a2
	move.l (%a2), %d0
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, (%a2)
	move.l #0x10a, -(%a7)
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l %a3, -(%a7)
	jsr CSearchResult..DisplayMatching(%pc)
	bra.w L1201e
L11f9e:
	movea.l %a3, %a2
	lea.l 0x50a(%a2), %a2
	move.l (%a2), %d0
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, (%a2)
	move.l #0x109, -(%a7)
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l %a3, -(%a7)
	jsr CSearchResult..DisplayMatching(%pc)
	bra.s L1201e
L11fc6:
	movea.l %a3, %a2
	lea.l 0x51a(%a2), %a2
	move.l (%a2), %d0
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, (%a2)
	move.l #0x10b, -(%a7)
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l %a3, -(%a7)
	jsr CSearchResult..DisplayMatching(%pc)
	bra.s L1201e
L11fee:
	movea.l %a3, %a2
	lea.l 0x50e(%a2), %a2
	move.l (%a2), %d0
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, (%a2)
	move.l #0x10c, -(%a7)
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l %a3, -(%a7)
	jsr CSearchResult..DisplayMatching(%pc)
	bra.s L1201e
L12016:
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CScrollList..DoCommand(%a5)
L1201e:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CSearchResult..DoClick:			| 0x1202a
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L1204a
	bra.s L12058
L1204a:
	move.l 0x14(%a6), -(%a7)
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CScrollList..DoClick(%a5)
L12058:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CSearchResult..ListSelection:			| 0x12066
	link.w %a6, #0xfd6c
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l 0x14(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L12096
	move.l #0x3ed, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L1229e(%pc)
L12096:
	movea.l %a4, %a0
	tst.b (%a0)
	bne.w L1211c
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
	bne.s L120ba
	bra.s L12122
L120ba:
	cmpi.l #0x89, %d4
	bne.s L120e0
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	move.l %d0, %d5
	move.l %d0, -(%a7)
	pea.l -0x294(%a6)
	movea.l %a4, %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
L120e0:
	cmpi.l #0x88, %d4
	bne.s L12106
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	move.l %d0, %d5
	move.l %d0, -(%a7)
	pea.l -0xc(%a6)
	movea.l %a4, %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
L12106:
	cmpi.l #0x7f, %d4
	ble.s L12096
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	bra.w L12096
L1211c:
	addq.w #0x1, %a4
	bra.w L12096
L12122:
	lea.l -0x28c(%a6), %a0
	movea.l %a0, %a4
	lea.l -0x294(%a6), %a0
	move.l %a0, -0x10(%a6)
	move.l %a3, -(%a7)
	jsr CSearchResult..Close(%pc)
	movea.l -0x10(%a6), %a0
	move.b 0x3(%a0), %d0
	ext.w %d0
	ext.l %d0
	beq.s L12170
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L121ce
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L12208
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L12220
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L12238
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.w L12250
	bra.w L1228a
L12170:
	moveq #54,%d0
	move.l %d0, -(%a7)
	pea.l -0x58(%a6)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l -0x10(%a6), %a2
	move.w 0x4(%a2), %d1
	moveq #0,%d0
	move.w %d1, %d0
	move.l %d0, -0x22(%a6)
	move.w 0x6(%a2), %d0
	move.w %d0, -0x1c(%a6)
	move.w 0x4(%a2), %d0
	sub.w -0x24(%a6), %d0
	move.w %d0, -0x1a(%a6)
	movea.l G.34c4(%a5), %a2
	lea.l 0x3d2(%a2), %a2
	movea.l (%a2), %a0
	move.l 0x4fa(%a0), %d0
	move.l %d0, -0x18(%a6)
	move.l (%a2), -(%a7)
	pea.l -0x58(%a6)
	moveq #68,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.w L1228a
L121ce:
	moveq #-1,%d0
	move.w %d0, -0x194(%a6)
	clr.w %d0
	move.w %d0, -0x192(%a6)
	moveq #82,%d0
	move.l %d0, -(%a7)
	pea.l -0x190(%a6)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	move.l 0x3f6(%a0), -(%a7)
	pea.l -0x194(%a6)
	moveq #86,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.w L1228a
L12208:
	movea.l G.34c4(%a5), %a0
	move.l 0x402(%a0), -(%a7)
	move.l %a4, -(%a7)
	moveq #56,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.s L1228a
L12220:
	movea.l G.34c4(%a5), %a0
	move.l 0x3fe(%a0), -(%a7)
	move.l %a4, -(%a7)
	moveq #48,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.s L1228a
L12238:
	movea.l G.34c4(%a5), %a0
	move.l 0x3fa(%a0), -(%a7)
	move.l %a4, -(%a7)
	moveq #48,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.s L1228a
L12250:
	moveq #-1,%d0
	move.w %d0, -0x194(%a6)
	clr.w %d0
	move.w %d0, -0x192(%a6)
	move.l #0x82, -(%a7)
	pea.l -0x190(%a6)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	move.l 0x428(%a0), -(%a7)
	pea.l -0x194(%a6)
	move.l #0x86, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
L1228a:
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
L1229e:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CSearchResult..ReadBlock:			| 0x122ac
	link.w %a6, #0xfe3c
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l %d4, %d0
	asl.l #0x2, %d0
	movea.l %a4, %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	move.l %d0, -0x1c4(%a6)
	movea.l %a4, %a0
	move.w 0x18(%a0), %d0
	ext.l %d0
	move.w 0x14(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	moveq #-26,%d1
	add.l %d1, %d0
	move.l %d0, %d7
	move.w 0x24(%a0), %d0
	ext.l %d0
	addq.l #0x2, %d0
	move.l %d0, -0x1a0(%a6)
	movea.l %a0, %a2
	lea.l 0x53e(%a2), %a2
	move.l (%a2), %d0
	move.l %d0, 0x250(%a0)
	tst.l (%a2)
	bne.s L1230a
	jmp L1264a(%pc)
L1230a:
	pea.l G.3ca2(%a5)
	clr.l -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	move.l G.3c7e(%a5), -(%a7)
	move.l G.3c82(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
	move.l G.3c7a(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_col(%a5)
	addq.w #0x8, %a7
	movea.l -0x1c4(%a6), %a2
	move.w %d5, (%a2)
	movea.l %a4, %a3
	lea.l 0x53e(%a3), %a3
	move.l (%a3), %d3
	move.l %d3, %d0
	move.l -0x1a0(%a6), %d1
	jsr JT.LMODT(%a5)
	tst.l %d0
	bne.s L12362
	move.l %d3, %d0
	move.l -0x1a0(%a6), %d1
	jsr JT.LDIVT(%a5)
	bra.s L1236e
L12362:
	move.l %d3, %d0
	move.l -0x1a0(%a6), %d1
	jsr JT.LDIVT(%a5)
	addq.l #0x1, %d0
L1236e:
	move.w %d0, 0x2(%a2)
	move.w 0x2(%a2), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.w (%a2), %d1
	ext.l %d1
	cmp.l %d1, %d0
	bne.s L1239e
	move.l (%a3), %d0
	move.l -0x1a0(%a6), %d1
	jsr JT.LMODT(%a5)
	tst.l %d0
	bne.s L12396
	move.l -0x1a0(%a6), %d1
	bra.s L12398
L12396:
	move.l %d0, %d1
L12398:
	move.w %d1, 0x4(%a2)
	bra.s L123a8
L1239e:
	movea.l -0x1c4(%a6), %a0
	move.w -0x19e(%a6), 0x4(%a0)
L123a8:
	move.l %d5, %d0
	move.l -0x1a0(%a6), %d1
	jsr JT.ULMULT(%a5)
	movea.l -0x1c4(%a6), %a2
	move.l %d0, 0x6(%a2)
	move.b #0x1, 0xb(%a2)
	clr.b 0xa(%a2)
	move.l -0x1a0(%a6), %d0
	lsl.l #0x1, %d0
	add.l %a2, %d0
	movea.l %d0, %a0
	moveq #14,%d0
	adda.l %d0, %a0
	move.l %a0, -0x194(%a6)
	move.l 0x6(%a2), %d0
	asl.l #0x3, %d0
	movea.l %a4, %a0
	add.l 0x52e(%a0), %d0
	move.l %d0, -0x1c0(%a6)
	moveq #0,%d0
	move.l %d0, -0x1ac(%a6)
L123ec:
	movea.l -0x1c4(%a6), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	cmp.l -0x1ac(%a6), %d0
	ble.w L1261a
	movea.l -0x1c0(%a6), %a0
	move.b 0x3(%a0), %d0
	ext.w %d0
	ext.l %d0
	beq.s L1242e
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L12446
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L1245c
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L12474
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L1248c
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.s L124a4
	bra.w L124ba
L1242e:
	move.b #0x7, -0x1bc(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3d2(%a0), %a0
	move.l 0x4fa(%a0), %d0
	move.l %d0, -0x1b0(%a6)
	bra.s L124ba
L12446:
	clr.b -0x1bc(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3f6(%a0), %a0
	move.l 0xc(%a0), %d0
	move.l %d0, -0x1b0(%a6)
	bra.s L124ba
L1245c:
	move.b #0x2, -0x1bc(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x402(%a0), %a0
	move.l 0x14(%a0), %d0
	move.l %d0, -0x1b0(%a6)
	bra.s L124ba
L12474:
	move.b #0x4, -0x1bc(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3fe(%a0), %a0
	move.l 0xc(%a0), %d0
	move.l %d0, -0x1b0(%a6)
	bra.s L124ba
L1248c:
	move.b #0x3, -0x1bc(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3fa(%a0), %a0
	move.l 0xc(%a0), %d0
	move.l %d0, -0x1b0(%a6)
	bra.s L124ba
L124a4:
	move.b #0x1, -0x1bc(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x428(%a0), %a0
	move.l 0xc(%a0), %d0
	move.l %d0, -0x1b0(%a6)
L124ba:
	move.b #0x1, -0x1bb(%a6)
	clr.b -0x1ba(%a6)
	move.b #0xc, -0x1b9(%a6)
	moveq #16,%d0
	move.w %d0, -0x1b6(%a6)
	moveq #2,%d0
	move.w %d0, -0x1b8(%a6)
	clr.w %d0
	move.w %d0, -0x1b4(%a6)
	move.l -0x194(%a6), %d0
	move.l -0x1c4(%a6), %d3
	sub.w %d3, %d0
	move.l -0x1ac(%a6), %d1
	asl.l #0x1, %d1
	movea.l %d3, %a0
	moveq #12,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.w %d0, (%a0)
	clr.l -(%a7)
	move.l -0x1b0(%a6), -(%a7)
	movea.l %a4, %a2
	lea.l 0x4da(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	movea.l -0x1c0(%a6), %a3
	move.w (%a3), %d0
	ext.l %d0
	move.l %d0, -0x10(%a6)
	move.b 0x2(%a3), %d0
	ext.w %d0
	move.w %d0, -0xc(%a6)
	pea.l -0x108(%a6)
	pea.l -0x10(%a6)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	move.l %d0, -0x19c(%a6)
	movea.l -0x194(%a6), %a0
	addq.l #0x1, -0x194(%a6)
	clr.b (%a0)
	movea.l -0x194(%a6), %a0
	addq.l #0x1, -0x194(%a6)
	move.b #0x1, (%a0)
	moveq #10,%d1
	move.l %d1, -(%a7)
	pea.l -0x1bc(%a6)
	move.l #0x88, -(%a7)
	move.l -0x194(%a6), -(%a7)
	jsr JT.StoreCommand(%a5)
	lea.l 0x10(%a7), %a7
	move.l %d0, -0x194(%a6)
	moveq #24,%d1
	move.w %d1, -0x4(%a6)
	moveq #2,%d1
	move.l %d1, -(%a7)
	pea.l -0x4(%a6)
	move.l #0x86, -(%a7)
	move.l %d0, -(%a7)
	jsr JT.StoreCommand(%a5)
	lea.l 0x10(%a7), %a7
	move.l %d0, -0x194(%a6)
	lea.l -0x108(%a6), %a0
	move.l %a0, -0x8(%a6)
	moveq #8,%d1
	move.l %d1, -(%a7)
	pea.l -0x110(%a6)
	move.l %a3, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l -0x8(%a6), %a0
	move.w 0x12(%a0), %d0
	ext.l %d0
	addq.l #0x8, %d0
	move.l %d0, -(%a7)
	pea.l -0x110(%a6)
	move.l #0x89, -(%a7)
	move.l -0x194(%a6), -(%a7)
	jsr JT.StoreCommand(%a5)
	lea.l 0x10(%a7), %a7
	move.l %d0, -0x194(%a6)
	move.l %d7, -(%a7)
	pea.l -0x190(%a6)
	move.l -0x19c(%a6), -(%a7)
	jsr JT.ReduceText(%a5)
	lea.l 0xc(%a7), %a7
	pea.l -0x190(%a6)
	move.l -0x194(%a6), -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	pea.l -0x190(%a6)
	jsr JT.strlen(%a5)
	addq.w #0x4, %a7
	add.l %d0, -0x194(%a6)
	movea.l -0x194(%a6), %a0
	addq.l #0x1, -0x194(%a6)
	clr.b (%a0)
	movea.l -0x194(%a6), %a0
	addq.l #0x1, -0x194(%a6)
	move.b #0x7f, (%a0)
	addq.l #0x1, -0x1ac(%a6)
	addq.l #0x8, -0x1c0(%a6)
	bra.w L123ec
L1261a:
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
L1264a:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CSearchResult..GetIndice:			| 0x12658
	link.w %a6, #0xffc8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	moveq #0,%d0
	move.l %d0, %d4
L12668:
	movea.l %a4, %a0
	movea.l 0x542(%a0), %a0
	move.l 0x6(%a0), %d0
	cmp.l %d4, %d0
	ble.w L127aa
	move.l %d4, %d3
	asl.l #0x2, %d3
	movea.l %a4, %a2
	lea.l 0x522(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	move.l %d0, -0x30(%a6)
	moveq #0,%d0
	move.l %d4, %d1
	asl.l #0x2, %d1
	movea.l %a4, %a0
	lea.l 0x532(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x2e, %d0
	swap %d1
	mulu.w #0x2e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	movea.l 0x542(%a0), %a0
	lea.l 0x9e(%a0), %a0
	add.l %a0, %d0
	move.l %d0, -0x38(%a6)
	movea.l %d0, %a0
	move.b 0x20(%a0), %d1
	ext.w %d1
	ext.l %d1
	move.l %d1, %d7
	andi.l #0xff, %d7
	move.w 0x22(%a0), %d2
	moveq #0,%d1
	move.w %d2, %d1
	move.w 0x24(%a0), %d3
	moveq #0,%d2
	move.w %d3, %d2
	add.l %d2, %d1
	move.w 0x26(%a0), %d3
	moveq #0,%d2
	move.w %d3, %d2
	add.l %d2, %d1
	move.w 0x28(%a0), %d3
	moveq #0,%d2
	move.w %d3, %d2
	add.l %d2, %d1
	move.w 0x2a(%a0), %d3
	moveq #0,%d2
	move.w %d3, %d2
	add.l %d2, %d1
	move.w 0x2c(%a0), %d0
	moveq #0,%d2
	move.w %d0, %d2
	add.l %d2, %d1
	move.l %d1, -0x2c(%a6)
	move.l #0x7d0, %d3
	cmp.l %d3, %d1
	ble.s L12720
	move.l %d3, -0x2c(%a6)
L12720:
	movea.l %a4, %a0
	move.l 0x51e(%a0), %d0
	movea.l -0x38(%a6), %a0
	add.l 0x16(%a0), %d0
	move.l %d0, -0x28(%a6)
	moveq #0,%d0
	move.l %d0, %d5
L12736:
	move.l %d5, %d0
	cmp.l -0x2c(%a6), %d0
	bge.s L127a4
	movea.l %a4, %a2
	move.l 0x4d6(%a2), -(%a7)
	move.l -0x28(%a6), -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x1c(%a6)
	movea.l %d0, %a0
	move.w (%a0), %d1
	ext.l %d1
	move.l %d1, -0x24(%a6)
	move.l %d7, %d2
	lsl.l #0x3, %d2
	addq.w #0x2, %a0
	add.l %a0, %d2
	move.l %d2, -0x34(%a6)
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l -0x30(%a6), -(%a7)
	move.l %d2, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	addq.l #0x8, -0x30(%a6)
	move.l %d4, %d0
	asl.l #0x2, %d0
	lea.l 0x532(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	addq.l #0x1, (%a0)
	addq.l #0x1, %d7
	move.l %d7, %d0
	cmp.l -0x24(%a6), %d0
	blt.s L127a0
	moveq #0,%d0
	move.l %d0, %d7
	addq.l #0x1, -0x28(%a6)
L127a0:
	addq.l #0x1, %d5
	bra.s L12736
L127a4:
	addq.l #0x1, %d4
	bra.w L12668
L127aa:
	movea.l %a4, %a0
	movea.l 0x542(%a0), %a0
	move.l 0x6(%a0), %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L12984
	movea.l %a4, %a2
	move.l 0x522(%a2), %d0
	move.l %d0, -0x18(%a6)
	move.l 0x532(%a2), %d0
	move.l %d0, -0x14(%a6)
	pea.l G.3ca2(%a5)
	clr.l -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	move.l G.3c7e(%a5), -(%a7)
	move.l G.3c82(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
	move.l G.3c7a(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_col(%a5)
	addq.w #0x8, %a7
	moveq #0,%d0
	move.l %d0, 0x53e(%a2)
	moveq #0,%d0
	move.l %d0, %d4
L12808:
	move.l %d4, %d0
	cmp.l -0x14(%a6), %d0
	bge.w L12930
	movea.l %a4, %a2
	move.l 0x536(%a2), %d0
	move.l %d0, -0x10(%a6)
	move.l 0x526(%a2), %d0
	move.l %d0, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, %d5
L12828:
	move.l %d5, %d0
	cmp.l -0x10(%a6), %d0
	bge.w L12926
	movea.l -0x18(%a6), %a2
	move.w (%a2), %d0
	movea.l -0xc(%a6), %a3
	move.w (%a3), %d1
	cmp.w %d1, %d0
	bne.w L1291c
	move.b 0x2(%a2), %d0
	move.b 0x2(%a3), %d1
	cmp.b %d1, %d0
	bne.w L1291c
	move.b 0x3(%a2), %d0
	move.b 0x3(%a3), %d1
	cmp.b %d1, %d0
	bne.w L1291c
	movea.l %a4, %a0
	movea.l 0x542(%a0), %a0
	move.l 0x6(%a0), %d0
	moveq #2,%d1
	cmp.l %d1, %d0
	bne.s L128a0
	moveq #8,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a2
	lea.l 0x53e(%a2), %a2
	move.l (%a2), %d0
	asl.l #0x3, %d0
	movea.l %a4, %a0
	add.l 0x52e(%a0), %d0
	move.l %d0, -(%a7)
	move.l -0x18(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	addq.l #0x1, (%a2)
	move.l (%a2), %d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr CSearchResult..DisplayResult(%pc)
	bra.s L1291c
L128a0:
	movea.l %a4, %a2
	move.l 0x53a(%a2), %d0
	move.l %d0, -0x8(%a6)
	move.l 0x52a(%a2), %d0
	move.l %d0, -0x4(%a6)
	moveq #0,%d0
	move.l %d0, %d6
L128b6:
	move.l %d6, %d0
	cmp.l -0x8(%a6), %d0
	bge.s L1291c
	movea.l -0x18(%a6), %a2
	move.w (%a2), %d0
	movea.l -0x4(%a6), %a3
	move.w (%a3), %d1
	cmp.w %d1, %d0
	bne.s L12914
	move.b 0x2(%a2), %d0
	move.b 0x2(%a3), %d1
	cmp.b %d1, %d0
	bne.s L12914
	move.b 0x3(%a2), %d0
	move.b 0x3(%a3), %d1
	cmp.b %d1, %d0
	bne.s L12914
	moveq #8,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a2
	lea.l 0x53e(%a2), %a2
	move.l (%a2), %d0
	asl.l #0x3, %d0
	movea.l %a4, %a0
	add.l 0x52e(%a0), %d0
	move.l %d0, -(%a7)
	move.l -0x18(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	addq.l #0x1, (%a2)
	move.l (%a2), %d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr CSearchResult..DisplayResult(%pc)
L12914:
	addq.l #0x1, %d6
	addq.l #0x8, -0x4(%a6)
	bra.s L128b6
L1291c:
	addq.l #0x1, %d5
	addq.l #0x8, -0xc(%a6)
	bra.w L12828
L12926:
	addq.l #0x1, %d4
	addq.l #0x8, -0x18(%a6)
	bra.w L12808
L12930:
	movea.l %a4, %a2
	lea.l 0x53e(%a2), %a2
	move.l (%a2), %d0
	movea.l %a4, %a0
	move.l %d0, 0x532(%a0)
	move.l (%a2), %d0
	lsl.l #0x3, %d0
	move.l %d0, -(%a7)
	move.l 0x522(%a0), -(%a7)
	move.l 0x52e(%a0), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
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
L12984:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSearchResult..DisplayMatching:			| 0x12990
	link.w %a6, #0xfffc
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.l 0x532(%a2), %d0
	move.l %d0, %d3
	move.l 0x522(%a2), %d0
	movea.l %d0, %a4
	move.l 0x52e(%a2), %d0
	move.l %d0, -0x4(%a6)
	tst.l 0x506(%a2)
	beq.s L129fe
	tst.l 0x50a(%a2)
	beq.s L129fe
	tst.l 0x50e(%a2)
	beq.s L129fe
	tst.l 0x512(%a2)
	beq.s L129fe
	tst.l 0x516(%a2)
	beq.s L129fe
	tst.l 0x51a(%a2)
	beq.s L129fe
	movea.l %a3, %a2
	move.l 0x532(%a2), %d0
	lea.l 0x53e(%a2), %a2
	move.l %d0, (%a2)
	move.l (%a2), %d0
	lsl.l #0x3, %d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.l 0x52e(%a0), -(%a7)
	move.l 0x522(%a0), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	bra.w L12b30
L129fe:
	moveq #0,%d0
	move.l %d0, %d4
L12a02:
	move.l %d4, %d0
	cmp.l %d3, %d0
	bge.w L12b1a
	movea.l %a4, %a0
	move.b 0x3(%a0), %d0
	ext.w %d0
	ext.l %d0
	beq.s L12a3e
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L12a64
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L12a8a
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L12aae
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L12ad0
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.w L12af2
	bra.w L12b12
L12a3e:
	movea.l %a3, %a0
	tst.l 0x506(%a0)
	beq.w L12b12
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), %d0
	addq.l #0x8, -0x4(%a6)
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	bra.w L12b12
L12a64:
	movea.l %a3, %a0
	tst.l 0x516(%a0)
	beq.w L12b12
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), %d0
	addq.l #0x8, -0x4(%a6)
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	bra.w L12b12
L12a8a:
	movea.l %a3, %a0
	tst.l 0x51a(%a0)
	beq.w L12b12
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), %d0
	addq.l #0x8, -0x4(%a6)
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L12b12
L12aae:
	movea.l %a3, %a0
	tst.l 0x50a(%a0)
	beq.s L12b12
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), %d0
	addq.l #0x8, -0x4(%a6)
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L12b12
L12ad0:
	movea.l %a3, %a0
	tst.l 0x512(%a0)
	beq.s L12b12
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), %d0
	addq.l #0x8, -0x4(%a6)
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L12b12
L12af2:
	movea.l %a3, %a0
	tst.l 0x50e(%a0)
	beq.s L12b12
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), %d0
	addq.l #0x8, -0x4(%a6)
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
L12b12:
	addq.l #0x1, %d4
	addq.w #0x8, %a4
	bra.w L12a02
L12b1a:
	movea.l -0x4(%a6), %a0
	movea.l %a3, %a2
	suba.l 0x52e(%a2), %a0
	move.l %a0, %d0
	bpl.s L12b2a
	addq.l #0x7, %d0
L12b2a:
	asr.l #0x3, %d0
	move.l %d0, 0x53e(%a2)
L12b30:
	movea.l %a3, %a2
	move.l 0x53e(%a2), -(%a7)
	move.l %a2, -(%a7)
	jsr CSearchResult..DisplayResult(%pc)
	moveq #0,%d0
	move.l %d0, 0x24c(%a2)
	move.l %a2, -(%a7)
	jsr JT.CScrollList..StartList(%a5)
	move.l %a2, -(%a7)
	jsr JT.CText..StartText(%a5)
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSearchResult..DisplayResult:			| 0x12b5a
	link.w %a6, #0xffc0
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	moveq #0,%d0
	move.l %d0, %d4
L12b66:
	move.b 0xf(%a6), %d0
	movea.l %d0, %a2
	move.l 0xc(%a6), %d0
	moveq #10,%d1
	jsr JT.LDIVT(%a5)
	move.b %d0, %d1
	ext.w %d1
	muls.w #0xa, %d1
	move.l %a2, %d0
	sub.b %d1, %d0
	moveq #48,%d1
	add.b %d1, %d0
	move.l %d4, %d1
	lea.l -0x20(%a6), %a0
	move.b %d0, (%a0, %d1.w)
	move.l 0xc(%a6), %d0
	moveq #10,%d1
	jsr JT.LDIVT(%a5)
	move.l %d0, 0xc(%a6)
	addq.l #0x1, %d4
	cmpi.l #0x0, 0xc(%a6)
	ble.s L12bac
	bra.s L12b66
L12bac:
	moveq #0,%d0
	move.l %d0, %d5
	subq.l #0x1, %d4
L12bb2:
	move.l %d4, %d3
	bmi.s L12bce
	lea.l -0x20(%a6), %a0
	move.b (%a0, %d3.w), %d0
	move.l %d5, %d1
	lea.l -0x40(%a6), %a0
	move.b %d0, (%a0, %d1.w)
	subq.l #0x1, %d4
	addq.l #0x1, %d5
	bra.s L12bb2
L12bce:
	move.l %d5, %d0
	lea.l -0x40(%a6), %a2
	clr.b (%a2, %d0.w)
	clr.l -(%a7)
	pea.l G.39a4(%a5)
	movea.l 0x8(%a6), %a3
	move.l 0x10(%a3), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.w G.39a0(%a5), %d0
	ext.l %d0
	move.w G.39a4(%a5), %d1
	ext.l %d1
	sub.l %d1, %d0
	movea.l %d0, %a4
	move.l G.3af8(%a5), -(%a7)
	pea.l -0x40(%a6)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	move.l %d0, %d1
	move.l %a4, %d0
	sub.l %d1, %d0
	asr.l #0x1, %d0
	move.l %d0, %d6
	moveq #32,%d1
	move.l %d1, -(%a7)
	move.w G.39a2(%a5), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.w G.39a4(%a5), %d1
	ext.l %d1
	add.l %d0, %d1
	move.l %d1, -(%a7)
	pea.l -0x40(%a6)
	move.l G.3af8(%a5), -(%a7)
	move.l 0x10(%a3), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
