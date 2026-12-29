CSlideShow..Initialize:			| 0x12c4c
	link.w %a6, #0xfff4
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a2
	move.l 0x14(%a6), 0xc(%a2)
	move.l 0xc(%a6), 0x10(%a2)
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.s L12c8c
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a3
	movea.l %d0, %a0
	move.l %a3, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a3, (%a0)
L12c8c:
	move.l -0xc(%a6), %d0
	move.l %d0, 0x1c(%a2)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), %d0
	move.l %d0, 0x24(%a2)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), %d0
	move.l %d0, 0x28(%a2)
	pea.l G.392e(%a5)	| "SLIDESHOWS"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	move.l %d0, 0x62(%a2)
	moveq #-1,%d1
	cmp.l %d1, %d0
	pea.l G.3922(%a5)	| "CREDITS"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %a4, %a0
	move.l %d0, 0x66(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	movea.l %a4, %a2
	move.l 0x62(%a2), %d0
	move.l %d0, 0x14(%a2)
	clr.l -(%a7)
	move.l 0x62(%a2), -(%a7)
	move.l 0x1c(%a2), -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CSlideShow..Start:			| 0x12d04
	link.w %a6, #0xffb4
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..HideContext(%a5)
	move.l %a3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x30(%a0), %a0
	jsr (%a0)
	moveq #18,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #19,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	move.l #0x11058, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x54(%a0)
	tst.l %d0
	bne.s L12d7e
	pea.l G.391a(%a5)	| "CSlideShow: can't allocate loadBuffer"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L12d7e:
	move.l #0x16b20, -(%a7)
	clr.l -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x58(%a0)
	tst.l %d0
	bne.s L12da2
	pea.l G.38f4(%a5)	| "CSlideshow: can't allocate audio buffer"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L12da2:
	move.l #0x914, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x6a(%a0)
	tst.l %d0
	bne.s L12dc8
	pea.l G.38cc(%a5)	| "CSlideshow: no mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L12dc8:
	move.l #0x914, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x5c(%a0)
	tst.l %d0
	bne.s L12dee
	pea.l G.38cc(%a5)	| "CSlideshow: no mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L12dee:
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x4c(%a6)
	move.b #0xff, %d3
	movea.l %d0, %a0
	move.b %d3, 0x4(%a0)
	move.b %d3, 0x5(%a0)
	move.b %d3, 0x6(%a0)
	movea.l G.34c4(%a5), %a1
	movea.l 0x3b2(%a1), %a1
	movea.l 0xc(%a1), %a1
	move.b 0x1b(%a1), %d1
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
	move.l -0x4c(%a6), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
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
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l %d0, 0x4c(%a0)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l %d0, 0x4c(%a0)
	move.l %a3, %d3
	movea.l %d3, %a0
	movea.l 0x10(%a0), %a1
	move.l %d3, 0xc(%a1)
	clr.w %d0
	move.w %d0, 0x4e(%a0)
	move.l %a4, %d0
	move.l %d0, -0x48(%a6)
	moveq #0,%d1
	move.l %d1, 0x3e(%a0)
	moveq #0,%d1
	move.l %d1, 0x42(%a0)
	movea.l %d0, %a0
	move.l 0x20(%a0), %d0
	bmi.w L130e2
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
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x105, -(%a7)
	move.l #0x101, -(%a7)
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
	move.l #0x106, -(%a7)
	move.l #0x104, -(%a7)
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
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x12e, -(%a7)
	move.l #0x118, -(%a7)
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
	move.l #0x12c, -(%a7)
	move.l #0x116, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..HideControls(%a5)
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x60(%a2)
	move.l 0x62(%a2), %d0
	move.l %d0, 0x14(%a2)
	move.l 0x14(%a2), %d0
	movea.l 0x1c(%a2), %a0
	move.l %d0, 0x4(%a0)
	clr.l -(%a7)
	move.l 0x1c(%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	movea.l 0x1c(%a2), %a0
	movea.l 0x8(%a0), %a0
	move.l 0x3e(%a0), %d0
	move.l %d0, 0x18(%a2)
	bra.w L1318c
L130e2:
	moveq #1,%d0
	movea.l %a3, %a2
	move.w %d0, 0x60(%a2)
	move.l 0x66(%a2), %d0
	move.l %d0, 0x14(%a2)
	move.l 0x14(%a2), %d0
	movea.l 0x1c(%a2), %a0
	move.l %d0, 0x4(%a0)
	clr.l -(%a7)
	move.l 0x1c(%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	movea.l 0x1c(%a2), %a0
	movea.l 0x8(%a0), %a0
	move.l 0x3e(%a0), %d0
	move.l %d0, 0x18(%a2)
	movea.l -0x48(%a6), %a0
	move.l 0x20(%a0), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L13140
	movea.l %a3, %a0
	movea.l 0x1c(%a0), %a0
	movea.l 0x8(%a0), %a0
	move.l 0x26(%a0), %d0
	move.l %d0, -0xc(%a6)
	clr.w %d0
	move.w %d0, -0x8(%a6)
	bra.s L13158
L13140:
	movea.l %a3, %a0
	movea.l 0x1c(%a0), %a0
	movea.l 0x8(%a0), %a0
	move.l 0x26(%a0), %d0
	move.l %d0, -0xc(%a6)
	moveq #1,%d0
	move.w %d0, -0x8(%a6)
L13158:
	pea.l -0x44(%a6)
	pea.l -0xc(%a6)
	movea.l %a3, %a0
	move.l 0x1c(%a0), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	move.l %d0, -0x4(%a6)
	movea.l -0x48(%a6), %a2
	move.l 0x20(%a2), %d0
	move.l %d0, -0x24(%a6)
	moveq #56,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	pea.l -0x44(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
L1318c:
	move.l -0x48(%a6), -(%a7)
	move.l %a3, -(%a7)
	jsr CSlideShow..GotoSlideShow(%pc)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CSlideShow..GotoSlideShow:			| 0x131a2
	link.w %a6, #0xfffc
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l %a4, %d3
	movea.l %a3, %a2
	move.l %d3, 0x72(%a2)
	move.l 0x14(%a2), -(%a7)
	move.l 0x18(%a2), -(%a7)
	movea.l %d3, %a0
	move.l 0x30(%a0), -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l 0x14(%a2), -(%a7)
	move.l 0x6a(%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	move.l 0x14(%a2), -(%a7)
	move.l 0x18(%a2), -(%a7)
	movea.l %d3, %a0
	move.l 0x16(%a0), %d0
	move.w 0x26(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l 0x14(%a2), -(%a7)
	move.l 0x5c(%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	clr.b 0x2c(%a2)
	clr.l -(%a7)
	pea.l -0x4(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	moveq #56,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	move.l %d3, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	tst.w 0x60(%a2)
	beq.s L13260
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CSlideShow..DoSlideShow(%pc)
	bra.s L13268
L13260:
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr CSlideShow..DoSlideShow(%pc)
L13268:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CSlideShow..DoCommand:			| 0x13274
	link.w %a6, #0xfe3c
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	cmpi.l #0x146, %d0
	beq.s L13300
	cmpi.l #0x11b, %d0
	beq.s L1330a
	cmpi.l #0x11c, %d0
	beq.w L13346
	cmpi.l #0x116, %d0
	beq.w L1336c
	cmpi.l #0x103, %d0
	beq.w L1338a
	cmpi.l #0x118, %d0
	beq.w L133ba
	cmpi.l #0x101, %d0
	beq.w L133de
	cmpi.l #0x102, %d0
	beq.w L13514
	cmpi.l #0x104, %d0
	beq.w L1367e
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L13762
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L13794
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L13870
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L138ca
	bra.w L138dc
L13300:
	move.l %a3, -(%a7)
	jsr CSlideShow..Pause(%pc)
	bra.w L138dc
L1330a:
	move.l %a3, -(%a7)
	jsr CSlideShow..Pause(%pc)
	movea.l %a3, %a0
	move.w 0x32(%a0), %d0
	ext.l %d0
	addq.l #0x1, %d0
	move.l %d0, %d6
	movea.l 0x6a(%a0), %a1
	move.w 0x8(%a1), %d1
	ext.l %d1
	subq.l #0x1, %d1
	cmp.l %d0, %d1
	bgt.s L1333a
	movea.l 0x6a(%a0), %a0
	move.w 0x8(%a0), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, %d6
L1333a:
	move.l %d6, -(%a7)
	move.l %a3, -(%a7)
	jsr CSlideShow..SetStartSlide(%pc)
	bra.w L138dc
L13346:
	move.l %a3, -(%a7)
	jsr CSlideShow..Pause(%pc)
	movea.l %a3, %a0
	move.w 0x32(%a0), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, %d6
	tst.l %d0
	bpl.s L13360
	moveq #0,%d0
	move.l %d0, %d6
L13360:
	move.l %d6, -(%a7)
	move.l %a3, -(%a7)
	jsr CSlideShow..SetStartSlide(%pc)
	bra.w L138dc
L1336c:
	movea.l %a3, %a2
	tst.l 0x3e(%a2)
	bne.s L13380
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr CSlideShow..DoSlideShow(%pc)
	bra.w L138dc
L13380:
	move.l %a3, -(%a7)
	jsr CSlideShow..Resume(%pc)
	bra.w L138dc
L1338a:
	move.l #0x102, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a1
	movea.l 0x1c(%a1), %a1
	jsr (%a1)
	move.l %a3, -(%a7)
	jsr CSlideShow..Close(%pc)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L138dc
L133ba:
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..HideContext(%a5)
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x3e(%a2)
	moveq #0,%d0
	move.l %d0, 0x42(%a2)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CSlideShow..DoSlideShow(%pc)
	bra.w L138dc
L133de:
	move.l %a3, -(%a7)
	jsr CSlideShow..Pause(%pc)
	movea.l %a3, %a0
	move.l 0x5c(%a0), %d0
	move.l %d0, -0x1c0(%a6)
	pea.l -0x1bc(%a6)
	move.l 0x10(%a0), -(%a7)
	jsr JT.CCaption..GetCaptionRect(%a5)
	lea.l -0x1bc(%a6), %a0
	lea.l -0x1b4(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	subq.w #0x3, -0x1ba(%a6)
	clr.w %d0
	move.w %d0, -0x1bc(%a6)
	movea.l G.022a(%a5), %a0
	move.w 0x5a(%a0), %d0
	move.w %d0, -0x1b8(%a6)
	clr.l -(%a7)
	pea.l -0x1bc(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	subq.w #0x4, -0x1b4(%a6)
	addq.w #0x4, -0x1b0(%a6)
	move.w -0x1bc(%a6), -0x1b4(%a6)
	move.w -0x1b8(%a6), -0x1b0(%a6)
	moveq #100,%d0
	move.l %d0, -(%a7)
	pea.l -0x1b4(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a2
	movea.l 0x3b2(%a2), %a0
	move.l 0xc(%a0), -(%a7)
	pea.l -0x1b4(%a6)
	moveq #3,%d0
	move.l %d0, -(%a7)
	moveq #57,%d0
	move.l %d0, -(%a7)
	moveq #37,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CME..DrawFrame(%a5)
	move.l #0x102, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x106, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	move.l #0x12e, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	move.l -0x1c0(%a6), -(%a7)
	movea.l G.34c4(%a5), %a2
	move.l 0x3b2(%a2), -(%a7)
	movea.l 0x3ae(%a2), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	jsr JT.CCaption..StartCaption(%a5)
	moveq #1,%d0
	movea.l %a3, %a0
	move.w %d0, 0x4e(%a0)
	bra.w L138dc
L13514:
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	pea.l -0x1bc(%a6)
	movea.l %a3, %a2
	move.l 0x10(%a2), -(%a7)
	jsr JT.CCaption..CloseCaption(%a5)
	lea.l -0x1bc(%a6), %a0
	lea.l -0x1b4(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	subq.w #0x4, -0x1b2(%a6)
	addq.w #0x4, -0x1ae(%a6)
	clr.w %d0
	move.w %d0, -0x1b4(%a6)
	move.w #0x180, -0x1b0(%a6)
	clr.l -(%a7)
	pea.l -0x1b4(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.l #0x102, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x105, -(%a7)
	move.l #0x101, -(%a7)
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
	move.l #0x106, -(%a7)
	move.l #0x104, -(%a7)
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
	move.l #0x12c, -(%a7)
	move.l #0x116, -(%a7)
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
	move.l #0x12e, -(%a7)
	move.l #0x118, -(%a7)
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
	move.l %a2, -(%a7)
	jsr CSlideShow..UpdateButtons(%pc)
	clr.w %d0
	move.w %d0, 0x4e(%a2)
	bra.w L138dc
L1367e:
	movea.l %a3, %a0
	move.l 0x5c(%a0), %d0
	move.l %d0, -0x1c0(%a6)
	movea.l %d0, %a0
	move.w 0xc(%a0), %d1
	ext.l %d1
	add.l %d0, %d1
	move.l %d1, -0xa0(%a6)
	moveq #0,%d0
	move.l %d0, %d7
L1369a:
	movea.l -0xa0(%a6), %a0
	tst.b (%a0)
	bne.s L1370a
	addq.l #0x1, -0xa0(%a6)
	movea.l -0xa0(%a6), %a0
	addq.l #0x1, -0xa0(%a6)
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, -0x4c(%a6)
	moveq #127,%d1
	cmp.l %d1, %d0
	bne.s L136c6
	bra.s L13710
L136c6:
	cmpi.l #0x83, -0x4c(%a6)
	bne.s L136ee
	moveq #1,%d0
	move.l %d0, %d7
	moveq #60,%d0
	move.l %d0, -(%a7)
	pea.l -0x88(%a6)
	movea.l -0xa0(%a6), %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L13710
L136ee:
	cmpi.l #0x7f, -0x4c(%a6)
	bge.s L136fa
	bra.s L1369a
L136fa:
	move.l -0xa0(%a6), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	add.l %d0, -0xa0(%a6)
	bra.s L1369a
L1370a:
	addq.l #0x1, -0xa0(%a6)
	bra.s L1369a
L13710:
	move.l %d7, %d0
	beq.w L138dc
	moveq #60,%d0
	move.l %d0, -(%a7)
	pea.l -0x48(%a6)
	pea.l -0x88(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #-1,%d0
	move.w %d0, -0xc(%a6)
	movea.l G.34c4(%a5), %a2
	lea.l 0x3d2(%a2), %a2
	movea.l (%a2), %a0
	move.l 0x4fa(%a0), %d0
	move.l %d0, -0x8(%a6)
	moveq #-1,%d0
	move.w %d0, -0xa(%a6)
	move.l (%a2), -(%a7)
	pea.l -0x48(%a6)
	moveq #68,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	moveq #-1,%d0
	move.l %d0, %d3
	bra.w L13870
L13762:
	movea.l %a3, %a2
	move.l 0x14(%a2), %d0
	move.l %d0, -0x98(%a6)
	movea.l 0x72(%a2), %a0
	lea.l -0x94(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.w (%a0), (%a1)
	movea.l G.34c4(%a5), %a0
	move.l 0x3c6(%a0), -(%a7)
	pea.l -0x98(%a6)
	moveq #16,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	moveq #-1,%d0
	move.l %d0, %d3
L13794:
	movea.l %a3, %a2
	tst.w 0x60(%a2)
	beq.w L13870
	movea.l 0x72(%a2), %a0
	move.l 0x20(%a0), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.w L13870
	movea.l %a3, %a2
	movea.l 0x6a(%a2), %a0
	move.w 0x8(%a0), %d0
	ext.l %d0
	subq.l #0x2, %d0
	move.w 0x32(%a2), %d1
	ext.l %d1
	cmp.l %d1, %d0
	ble.w L1384c
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x42(%a2)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_off(%a5)
	addq.w #0x4, %a7
	movea.l 0x6a(%a2), %a0
	move.w 0x8(%a0), %d0
	ext.l %d0
	subq.l #0x2, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CSlideShow..SetStartSlide(%pc)
	jsr JT.GetTicks(%a5)
	addi.l #0x12c, %d0
	move.l %d0, -0x4(%a6)
L137fc:
	jsr JT.GetTicks(%a5)
	cmp.l -0x4(%a6), %d0
	bcc.s L13812
	moveq #1,%d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	bra.s L137fc
L13812:
	movea.l %a3, %a2
	movea.l 0x6a(%a2), %a0
	move.w 0x8(%a0), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CSlideShow..SetStartSlide(%pc)
	jsr JT.GetTicks(%a5)
	addi.l #0x12c, %d0
	move.l %d0, -0x4(%a6)
L13836:
	jsr JT.GetTicks(%a5)
	cmp.l -0x4(%a6), %d0
	bcc.s L1385c
	moveq #1,%d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	bra.s L13836
L1384c:
	movea.l %a3, %a0
	move.l 0x3e(%a0), %d0
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L1385c
	jmp L138dc(%pc)
L1385c:
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_off(%a5)
	addq.w #0x4, %a7
	clr.l -(%a7)
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
	bra.s L138dc
L13870:
	movea.l %a3, %a0
	tst.w 0x4e(%a0)
	beq.s L138c4
	pea.l -0x1bc(%a6)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	jsr JT.CCaption..CloseCaption(%a5)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a2
	movea.l 0xc(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
L138c4:
	move.l %a3, -(%a7)
	jsr CSlideShow..Close(%pc)
L138ca:
	move.l %d3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
L138dc:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CSlideShow..Close:			| 0x138e8
	link.w %a6, #0xfcec
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #2,%d0
	move.w %d0, -0x302(%a6)
	clr.w %d0
	move.w %d0, -0x304(%a6)
	move.b #0xff, %d3
	move.b %d3, -0x300(%a6)
	move.b %d3, -0x2ff(%a6)
	move.b %d3, -0x2fe(%a6)
	clr.b -0x2fd(%a6)
	clr.b -0x2fc(%a6)
	clr.b -0x2fb(%a6)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_off(%a5)
	addq.w #0x4, %a7
	jsr JT.GetTicks(%a5)
	moveq #21,%d1
	add.l %d1, %d0
	move.l %d0, %d4
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..HideContext(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b #0x4, 0x1c(%a0)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b #0x4, 0x1c(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a2
	movea.l 0xc(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
L1397e:
	jsr JT.GetTicks(%a5)
	cmp.l %d4, %d0
	bcc.s L13992
	moveq #2,%d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	bra.s L1397e
L13992:
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a2
	movea.l 0xc(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisposeControls(%a5)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..ShowCursor(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	clr.l -(%a7)
	pea.l -0x304(%a6)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l -0x304(%a6)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..ShowContext(%a5)
	move.l %a3, -(%a7)
	jsr JT.CBureaucrat..FreeResource(%a5)
	movea.l %a3, %a0
	move.l 0x1c(%a0), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSlideShow..DoClick:			| 0x13a46
	link.w %a6, #0xfff8
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x10(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L13a68
	jmp L13b1a(%pc)
L13a68:
	movea.l %a3, %a0
	tst.w 0x60(%a0)
	beq.s L13a84
	moveq #3,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	jmp L13b1a(%pc)
L13a84:
	movea.l %a3, %a2
	tst.l 0x3e(%a2)
	beq.s L13a92
	tst.l 0x42(%a2)
	beq.s L13afe
L13a92:
	movea.l %a3, %a0
	tst.l 0x46(%a0)
	beq.s L13ae6
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x46(%a0)
	clr.w %d0
	move.w %d0, -0x8(%a6)
	move.w #0xbe, -0x6(%a6)
	movea.l G.022a(%a5), %a2
	move.w 0x5a(%a2), %d0
	move.w %d0, -0x4(%a6)
	move.w 0x5c(%a2), %d0
	move.w %d0, -0x2(%a6)
	clr.l -(%a7)
	pea.l -0x8(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..HideControls(%a5)
	bra.s L13afc
L13ae6:
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x46(%a2)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..ShowControls(%a5)
	move.l %a2, -(%a7)
	jsr CSlideShow..UpdateButtons(%pc)
L13afc:
	bra.s L13b1a
L13afe:
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_off(%a5)
	addq.w #0x4, %a7
	move.l #0x146, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
L13b1a:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CSlideShow..DoIdle:			| 0x13b28
	link.w %a6, #0xffe0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a2
	tst.l 0x3e(%a2)
	beq.s L13b42
	tst.l 0x42(%a2)
	beq.s L13b46
L13b42:
	jmp L14060(%pc)
L13b46:
	jsr JT.GetTicks(%a5)
	movea.l G.3018(%a5), %a0
	move.l %d0, 0xc(%a0)
	movea.l %a4, %a2
	move.l 0x3e(%a2), %d0
	moveq #3,%d1
	cmp.l %d1, %d0
	bne.s L13b88
	jsr JT.GetTicks(%a5)
	move.l 0x3a(%a2), %d1
	cmp.l %d1, %d0
	bcs.s L13b88
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_off(%a5)
	addq.w #0x4, %a7
	moveq #3,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	movea.l %a4, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	jmp L14060(%pc)
L13b88:
	movea.l %a4, %a2
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x18, %d0
	swap %d1
	mulu.w #0x18, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0x6a(%a2), %a0
	moveq #12,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	move.l %d0, -0x20(%a6)
	tst.l 0x4a(%a2)
	beq.w L13ccc
	move.w 0x30(%a2), %d0
	movea.l 0x6a(%a2), %a0
	move.w 0x8(%a0), %d1
	cmp.w %d1, %d0
	bge.w L13ccc
	movea.l -0x20(%a6), %a0
	move.w 0xc(%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	beq.w L13cc0
	movea.l %a4, %a2
	move.l 0x14(%a2), -(%a7)
	move.l 0x18(%a2), -(%a7)
	movea.l 0x72(%a2), %a0
	move.l 0x16(%a0), %d0
	movea.l -0x20(%a6), %a3
	move.w 0xc(%a3), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	movea.l 0x6a(%a2), %a0
	tst.w 0xa(%a0)
	beq.s L13c2e
	move.l 0x14(%a2), -(%a7)
	move.l 0x54(%a2), -(%a7)
	move.w 0xe(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	bra.s L13c6c
L13c2e:
	movea.l %a4, %a2
	move.l 0x14(%a2), -(%a7)
	move.b 0x2c(%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #36,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x4(%a0), -(%a7)
	movea.l -0x20(%a6), %a0
	move.w 0xe(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
L13c6c:
	movea.l %a4, %a2
	movea.l 0x6a(%a2), %a0
	tst.w 0xa(%a0)
	beq.s L13cc0
	movea.l -0x20(%a6), %a3
	move.w 0x4(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.b 0x2c(%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #36,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x4(%a0), -(%a7)
	move.w 0x6(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x4(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	move.l 0x54(%a0), -(%a7)
	jsr JT.DeCompressDyuv(%a5)
	lea.l 0x18(%a7), %a7
L13cc0:
	movea.l %a4, %a2
	addq.w #0x1, 0x30(%a2)
	moveq #0,%d0
	move.l %d0, 0x4a(%a2)
L13ccc:
	movea.l %a4, %a2
	tst.l 0x4a(%a2)
	bne.w L13db2
	jsr JT.GetTicks(%a5)
	move.l 0x3a(%a2), %d1
	cmp.l %d1, %d0
	bcs.w L13db2
	move.w 0x32(%a2), %d0
	movea.l 0x6a(%a2), %a0
	move.w 0x8(%a0), %d1
	cmp.w %d1, %d0
	bge.w L13db2
	movea.l %a4, %a2
	move.b 0x2c(%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	move.b %d0, 0x2c(%a2)
	addq.w #0x1, 0x32(%a2)
	clr.w %d0
	move.w %d0, 0x2e(%a2)
	move.w 0x2e(%a2), %d0
	ext.l %d0
	beq.s L13d22
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L13d38
	bra.s L13d44
L13d22:
	movea.l %a4, %a0
	move.b 0x2c(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	bra.s L13d44
L13d38:
	moveq #-3,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..Dissolve(%a5)
L13d44:
	movea.l %a4, %a2
	move.w 0x30(%a2), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, %d1
	mulu.w #0x18, %d0
	swap %d1
	mulu.w #0x18, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0x6a(%a2), %a0
	moveq #12,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	move.l %d0, 0x6e(%a2)
	moveq #1,%d0
	move.l %d0, 0x4a(%a2)
	move.w 0x32(%a2), %d0
	ext.l %d0
	addq.l #0x1, %d0
	move.l %d0, %d1
	mulu.w #0x18, %d0
	swap %d1
	mulu.w #0x18, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0x6a(%a2), %a0
	moveq #12,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x14(%a0), %d0
	add.l 0x36(%a2), %d0
	move.l %d0, 0x3a(%a2)
	movea.l -0x20(%a6), %a0
	move.w 0x10(%a0), %d0
	move.w %d0, 0x2e(%a2)
L13db2:
	movea.l %a4, %a2
	tst.l 0x7e(%a2)
	bne.w L13eb8
	movea.l 0x76(%a2), %a0
	move.l 0x12(%a0), %d0
	move.l 0x8a(%a2), %d1
	cmp.l %d1, %d0
	blt.w L13eb8
	movea.l %a4, %a0
	move.l 0x7a(%a0), %d0
	moveq #20,%d1
	cmp.l %d1, %d0
	blt.s L13dea
	moveq #20,%d0
	move.l %d0, %d5
	movea.l %a4, %a0
	subi.l #0x14, 0x7a(%a0)
	bra.s L13df8
L13dea:
	movea.l %a4, %a2
	move.l 0x7a(%a2), %d0
	move.l %d0, %d5
	moveq #0,%d0
	move.l %d0, 0x7a(%a2)
L13df8:
	movea.l %a4, %a2
	move.l 0x14(%a2), -(%a7)
	move.l 0x18(%a2), -(%a7)
	move.l 0x82(%a2), %d0
	move.l %d0, %d1
	mulu.w #0x14, %d0
	swap %d1
	mulu.w #0x14, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0x72(%a2), %a0
	move.l 0x16(%a0), %d1
	movea.l 0x6a(%a2), %a0
	add.l 0x4(%a0), %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l 0x14(%a2), -(%a7)
	move.l 0x86(%a2), -(%a7)
	move.l %d5, -(%a7)
	move.l #0x900, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	cmpi.l #0x14, %d5
	bge.s L13ea8
	move.l %d5, %d3
	move.l %d3, %d0
	mulu.w #0x900, %d3
	swap %d0
	mulu.w #0x900, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	add.l 0x86(%a2), %d3
	move.l %d3, -0x1c(%a6)
	move.l -0x1c(%a6), 0x8e(%a2)
	moveq #20,%d0
	sub.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x900, %d0
	swap %d1
	mulu.w #0x900, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	asr.l #0x2, %d0
	move.l %d0, %d6
L13e94:
	subq.l #0x1, %d6
	move.l %d6, %d0
	bmi.s L13ea8
	moveq #0,%d0
	movea.l -0x1c(%a6), %a0
	addq.l #0x4, -0x1c(%a6)
	move.l %d0, (%a0)
	bra.s L13e94
L13ea8:
	moveq #1,%d0
	movea.l %a4, %a2
	move.l %d0, 0x7e(%a2)
	addq.l #0x1, 0x82(%a2)
	bra.w L13fbe
L13eb8:
	movea.l %a4, %a2
	move.l 0x7e(%a2), %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.w L13fbe
	movea.l 0x76(%a2), %a0
	move.l 0x12(%a0), %d0
	move.l 0x8a(%a2), %d1
	cmp.l %d1, %d0
	bge.w L13fbe
	movea.l %a4, %a0
	move.l 0x7a(%a0), %d0
	moveq #20,%d1
	cmp.l %d1, %d0
	blt.s L13ef4
	moveq #20,%d0
	move.l %d0, %d5
	movea.l %a4, %a0
	subi.l #0x14, 0x7a(%a0)
	bra.s L13f02
L13ef4:
	movea.l %a4, %a2
	move.l 0x7a(%a2), %d0
	move.l %d0, %d5
	moveq #0,%d0
	move.l %d0, 0x7a(%a2)
L13f02:
	movea.l %a4, %a2
	move.l 0x14(%a2), -(%a7)
	move.l 0x18(%a2), -(%a7)
	move.l 0x82(%a2), %d0
	move.l %d0, %d1
	mulu.w #0x14, %d0
	swap %d1
	mulu.w #0x14, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0x72(%a2), %a0
	move.l 0x16(%a0), %d1
	movea.l 0x6a(%a2), %a0
	add.l 0x4(%a0), %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l 0x14(%a2), -(%a7)
	move.l 0x8a(%a2), -(%a7)
	move.l %d5, -(%a7)
	move.l #0x900, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	cmpi.l #0x14, %d5
	bge.s L13fb2
	move.l %d5, %d3
	move.l %d3, %d0
	mulu.w #0x900, %d3
	swap %d0
	mulu.w #0x900, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	add.l 0x8a(%a2), %d3
	move.l %d3, -0x1c(%a6)
	move.l -0x1c(%a6), 0x8e(%a2)
	moveq #20,%d0
	sub.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x900, %d0
	swap %d1
	mulu.w #0x900, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	asr.l #0x2, %d0
	move.l %d0, %d6
L13f9e:
	subq.l #0x1, %d6
	move.l %d6, %d0
	bmi.s L13fb2
	moveq #0,%d0
	movea.l -0x1c(%a6), %a0
	addq.l #0x4, -0x1c(%a6)
	move.l %d0, (%a0)
	bra.s L13f9e
L13fb2:
	moveq #0,%d0
	movea.l %a4, %a2
	move.l %d0, 0x7e(%a2)
	addq.l #0x1, 0x82(%a2)
L13fbe:
	movea.l %a4, %a0
	move.l 0x3e(%a0), %d0
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L14060
	movea.l %a4, %a2
	movea.l 0x76(%a2), %a0
	move.l 0x12(%a0), %d0
	sub.l 0x86(%a2), %d0
	move.l #0x900, %d1
	jsr JT.LDIVT(%a5)
	move.l %d0, %d7
	move.l 0x9e(%a2), %d1
	cmp.l %d0, %d1
	bge.s L1400c
	movea.l %a4, %a2
	movea.l %a2, %a0
	move.l %d7, %d3
	lea.l 0x9e(%a2), %a2
	sub.l (%a2), %d3
	move.l %a2, -0x4(%a6)
	movea.l %a0, %a2
	sub.l %d3, 0xa2(%a2)
	movea.l -0x4(%a6), %a0
	move.l %d7, (%a0)
	bra.s L1402e
L1400c:
	movea.l %a4, %a0
	move.l 0x9e(%a0), %d0
	cmp.l %d7, %d0
	ble.s L1402e
	movea.l %a4, %a2
	lea.l 0xa2(%a2), %a2
	moveq #40,%d0
	movea.l %a4, %a3
	lea.l 0x9e(%a3), %a3
	sub.l (%a3), %d0
	sub.l %d0, (%a2)
	move.l %d7, %d3
	sub.l %d3, (%a2)
	move.l %d3, (%a3)
L1402e:
	movea.l %a4, %a2
	movea.l 0x76(%a2), %a0
	tst.l 0x12(%a0)
	beq.s L1404c
	move.l 0xa2(%a2), %d0
	ble.s L1404c
	move.w G.3932(%a5), %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	beq.s L14060
L1404c:
	moveq #3,%d0
	movea.l %a4, %a2
	move.l %d0, 0x3e(%a2)
	jsr JT.GetTicks(%a5)
	moveq #100,%d1
	add.l %d1, %d0
	move.l %d0, 0x3a(%a2)
L14060:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSlideShow..Pause:			| 0x1406c
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	tst.l 0x42(%a2)
	bne.s L14086
	tst.l 0x3e(%a2)
	bne.s L14088
L14086:
	bra.s L140a8
L14088:
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_off(%a5)
	addq.w #0x4, %a7
	move.l %a3, -(%a7)
	jsr CSlideShow..ShowControlBar(%pc)
	moveq #1,%d0
	movea.l %a3, %a0
	move.l %d0, 0x42(%a0)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..ShowCursor(%a5)
L140a8:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSlideShow..Resume:			| 0x140b4
	link.w %a6, #0xffec
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	tst.l 0x42(%a0)
	bne.s L140cc
	jmp L143d0(%pc)
L140cc:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x42(%a2)
	move.l %a2, -(%a7)
	jsr CSlideShow..HideControlBar(%pc)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..HideCursor(%a5)
	move.w 0x32(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x18, %d0
	swap %d1
	mulu.w #0x18, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0x6a(%a2), %a0
	moveq #12,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x14(%a0), %d0
	move.l %d0, %d5
	move.l %d0, %d1
	mulu.w #0x4b, %d0
	swap %d1
	mulu.w #0x4b, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	move.l #0x640, %d1
	jsr JT.ULDIVT(%a5)
	move.l %d0, %d6
	moveq #20,%d1
	jsr JT.LDIVT(%a5)
	lea.l 0x82(%a2), %a2
	move.l %d0, (%a2)
	move.l %d0, -0x8(%a6)
	move.l %d6, %d0
	moveq #20,%d1
	jsr JT.LMODT(%a5)
	move.l %d0, %d6
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x14, %d1
	swap %d2
	mulu.w #0x14, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l %a3, %a0
	movea.l 0x6a(%a0), %a1
	add.l 0x4(%a1), %d1
	move.l %d1, %d7
	move.l 0x58(%a0), %d1
	movea.l 0x76(%a0), %a1
	move.l %d1, 0xa(%a1)
	move.l %d0, %d1
	mulu.w #0x900, %d0
	swap %d1
	mulu.w #0x900, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x58(%a0), %d0
	movea.l 0x76(%a0), %a1
	move.l %d0, 0x12(%a1)
	movea.l 0x76(%a0), %a1
	move.w #0x2d0, 0x1a(%a1)
	clr.w %d0
	movea.l 0x76(%a0), %a1
	move.w %d0, 0x1c(%a1)
	movea.l 0x76(%a0), %a1
	move.l #0x16800, 0xe(%a1)
	movea.l 0x76(%a0), %a1
	move.b #0x4, 0x1e(%a1)
	movea.l 0x76(%a0), %a1
	move.l 0xa(%a1), %d0
	move.l %d0, 0x86(%a0)
	movea.l 0x58(%a0), %a1
	adda.l #0xb400, %a1
	move.l %a1, 0x8a(%a0)
	movea.l 0x6a(%a0), %a0
	move.l (%a0), %d0
	move.l (%a2), %d1
	move.l %d1, %d2
	mulu.w #0x14, %d1
	swap %d2
	mulu.w #0x14, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	sub.l %d1, %d0
	moveq #40,%d1
	cmp.l %d1, %d0
	blt.s L141fe
	moveq #40,%d0
	move.l %d0, -0x10(%a6)
	bra.s L14222
L141fe:
	movea.l %a3, %a2
	movea.l 0x6a(%a2), %a0
	move.l (%a0), %d0
	move.l 0x82(%a2), %d1
	move.l %d1, %d2
	mulu.w #0x14, %d1
	swap %d2
	mulu.w #0x14, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	sub.l %d1, %d0
	move.l %d0, -0x10(%a6)
L14222:
	movea.l %a3, %a2
	move.l 0x14(%a2), -(%a7)
	move.l 0x18(%a2), -(%a7)
	movea.l 0x72(%a2), %a0
	move.l 0x16(%a0), %d0
	add.l %d7, %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l 0x14(%a2), -(%a7)
	move.l 0x58(%a2), -(%a7)
	move.l -0x10(%a6), -(%a7)
	move.l #0x900, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	move.l -0x10(%a6), %d3
	move.l %d3, %d4
	mulu.w #0x900, %d3
	swap %d4
	mulu.w #0x900, %d4
	swap %d4
	clr.w %d4
	add.l %d4, %d3
	move.l %d3, -0x4(%a6)
	add.l 0x58(%a2), %d3
	move.l %d3, 0x8e(%a2)
	moveq #40,%d0
	sub.l -0x10(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x900, %d0
	swap %d1
	mulu.w #0x900, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	asr.l #0x2, %d0
	move.l %d0, -0xc(%a6)
	move.l -0x4(%a6), %d0
	add.l 0x58(%a2), %d0
	movea.l %d0, %a4
L142a6:
	subq.l #0x1, -0xc(%a6)
	move.l -0xc(%a6), %d0
	bmi.s L142ba
	moveq #0,%d0
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l %d0, (%a0)
	bra.s L142a6
L142ba:
	movea.l %a3, %a2
	movea.l 0x6a(%a2), %a0
	move.l (%a0), %d0
	lea.l 0x82(%a2), %a2
	move.l (%a2), %d1
	move.l %d1, %d2
	mulu.w #0x14, %d1
	swap %d2
	mulu.w #0x14, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	sub.l %d1, %d0
	move.l %d0, -0xc(%a6)
	moveq #40,%d1
	jsr JT.LDIVT(%a5)
	addq.l #0x3, %d0
	movea.l %a3, %a0
	move.l %d0, 0x7e(%a0)
	move.l 0x7e(%a0), -(%a7)
	move.l #0x2be, -(%a7)
	clr.l -(%a7)
	move.l G.0236(%a5), -(%a7)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sd_loop(%a5)
	lea.l 0x14(%a7), %a7
	clr.w %d0
	move.w %d0, G.3930(%a5)
	clr.w %d0
	move.w %d0, G.3932(%a5)
	movea.l %a3, %a0
	move.l -0xc(%a6), 0xa2(%a0)
	moveq #0,%d0
	move.l %d0, 0x7e(%a0)
	moveq #0,%d0
	move.l %d0, 0x9e(%a0)
	addq.l #0x2, (%a2)
	move.l (%a2), %d0
	movea.l 0x6a(%a0), %a1
	move.l (%a1), %d1
	move.l %d0, %d2
	mulu.w #0x14, %d0
	swap %d2
	mulu.w #0x14, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d0
	sub.l %d0, %d1
	move.l %d1, 0x7a(%a0)
	tst.l %d1
	bpl.s L14356
	moveq #0,%d0
	move.l %d0, 0x7a(%a0)
L14356:
	movea.l %a3, %a2
	move.l 0x7a(%a2), %d0
	moveq #20,%d1
	jsr JT.LMODT(%a5)
	tst.l %d0
	bne.s L1436a
	subq.l #0x1, 0x7a(%a2)
L1436a:
	pea.l G.3932(%a5)
	move.l G.0236(%a5), -(%a7)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_out(%a5)
	lea.l 0xc(%a7), %a7
	jsr JT.GetTicks(%a5)
	sub.l %d5, %d0
	moveq #-20,%d1
	add.l %d1, %d0
	movea.l %a3, %a2
	move.l %d0, 0x36(%a2)
	move.l 0x36(%a2), %d0
	move.w 0x32(%a2), %d1
	ext.l %d1
	addq.l #0x1, %d1
	move.l %d1, %d2
	mulu.w #0x18, %d1
	swap %d2
	mulu.w #0x18, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l 0x6a(%a2), %a0
	moveq #12,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	add.l 0x14(%a0), %d0
	move.l %d0, 0x3a(%a2)
	move.w 0x32(%a2), %d0
	addq.w #0x1, %d0
	move.w %d0, 0x30(%a2)
	moveq #1,%d0
	move.l %d0, 0x4a(%a2)
L143d0:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSlideShow..SetStartSlide:			| 0x143dc
	link.w %a6, #0xfffc
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d4
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x18, %d0
	swap %d1
	mulu.w #0x18, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a2
	movea.l 0x6a(%a2), %a0
	moveq #12,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	move.l %d0, -0x4(%a6)
	tst.w 0x60(%a2)
	bne.s L1441c
	move.l %a2, -(%a7)
	jsr CSlideShow..HideControlBar(%pc)
L1441c:
	movea.l %a4, %a2
	move.l 0x14(%a2), -(%a7)
	move.l 0x18(%a2), -(%a7)
	movea.l 0x72(%a2), %a0
	move.l 0x16(%a0), %d0
	movea.l -0x4(%a6), %a0
	move.w 0xc(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	movea.l 0x6a(%a2), %a0
	tst.w 0xa(%a0)
	beq.s L144ba
	movea.l %a4, %a2
	move.l 0x14(%a2), -(%a7)
	move.l 0x54(%a2), -(%a7)
	movea.l -0x4(%a6), %a3
	move.w 0xe(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	move.w 0x4(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.b 0x2c(%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #36,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x4(%a0), -(%a7)
	move.w 0x6(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x4(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	move.l 0x54(%a0), -(%a7)
	jsr JT.DeCompressDyuv(%a5)
	lea.l 0x18(%a7), %a7
	bra.s L144f8
L144ba:
	movea.l %a4, %a2
	move.l 0x14(%a2), -(%a7)
	move.b 0x2c(%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #36,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x4(%a0), -(%a7)
	movea.l -0x4(%a6), %a0
	move.w 0xe(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
L144f8:
	movea.l %a4, %a2
	move.l -0x4(%a6), 0x6e(%a2)
	moveq #-3,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..Dissolve(%a5)
	move.b 0x2c(%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	move.b %d0, 0x2c(%a2)
	move.w %d4, %d3
	move.w %d3, 0x32(%a2)
	addq.w #0x1, %d3
	move.w %d3, 0x30(%a2)
	moveq #1,%d0
	move.l %d0, 0x4a(%a2)
	tst.w 0x60(%a2)
	bne.s L1453a
	move.l %a2, -(%a7)
	jsr CSlideShow..ShowControlBar(%pc)
L1453a:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CSlideShow..ShowControlBar:			| 0x14546
	link.w %a6, #0xfff8
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	tst.b 0x2c(%a0)
	beq.s L145d0
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l %a3, %a2
	movea.l 0x24(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.b 0x2c(%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #36,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	movea.l %a3, %a0
	move.b 0x2c(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #36,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	movea.l %a3, %a0
	move.b 0x2c(%a0), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	move.b %d0, 0x2c(%a0)
L145d0:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b #0x4, 0x1c(%a0)
	clr.w %d0
	move.w %d0, -0x8(%a6)
	move.w #0x180, -0x4(%a6)
	move.w #0xbe, -0x6(%a6)
	move.w #0xf0, -0x2(%a6)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a2
	movea.l 0xc(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x46(%a2)
	lea.l -0x8(%a6), %a0
	lea.l 0x92(%a2), %a2
	move.l (%a0)+, (%a2)+
	move.l (%a0)+, (%a2)+
	move.l %a3, -(%a7)
	jsr CSlideShow..UpdateButtons(%pc)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSlideShow..HideControlBar:			| 0x1465e
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..HideControls(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b #0x8, 0x1c(%a0)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	movea.l %a3, %a0
	clr.b 0x2c(%a0)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a2
	movea.l 0xc(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSlideShow..DoSlideShow:			| 0x146dc
	link.w %a6, #0xfe5c
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d3
	movea.l %a4, %a2
	movea.l 0x6a(%a2), %a0
	moveq #12,%d0
	adda.l %d0, %a0
	move.l %a0, -0x1a4(%a6)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..HideControls(%a5)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..HideCursor(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b #0x8, 0x1c(%a0)
	move.l #0x80, -(%a7)
	move.l #0x80, -(%a7)
	move.l #0x80, -(%a7)
	movea.l G.34c4(%a5), %a0
	move.l 0x3ae(%a0), -(%a7)
	jsr JT.CViewport..SetDyuv(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b #0x8, 0x1c(%a0)
	move.l #0x80, -(%a7)
	move.l #0x80, -(%a7)
	move.l #0x80, -(%a7)
	movea.l G.34c4(%a5), %a0
	move.l 0x3b2(%a0), -(%a7)
	jsr JT.CViewport..SetDyuv(%a5)
	clr.b 0x2c(%a2)
	clr.w %d0
	move.w %d0, 0x32(%a2)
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
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a3
	movea.l 0xc(%a3), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a3), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.l 0x14(%a2), -(%a7)
	move.l 0x18(%a2), -(%a7)
	movea.l 0x72(%a2), %a0
	move.l 0x16(%a0), %d0
	movea.l -0x1a4(%a6), %a0
	move.w 0xc(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	movea.l 0x6a(%a2), %a0
	tst.w 0xa(%a0)
	beq.s L1484c
	movea.l %a4, %a2
	move.l 0x14(%a2), -(%a7)
	move.l 0x54(%a2), -(%a7)
	movea.l -0x1a4(%a6), %a3
	move.w 0xe(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	move.w 0x4(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.b 0x2c(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #36,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x4(%a0), -(%a7)
	move.w 0x6(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x4(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	move.l 0x54(%a0), -(%a7)
	jsr JT.DeCompressDyuv(%a5)
	lea.l 0x18(%a7), %a7
	bra.s L14886
L1484c:
	movea.l %a4, %a2
	move.l 0x14(%a2), -(%a7)
	move.b 0x2c(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #36,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x4(%a0), -(%a7)
	movea.l -0x1a4(%a6), %a0
	move.w 0xe(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
L14886:
	movea.l %a4, %a2
	move.l -0x1a4(%a6), 0x6e(%a2)
	move.l G.0236(%a5), -(%a7)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_info(%a5)
	addq.w #0x8, %a7
	move.l %d0, 0x76(%a2)
	move.l 0x58(%a2), %d0
	movea.l 0x76(%a2), %a0
	move.l %d0, 0xa(%a0)
	move.l 0x58(%a2), %d0
	movea.l 0x76(%a2), %a0
	move.l %d0, 0x12(%a0)
	movea.l 0x76(%a2), %a0
	move.w #0x2d0, 0x1a(%a0)
	clr.w %d0
	movea.l 0x76(%a2), %a0
	move.w %d0, 0x1c(%a0)
	movea.l 0x76(%a2), %a0
	move.l #0x16800, 0xe(%a0)
	movea.l 0x76(%a2), %a0
	move.b #0x4, 0x1e(%a0)
	movea.l 0x6a(%a2), %a0
	move.l (%a0), %d0
	moveq #40,%d1
	cmp.l %d1, %d0
	blt.s L148f4
	moveq #40,%d0
	move.l %d0, %d4
	bra.s L148fe
L148f4:
	movea.l %a4, %a0
	movea.l 0x6a(%a0), %a0
	move.l (%a0), %d0
	move.l %d0, %d4
L148fe:
	movea.l %a4, %a2
	move.l 0x14(%a2), -(%a7)
	move.l 0x18(%a2), -(%a7)
	movea.l 0x72(%a2), %a0
	move.l 0x16(%a0), %d0
	movea.l 0x6a(%a2), %a0
	add.l 0x4(%a0), %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l 0x14(%a2), -(%a7)
	move.l 0x58(%a2), -(%a7)
	move.l %d4, -(%a7)
	move.l #0x900, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	move.l %d3, %d0
	beq.s L1499c
	moveq #2,%d0
	movea.l %a4, %a2
	lea.l 0x82(%a2), %a2
	move.l %d0, (%a2)
	movea.l %a4, %a0
	movea.l 0x6a(%a0), %a1
	move.l (%a1), %d0
	moveq #40,%d1
	jsr JT.LDIVT(%a5)
	addq.l #0x3, %d0
	movea.l %a4, %a0
	move.l %d0, 0x7e(%a0)
	move.l 0x7e(%a0), -(%a7)
	move.l #0x2be, -(%a7)
	clr.l -(%a7)
	move.l G.0236(%a5), -(%a7)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sd_loop(%a5)
	lea.l 0x14(%a7), %a7
	clr.w %d0
	move.w %d0, G.3930(%a5)
	clr.w %d0
	move.w %d0, G.3932(%a5)
	movea.l %a4, %a0
	movea.l 0x6a(%a0), %a1
	move.l (%a1), %d0
	move.l %d0, 0xa2(%a0)
	moveq #0,%d0
	move.l %d0, 0x7e(%a0)
	addq.l #0x2, (%a2)
L1499c:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..ShowContext(%a5)
	move.l %d3, %d0
	beq.w L14a9a
	moveq #0,%d0
	movea.l %a4, %a2
	move.l %d0, 0x7e(%a2)
	moveq #1,%d0
	move.l %d0, 0x3e(%a2)
	moveq #0,%d0
	move.l %d0, 0x9e(%a2)
	moveq #2,%d0
	move.l %d0, 0x82(%a2)
	movea.l 0x76(%a2), %a0
	move.l 0xa(%a0), %d0
	move.l %d0, 0x86(%a2)
	addi.l #0xb400, %d0
	move.l %d0, 0x8a(%a2)
	pea.l G.3932(%a5)
	move.l G.0236(%a5), -(%a7)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_out(%a5)
	lea.l 0xc(%a7), %a7
	jsr JT.GetTicks(%a5)
	moveq #-20,%d1
	add.l %d1, %d0
	move.l %d0, 0x36(%a2)
	move.w 0x32(%a2), %d0
	ext.l %d0
	addq.l #0x1, %d0
	move.l %d0, %d1
	mulu.w #0x18, %d0
	swap %d1
	mulu.w #0x18, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0x6a(%a2), %a0
	moveq #12,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x14(%a0), %d0
	add.l 0x36(%a2), %d0
	move.l %d0, 0x3a(%a2)
	movea.l -0x1a4(%a6), %a0
	move.w 0x10(%a0), %d0
	move.w %d0, 0x2e(%a2)
	movea.l 0x6a(%a2), %a0
	move.l (%a0), %d0
	moveq #-40,%d1
	add.l %d1, %d0
	move.l %d0, 0x7a(%a2)
	move.l 0x7a(%a2), %d0
	moveq #20,%d1
	jsr JT.LMODT(%a5)
	tst.l %d0
	bne.s L14a7a
	subq.l #0x1, 0x7a(%a2)
L14a7a:
	moveq #1,%d0
	movea.l %a4, %a2
	move.l %d0, 0x3e(%a2)
	moveq #0,%d0
	move.l %d0, 0x42(%a2)
	moveq #1,%d0
	move.l %d0, 0x4a(%a2)
	move.w 0x32(%a2), %d0
	addq.w #0x1, %d0
	move.w %d0, 0x30(%a2)
	bra.s L14ac0
L14a9a:
	moveq #1,%d0
	movea.l %a4, %a2
	move.l %d0, 0x3e(%a2)
	moveq #1,%d0
	move.l %d0, 0x42(%a2)
	move.l %a2, -(%a7)
	jsr CSlideShow..ShowControlBar(%pc)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..ShowCursor(%a5)
	move.w 0x32(%a2), %d0
	addq.w #0x1, %d0
	move.w %d0, 0x30(%a2)
L14ac0:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CSlideShow..UpdateButtons:			| 0x14acc
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..ShowControls(%a5)
	movea.l %a3, %a2
	movea.l 0x6a(%a2), %a0
	move.w 0x8(%a0), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.w 0x32(%a2), %d1
	ext.l %d1
	cmp.l %d1, %d0
	bgt.s L14b08
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L14b16
L14b08:
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L14b16:
	movea.l %a3, %a0
	move.w 0x32(%a0), %d0
	ble.s L14b2e
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L14b3c
L14b2e:
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L14b3c:
	movea.l %a3, %a0
	movea.l 0x72(%a0), %a0
	tst.w 0x24(%a0)
	beq.s L14b58
	move.l #0x105, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L14b66
L14b58:
	move.l #0x105, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L14b66:
	movea.l %a3, %a0
	movea.l 0x72(%a0), %a0
	move.b 0x1f(%a0), %d0
	ext.w %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	beq.s L14b8a
	move.l #0x106, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L14b98
L14b8a:
	move.l #0x106, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L14b98:
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..RefreshControls(%a5)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
