CCmeArticle..Initialize:			| 0x080ba
	link.w %a6, #0xfff0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	lea.l G.3e60(%a5), %a0
	lea.l -0x10(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l G.3e58(%a5), %a0
	lea.l -0x8(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l -0x8(%a6), %a0
	movea.l %a3, %a2
	lea.l 0x4ee(%a2), %a2
	move.l (%a0)+, (%a2)+
	move.l (%a0)+, (%a2)+
	move.l 0x18(%a6), -(%a7)
	pea.l -0x10(%a6)
	move.l 0x14(%a6), -(%a7)
	move.l 0x10(%a6), -(%a7)
	move.l %a4, -(%a7)
	move.l #0x1ae, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CScrollList..IScrollList(%a5)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CText..SetHiliteMode(%a5)
	pea.l G.3e50(%a5)	| "ARTICLES"
	movea.l G.34c4(%a5), %a0
	move.l 0x3b6(%a0), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x4f6(%a0)
	move.l %d0, 0x4fa(%a0)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CCmeArticle..Start:			| 0x0813e
	link.w %a6, #0xffdc
	movem.l %a2-%a4, -(%a7)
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
	moveq #5,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #5,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	moveq #5,%d0
	movea.l %a4, %a0
	move.w %d0, 0x21e(%a0)
	movea.l G.34c4(%a5), %a1
	movea.l 0x3b2(%a1), %a1
	movea.l 0xc(%a1), %a1
	move.b 0x1b(%a1), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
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
	move.l %d0, -0x24(%a6)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x12c, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x24(%a6)
	movea.l %a4, %a0
	movea.l 0x10(%a0), %a1
	move.b 0x1b(%a1), %d1
	ext.w %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	clr.l -(%a7)
	movea.l %a4, %a0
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
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x13b, -(%a7)
	move.l #0x120, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x1ae, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	moveq #9,%d0
	move.l %d0, -(%a7)
	moveq #15,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateScrollBar(%a5)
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
	move.l %a4, -(%a7)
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
	moveq #5,%d0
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
	bne.s L08442
	pea.l G.3e46(%a5)	| "No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L08442:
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
	bne.s L08498
	pea.l G.3e46(%a5)	| "No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L08498:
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
	bne.s L084ee
	pea.l G.3e46(%a5)	| "No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L084ee:
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d7, -(%a7)
	move.l -0x4(%a6), -(%a7)
	clr.l -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..LoadResource(%a5)
	move.l %d0, G.3adc(%a5)
	clr.l -(%a7)
	pea.l -0x20(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l -0x20(%a6), %a0
	move.l 0x40(%a0), %d0
	movea.l %a4, %a2
	move.l %d0, 0x4f6(%a2)
	move.l -0x20(%a6), -(%a7)
	move.l %a2, -(%a7)
	jsr CCmeArticle..GotoArticle(%pc)
	movea.l -0x20(%a6), %a3
	move.w 0x3c(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x3e(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CText..BlinkText(%a5)
	jsr JT.FlushAllEvents(%a5)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CCmeArticle..GotoArticle:			| 0x0855e
	link.w %a6, #0xfff0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a2
	move.l 0x4f6(%a2), -(%a7)
	clr.l -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x8(%a6)
	movea.l %d0, %a0
	move.l 0x3e(%a0), %d0
	move.l %d0, 0x534(%a2)
	movea.l 0xc(%a6), %a3
	move.l 0x36(%a3), %d0
	move.l %d0, -0xc(%a6)
	moveq #54,%d0
	move.l %d0, -(%a7)
	lea.l 0x4fe(%a2), %a2
	move.l %a2, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	clr.w %d0
	movea.l %a4, %a0
	move.w %d0, 0x216(%a0)
	moveq #-1,%d0
	move.l %d0, 0x260(%a0)
	moveq #-1,%d0
	move.w %d0, 0x2a(%a0)
	move.l %a0, -(%a7)
	jsr JT.CText..ClearPage(%a5)
	move.l %a4, -(%a7)
	jsr CCmeArticle..ClearTitle(%pc)
	moveq #0,%d0
	move.l %d0, %d4
L085cc:
	move.l %d4, %d3
	moveq #4,%d0
	cmp.l %d0, %d3
	bge.s L085ea
	moveq #-1,%d0
	asl.l #0x2, %d3
	movea.l %a4, %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.w %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L085cc
L085ea:
	movea.l %a4, %a0
	tst.w 0x532(%a0)
	beq.s L08606
	movea.l %a4, %a2
	move.w 0x530(%a2), %d0
	ext.l %d0
	move.l %d0, %d5
	move.w 0x52e(%a2), %d0
	ext.l %d0
	move.l %d0, %d6
	bra.s L08618
L08606:
	movea.l %a4, %a2
	move.w 0x52a(%a2), %d0
	ext.l %d0
	move.l %d0, %d5
	move.w 0x528(%a2), %d0
	ext.l %d0
	move.l %d0, %d6
L08618:
	move.l %d5, -(%a7)
	clr.l -(%a7)
	move.l %a4, -(%a7)
	movea.l %a4, %a0
	movea.l (%a0), %a1
	movea.l 0x34(%a1), %a1
	jsr (%a1)
	movea.l %a4, %a0
	movea.l 0x230(%a0), %a2
	movea.l %a2, %a3
	move.l %d6, %d0
	asl.l #0x1, %d0
	moveq #12,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a1
	move.w (%a1), %d0
	ext.l %d0
	movea.l %a3, %a2
	adda.l %d0, %a2
	move.l %a2, -0x10(%a6)
	clr.w %d0
	move.w %d0, 0x388(%a0)
L0864e:
	movea.l -0x10(%a6), %a0
	tst.b (%a0)
	bne.w L0872e
	addq.l #0x1, -0x10(%a6)
	movea.l -0x10(%a6), %a0
	addq.l #0x1, -0x10(%a6)
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, -0x4(%a6)
	moveq #127,%d1
	cmp.l %d1, %d0
	bne.s L0867e
	bra.w L08736
L0867e:
	cmpi.l #0x84, -0x4(%a6)
	bne.s L086da
	move.l -0x10(%a6), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	move.l %d0, %d7
	subq.l #0x2, %d0
	cmpi.l #0x14c, %d0
	bls.s L086a8
	pea.l G.3e3e(%a5)	| "CCmeArticle:Internal error"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L086a8:
	move.l %d7, %d0
	subq.l #0x2, %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a2
	lea.l 0x388(%a2), %a2
	move.l %a2, -(%a7)
	movea.l -0x10(%a6), %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a4, %a0
	move.w %d5, 0x4d2(%a0)
	movea.l 0x230(%a0), %a1
	move.w 0x4(%a1), %d0
	move.w %d0, 0x38a(%a0)
	bra.s L0870e
L086da:
	cmpi.l #0x80, -0x4(%a6)
	bne.s L0870e
	movea.l %a4, %a2
	move.w 0x4f2(%a2), %d0
	ext.l %d0
	move.w 0x4ee(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	subq.l #0x8, %d0
	move.l %d0, -(%a7)
	lea.l 0x540(%a2), %a2
	move.l %a2, -(%a7)
	movea.l -0x10(%a6), %a0
	addq.w #0x6, %a0
	move.l %a0, -(%a7)
	jsr JT.ReduceText(%a5)
	lea.l 0xc(%a7), %a7
L0870e:
	cmpi.l #0x7f, -0x4(%a6)
	bge.s L0871c
	bra.w L0864e
L0871c:
	move.l -0x10(%a6), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	add.l %d0, -0x10(%a6)
	bra.w L0864e
L0872e:
	addq.l #0x1, -0x10(%a6)
	bra.w L0864e
L08736:
	movea.l %a4, %a0
	tst.w 0x388(%a0)
	bne.s L08752
	moveq #1,%d0
	movea.l %a4, %a2
	move.w %d0, 0x388(%a2)
	movea.l 0x230(%a2), %a0
	move.w 0x4(%a0), %d0
	move.w %d0, 0x38a(%a2)
L08752:
	clr.w %d0
	movea.l %a4, %a2
	move.w %d0, 0x222(%a2)
	lea.l 0x528(%a2), %a2
	move.w (%a2), %d0
	movea.l %a4, %a0
	move.w %d0, 0x220(%a0)
	movea.l %a0, %a3
	lea.l 0x52a(%a3), %a3
	move.w (%a3), %d0
	move.w %d0, 0x22a(%a0)
	move.w (%a2), %d0
	move.w %d0, 0x228(%a0)
	move.w 0x52c(%a0), %d0
	ext.l %d0
	move.l %d0, 0x250(%a0)
	moveq #0,%d0
	move.l %d0, 0x24c(%a0)
	move.w (%a3), %d0
	sub.w 0x530(%a0), %d0
	move.w %d0, 0x4d4(%a0)
	move.l -0xc(%a6), %d3
	move.w 0x532(%a0), %d0
	ext.l %d0
	sub.l %d0, %d3
	beq.s L087aa
	move.l %d3, -(%a7)
	move.l %a0, -(%a7)
	jsr JT.CScrollList..ScrollToLine(%a5)
	bra.s L087c0
L087aa:
	movea.l %a4, %a2
	move.w 0x22a(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x34(%a0), %a0
	jsr (%a0)
L087c0:
	move.l %a4, -(%a7)
	jsr JT.CText..ClearOffscreen(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CText..ResetLCT(%a5)
	move.l %a4, -(%a7)
	jsr CCmeArticle..DrawTitle(%pc)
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
	movea.l %a4, %a0
	move.l 0x250(%a0), %d3
	move.w 0x24(%a0), %d0
	ext.l %d0
	cmp.l %d0, %d3
	ble.s L0881a
	move.l #0x1ae, -(%a7)
	move.w 0x24(%a0), %d0
	ext.l %d0
	sub.l %d0, %d3
	move.l %d3, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlMax(%a5)
	bra.s L0882a
L0881a:
	move.l #0x1ae, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlMax(%a5)
L0882a:
	move.l #0x1ae, -(%a7)
	movea.l %a4, %a2
	move.l 0x24c(%a2), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	tst.w 0x532(%a2)
	beq.s L08854
	move.l #0x13b, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L08862
L08854:
	move.l #0x13b, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L08862:
	moveq #0,%d0
	movea.l %a4, %a2
	move.l %d0, 0x5d8(%a2)
	lea.l 0x52e(%a2), %a2
	move.l (%a2), %d0
	movea.l %a4, %a0
	move.l %d0, 0x5c4(%a0)
	clr.w %d0
	move.w %d0, 0x5c2(%a0)
	move.w (%a2), %d0
	move.w %d0, 0x5c0(%a0)
	moveq #0,%d0
	move.l %d0, 0x5d4(%a0)
	move.w 0x530(%a0), %d0
	ext.l %d0
	move.l %d0, 0x53c(%a0)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CCmeArticle..Close:			| 0x0889e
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

CCmeArticle..ClearTitle:			| 0x088fa
	link.w %a6, #0xfff8
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	lea.l 0x4ee(%a2), %a2
	lea.l -0x8(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.l (%a2)+, (%a0)+
	movea.l %a3, %a0
	clr.b 0x540(%a0)
	subq.w #0x2, -0x8(%a6)
	addq.w #0x2, -0x4(%a6)
	move.w 0x2c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CCmeArticle..DrawTitle:			| 0x08946
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x4f0(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x4ee(%a2), %d0
	ext.l %d0
	addq.l #0x4, %d0
	move.l %d0, -(%a7)
	lea.l 0x540(%a2), %a2
	move.l %a2, -(%a7)
	move.l G.3afc(%a5), -(%a7)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CCmeArticle..DoCommand:			| 0x08992
	link.w %a6, #0xffec
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	move.l 0xc(%a6), %d5
	move.l %d5, %d0
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L089ca
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L08a1a
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L08a80
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L08a88
	cmpi.l #0x120, %d0
	beq.w L08a9e
	bra.w L08c58
L089ca:
	movea.l 0x8(%a6), %a2
	move.l 0x4f6(%a2), %d0
	move.l %d0, -0x10(%a6)
	lea.l 0x4fe(%a2), %a2
	lea.l -0xc(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.w (%a2), (%a0)
	movea.l G.34c4(%a5), %a0
	move.l 0x3c6(%a0), -(%a7)
	pea.l -0x10(%a6)
	moveq #16,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	move.l 0x8(%a6), -(%a7)
	jsr CCmeArticle..Close(%pc)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L08c62
L08a1a:
	move.l 0x8(%a6), -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..CompareType(%a5)
	tst.l %d0
	beq.s L08a80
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
	movea.l -0x14(%a6), %a0
	move.l 0x40(%a0), %d0
	movea.l 0x8(%a6), %a2
	move.l %d0, 0x4f6(%a2)
	move.l -0x14(%a6), -(%a7)
	move.l %a2, -(%a7)
	jsr CCmeArticle..GotoArticle(%pc)
	movea.l -0x14(%a6), %a3
	move.w 0x3c(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x3e(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CText..BlinkText(%a5)
	bra.w L08c62
L08a80:
	move.l 0x8(%a6), -(%a7)
	jsr CCmeArticle..Close(%pc)
L08a88:
	move.l %d5, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L08c62
L08a9e:
	moveq #-1,%d0
	movea.l 0x8(%a6), %a2
	move.l %d0, 0x260(%a2)
	tst.l 0x5d8(%a2)
	beq.s L08b26
	movea.l 0x8(%a6), %a2
	lea.l 0x220(%a2), %a2
	move.l (%a2), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x5c0(%a0)
	movea.l %a0, %a3
	lea.l 0x228(%a3), %a3
	move.l (%a3), %d0
	move.l %d0, 0x5c4(%a0)
	movea.l %a0, %a4
	lea.l 0x24c(%a4), %a4
	move.l (%a4), %d0
	move.l %d0, 0x5d4(%a0)
	move.w 0x222(%a0), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w (%a0), %d0
	ext.l %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x53c(%a0)
	move.l 0x5c8(%a0), %d0
	move.l %d0, (%a2)
	move.l 0x5cc(%a0), %d0
	move.l %d0, (%a3)
	move.l 0x5d0(%a0), %d0
	move.l %d0, (%a4)
	move.l 0x538(%a0), %d0
	move.l %d0, %d7
	move.w 0x52c(%a0), %d0
	ext.l %d0
	move.l %d0, 0x250(%a0)
	move.w 0x52a(%a0), %d0
	sub.w 0x530(%a0), %d0
	move.w %d0, 0x4d4(%a0)
	bra.s L08b96
L08b26:
	movea.l 0x8(%a6), %a2
	lea.l 0x220(%a2), %a2
	move.l (%a2), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x5c8(%a0)
	movea.l %a0, %a3
	lea.l 0x228(%a3), %a3
	move.l (%a3), %d0
	move.l %d0, 0x5cc(%a0)
	movea.l %a0, %a4
	lea.l 0x24c(%a4), %a4
	move.l (%a4), %d0
	move.l %d0, 0x5d0(%a0)
	move.w 0x222(%a0), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w (%a0), %d0
	ext.l %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x538(%a0)
	move.l 0x5c0(%a0), %d0
	move.l %d0, (%a2)
	move.l 0x5c4(%a0), %d0
	move.l %d0, (%a3)
	move.l 0x5d4(%a0), %d0
	move.l %d0, (%a4)
	move.l 0x53c(%a0), %d0
	move.l %d0, %d7
	move.w 0x532(%a0), %d0
	ext.l %d0
	move.l %d0, 0x250(%a0)
	clr.w %d0
	move.w %d0, 0x4d4(%a0)
L08b96:
	move.l 0x8(%a6), -(%a7)
	jsr JT.CText..ClearPage(%a5)
	movea.l 0x8(%a6), %a0
	move.l 0x250(%a0), %d3
	move.w 0x24(%a0), %d0
	ext.l %d0
	cmp.l %d0, %d3
	ble.s L08bca
	move.l #0x1ae, -(%a7)
	move.w 0x24(%a0), %d0
	ext.l %d0
	sub.l %d0, %d3
	move.l %d3, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlMax(%a5)
	bra.s L08bda
L08bca:
	move.l #0x1ae, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlMax(%a5)
L08bda:
	move.l #0x1ae, -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0x24c(%a0), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	moveq #0,%d0
	move.l %d0, %d6
L08bf4:
	movea.l 0x8(%a6), %a2
	move.w 0x222(%a2), %d3
	ext.l %d3
	move.l %d6, %d4
	cmp.l %d4, %d3
	blt.s L08c1c
	move.l %d7, %d0
	sub.l %d3, %d0
	add.l %d4, %d0
	move.l %d0, -(%a7)
	move.l %d4, -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x34(%a0), %a0
	jsr (%a0)
	addq.l #0x1, %d6
	bra.s L08bf4
L08c1c:
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr JT.CText..ResetLCT(%a5)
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
	movea.l 0x8(%a6), %a2
	lea.l 0x5d8(%a2), %a2
	move.l (%a2), %d0
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, (%a2)
	bra.s L08c62
L08c58:
	move.l %d5, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr JT.CScrollList..DoCommand(%a5)
L08c62:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CCmeArticle..DoClick:			| 0x08c6e
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L08c8e
	bra.s L08c9c
L08c8e:
	move.l 0x14(%a6), -(%a7)
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CScrollList..DoClick(%a5)
L08c9c:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CCmeArticle..ListSelection:			| 0x08caa
	link.w %a6, #0xfccc
	movem.l %d3-%d7/%a2, -(%a7)
	movea.l 0x8(%a6), %a0
	tst.l 0x5d8(%a0)
	beq.w L08e58
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L08ccc
	jmp L0935a(%pc)
L08ccc:
	moveq #0,%d0
	move.l %d0, %d4
L08cd0:
	movea.l 0x10(%a6), %a0
	tst.b (%a0)
	bne.s L08d3a
	addq.l #0x1, 0x10(%a6)
	movea.l 0x10(%a6), %a0
	addq.l #0x1, 0x10(%a6)
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, %d7
	moveq #127,%d1
	cmp.l %d1, %d0
	bne.s L08cfa
	bra.s L08d40
L08cfa:
	cmpi.l #0x81, %d7
	bne.s L08d20
	moveq #6,%d0
	move.l %d0, -(%a7)
	pea.l -0x334(%a6)
	movea.l 0x10(%a6), %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #1,%d0
	move.l %d0, %d4
	bra.s L08d40
L08d20:
	cmpi.l #0x7f, %d7
	bge.s L08d2a
	bra.s L08cd0
L08d2a:
	move.l 0x10(%a6), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	add.l %d0, 0x10(%a6)
	bra.s L08cd0
L08d3a:
	addq.l #0x1, 0x10(%a6)
	bra.s L08cd0
L08d40:
	move.l %d4, %d0
	bne.s L08d48
	jmp L0935a(%pc)
L08d48:
	movea.l 0x8(%a6), %a2
	move.l 0x220(%a2), %d0
	move.l %d0, 0x5c0(%a2)
	movea.l 0x8(%a6), %a2
	move.l 0x228(%a2), %d0
	move.l %d0, 0x5c4(%a2)
	movea.l 0x8(%a6), %a2
	move.l 0x24c(%a2), %d0
	move.l %d0, 0x5d4(%a2)
	movea.l 0x8(%a6), %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w (%a0), %d0
	ext.l %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x53c(%a0)
	movea.l 0x8(%a6), %a2
	move.l 0x5c8(%a2), %d0
	move.l %d0, 0x220(%a2)
	movea.l 0x8(%a6), %a2
	move.l 0x5cc(%a2), %d0
	move.l %d0, 0x228(%a2)
	moveq #-1,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x24c(%a0)
	movea.l 0x8(%a6), %a2
	move.w 0x52c(%a2), %d0
	ext.l %d0
	move.l %d0, 0x250(%a2)
	movea.l 0x8(%a6), %a2
	lea.l 0x5d8(%a2), %a2
	move.l (%a2), %d0
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, (%a2)
	moveq #-1,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x260(%a0)
	movea.l 0x8(%a6), %a2
	move.w 0x52a(%a2), %d0
	sub.w 0x530(%a2), %d0
	move.w %d0, 0x4d4(%a2)
	move.l -0x334(%a6), %d0
	movea.l 0x8(%a6), %a2
	move.w 0x532(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CScrollList..ScrollToLine(%a5)
	movea.l 0x8(%a6), %a2
	move.l 0x250(%a2), %d3
	move.w 0x24(%a2), %d0
	ext.l %d0
	cmp.l %d0, %d3
	ble.s L08e2e
	move.l #0x1ae, -(%a7)
	move.w 0x24(%a2), %d0
	ext.l %d0
	sub.l %d0, %d3
	move.l %d3, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlMax(%a5)
	bra.s L08e3e
L08e2e:
	move.l #0x1ae, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlMax(%a5)
L08e3e:
	move.l #0x1ae, -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0x24c(%a0), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	bra.w L0935a
L08e58:
	move.l 0x10(%a6), -(%a7)
	move.w 0xc(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x310(%a6)
	pea.l -0x32c(%a6)
	move.l 0x8(%a6), -(%a7)
	jsr JT.CText..GetWord(%a5)
	clr.l -(%a7)
	pea.l -0x34(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l 0x8(%a6), %a2
	move.l 0x24c(%a2), %d0
	move.w 0x532(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	movea.l -0x34(%a6), %a0
	move.l %d0, 0x36(%a0)
	movea.l -0x34(%a6), %a0
	move.w 0xc(%a6), 0x3c(%a0)
	move.w 0x16(%a6), %d0
	movea.l 0x8(%a6), %a2
	sub.w 0x220(%a2), %d0
	move.l 0x24c(%a2), %d1
	add.w %d1, %d0
	movea.l -0x34(%a6), %a0
	move.w %d0, 0x3e(%a0)
	move.w -0x32c(%a6), %d0
	bne.w L08f4a
	move.b -0x310(%a6), %d0
	bne.s L08eda
	cmpi.b #0x7f, -0x30f(%a6)
	bne.s L08eda
	jmp L0935a(%pc)
L08eda:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L08ef6
	move.l #0x19a, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0935a(%pc)
L08ef6:
	pea.l -0x310(%a6)
	pea.l -0x30(%a6)
	movea.l G.34c4(%a5), %a0
	move.l 0x424(%a0), -(%a7)
	jsr JT.CFlexion..FindClosestWord(%a5)
	tst.l %d0
	bne.s L08f12
	jmp L0935a(%pc)
L08f12:
	move.l 0x8(%a6), -(%a7)
	jsr CCmeArticle..Close(%pc)
	movea.l G.34c4(%a5), %a0
	move.l 0x3da(%a0), -(%a7)
	pea.l -0x30(%a6)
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
	bra.w L0935a
L08f4a:
	cmpi.w #0x2, -0x32c(%a6)
	bne.s L08fcc
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L08f6e
	move.l #0x199, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0935a(%pc)
L08f6e:
	cmpi.w #0x83, -0x32a(%a6)
	beq.s L08f7a
	jmp L0935a(%pc)
L08f7a:
	moveq #60,%d0
	move.l %d0, -(%a7)
	pea.l -0x110(%a6)
	move.l -0x316(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #-1,%d0
	move.w %d0, -0xd4(%a6)
	movea.l 0x8(%a6), %a2
	move.l 0x4fa(%a2), %d0
	move.l %d0, -0xd0(%a6)
	move.l %a2, -(%a7)
	pea.l -0x110(%a6)
	moveq #68,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	movea.l 0x8(%a6), %a0
	move.l -0xd0(%a6), 0x4f6(%a0)
	pea.l -0x110(%a6)
	move.l 0x8(%a6), -(%a7)
	jsr CCmeArticle..GotoArticle(%pc)
	bra.w L0935a
L08fcc:
	cmpi.w #0x1, -0x32c(%a6)
	bne.w L0935a
	move.b -0x320(%a6), %d0
	ext.w %d0
	ext.l %d0
	beq.s L09014
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L090dc
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L09154
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L091bc
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L09224
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.w L0928c
	moveq #6,%d1
	cmp.l %d1, %d0
	beq.w L092f8
	bra.w L0935a
L09014:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L09030
	move.l #0x193, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0935a(%pc)
L09030:
	move.l 0x8(%a6), -(%a7)
	jsr CCmeArticle..Close(%pc)
	move.w -0x318(%a6), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x52, %d0
	swap %d1
	mulu.w #0x52, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	cmpi.l #0x200, %d0
	bls.s L0905e
	moveq #6,%d0
	move.w %d0, -0x318(%a6)
L0905e:
	move.w -0x318(%a6), %d3
	move.w %d3, -0x310(%a6)
	clr.w %d0
	move.w %d0, -0x30e(%a6)
	move.w %d3, %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x52, %d0
	swap %d1
	mulu.w #0x52, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	pea.l -0x30c(%a6)
	move.l -0x316(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	move.l 0x3f6(%a0), -(%a7)
	pea.l -0x310(%a6)
	move.w -0x318(%a6), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x52, %d0
	swap %d1
	mulu.w #0x52, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	addq.l #0x4, %d0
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
	bra.w L0935a
L090dc:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L090f8
	move.l #0x194, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0935a(%pc)
L090f8:
	move.l 0x8(%a6), -(%a7)
	jsr CCmeArticle..Close(%pc)
	moveq #-1,%d0
	move.w %d0, -0x310(%a6)
	clr.w %d0
	move.w %d0, -0x30e(%a6)
	move.l #0x82, -(%a7)
	pea.l -0x30c(%a6)
	move.l -0x316(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	move.l 0x428(%a0), -(%a7)
	pea.l -0x310(%a6)
	move.l #0x86, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L0935a
L09154:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L09170
	move.l #0x195, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0935a(%pc)
L09170:
	move.l 0x8(%a6), -(%a7)
	jsr CCmeArticle..Close(%pc)
	moveq #56,%d0
	move.l %d0, -(%a7)
	pea.l -0x6c(%a6)
	move.l -0x316(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	move.l 0x402(%a0), -(%a7)
	pea.l -0x6c(%a6)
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
	bra.w L0935a
L091bc:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L091d8
	move.l #0x197, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0935a(%pc)
L091d8:
	move.l 0x8(%a6), -(%a7)
	jsr CCmeArticle..Close(%pc)
	moveq #48,%d0
	move.l %d0, -(%a7)
	pea.l -0x9c(%a6)
	move.l -0x316(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	move.l 0x3fe(%a0), -(%a7)
	pea.l -0x9c(%a6)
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
	bra.w L0935a
L09224:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L09240
	move.l #0x196, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0935a(%pc)
L09240:
	moveq #48,%d0
	move.l %d0, -(%a7)
	pea.l -0x9c(%a6)
	move.l -0x316(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	move.l 0x3fa(%a0), -(%a7)
	pea.l -0x9c(%a6)
	moveq #48,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	move.l 0x8(%a6), -(%a7)
	jsr CCmeArticle..Close(%pc)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L0935a
L0928c:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L092a8
	move.l #0x198, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0935a(%pc)
L092a8:
	moveq #60,%d0
	move.l %d0, -(%a7)
	pea.l -0x110(%a6)
	move.l -0x316(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #-1,%d0
	move.w %d0, -0xd4(%a6)
	movea.l 0x8(%a6), %a2
	move.l 0x4fa(%a2), %d0
	move.l %d0, -0xd0(%a6)
	move.l %a2, -(%a7)
	pea.l -0x110(%a6)
	moveq #68,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	movea.l 0x8(%a6), %a0
	move.l -0xd0(%a6), 0x4f6(%a0)
	pea.l -0x110(%a6)
	move.l 0x8(%a6), -(%a7)
	jsr CCmeArticle..GotoArticle(%pc)
	bra.s L0935a
L092f8:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L09312
	move.l #0x192, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	bra.s L0935a
L09312:
	move.l 0x8(%a6), -(%a7)
	jsr CCmeArticle..Close(%pc)
	moveq #48,%d0
	move.l %d0, -(%a7)
	pea.l -0xcc(%a6)
	move.l -0x316(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	move.l 0x3ee(%a0), -(%a7)
	pea.l -0xcc(%a6)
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
L0935a:
	movem.l (%a7)+, %d3-%d7/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CCmeArticle..ReadBlock:			| 0x09368
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	movea.l %a3, %a2
	move.l 0x4f6(%a2), -(%a7)
	move.l 0x534(%a2), %d0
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
