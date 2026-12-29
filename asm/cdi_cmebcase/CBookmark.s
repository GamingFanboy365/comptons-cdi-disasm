CBookmark..Initialize:			| 0x06c78
	link.w %a6, #0xffe4
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	lea.l G.3f16(%a5), %a0
	lea.l -0x1c(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l G.3f0e(%a5), %a0
	lea.l -0x14(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	moveq #0,%d0
	movea.l G.34c4(%a5), %a0
	move.l %d0, 0x44c(%a0)
	moveq #8,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	lea.l 0x4ec(%a2), %a2
	move.l %a2, -(%a7)
	pea.l -0x14(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l 0x18(%a6), -(%a7)
	pea.l -0x1c(%a6)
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
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.s L06d0c
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a2, (%a0)
L06d0c:
	move.l -0xc(%a6), %d0
	movea.l %a3, %a0
	move.l %d0, 0x500(%a0)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	movea.l G.34c4(%a5), %a0
	tst.b 0x36e(%a0)
	bne.s L06d2e
	jmp L06e70(%pc)
L06d2e:
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	lea.l 0x36e(%a0), %a0
	move.l %a0, -(%a7)
	jsr JT.open(%a5)
	addq.w #0x8, %a7
	move.l %d0, %d3
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.w L06e26
L06d4c:
	movea.l G.34c4(%a5), %a0
	lea.l 0x36e(%a0), %a0
	move.l %a0, -(%a7)
	jsr JT.unlink(%a5)
	addq.w #0x4, %a7
	clr.l -(%a7)
	moveq #27,%d0
	move.l %d0, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	lea.l 0x36e(%a0), %a0
	move.l %a0, -(%a7)
	jsr JT.create(%a5)
	lea.l 0x10(%a7), %a7
	move.l %d0, %d3
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L06d8c
	movea.l G.34c4(%a5), %a0
	clr.b 0x36e(%a0)
	jmp L06e70(%pc)
L06d8c:
	movea.l %a3, %a2
	lea.l 0x514(%a2), %a2
	move.l #0xdeadface, (%a2)
	moveq #6,%d0
	movea.l %a3, %a0
	move.w %d0, 0x518(%a0)
	clr.w %d0
	move.w %d0, 0x51a(%a0)
	clr.w %d0
	move.w %d0, 0x51c(%a0)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	move.l %d3, -(%a7)
	jsr JT.write(%a5)
	lea.l 0xc(%a7), %a7
	moveq #10,%d1
	cmp.l %d1, %d0
	beq.s L06de6
	move.l %d3, -(%a7)
	jsr JT.close(%a5)
	addq.w #0x4, %a7
	movea.l G.34c4(%a5), %a0
	lea.l 0x36e(%a0), %a0
	move.l %a0, -(%a7)
	jsr JT.unlink(%a5)
	addq.w #0x4, %a7
	movea.l G.34c4(%a5), %a0
	clr.b 0x36e(%a0)
	jmp L06e70(%pc)
L06de6:
	move.l #0x2e8, -(%a7)
	pea.l G.3f06(%a5)
	move.l %d3, -(%a7)
	jsr JT.write(%a5)
	lea.l 0xc(%a7), %a7
	move.l #0x2e8, %d1
	cmp.l %d1, %d0
	beq.s L06e5e
	move.l %d3, -(%a7)
	jsr JT.close(%a5)
	addq.w #0x4, %a7
	movea.l G.34c4(%a5), %a0
	lea.l 0x36e(%a0), %a0
	move.l %a0, -(%a7)
	jsr JT.unlink(%a5)
	addq.w #0x4, %a7
	movea.l G.34c4(%a5), %a0
	clr.b 0x36e(%a0)
	bra.s L06e70
L06e26:
	moveq #10,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	lea.l 0x514(%a2), %a2
	move.l %a2, -(%a7)
	move.l %d3, -(%a7)
	jsr JT.read(%a5)
	lea.l 0xc(%a7), %a7
	move.l (%a2), %d0
	cmpi.l #0xdeadface, %d0
	bne.s L06e52
	movea.l %a3, %a0
	move.w 0x518(%a0), %d0
	moveq #6,%d1
	cmp.w %d1, %d0
	beq.s L06e5e
L06e52:
	move.l %d3, -(%a7)
	jsr JT.close(%a5)
	addq.w #0x4, %a7
	bra.w L06d4c
L06e5e:
	move.l %d3, -(%a7)
	jsr JT.close(%a5)
	addq.w #0x4, %a7
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	move.l %d0, 0x44c(%a0)
L06e70:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CBookmark..Start:			| 0x06e7e
	link.w %a6, #0xfde8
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
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	moveq #2,%d0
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
	move.l %d0, -0x218(%a6)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x12c, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetSResource(%a5)
	move.l %d0, -0x218(%a6)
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
	move.l #0x130, -(%a7)
	move.l #0x11a, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x12f, -(%a7)
	move.l #0x119, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l #0x2e8, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a4, %a0
	move.l %d0, 0x4e0(%a0)
	tst.l %d0
	bne.s L0706e
	pea.l G.3f04(%a5)	| "Cannot allocate memory for the bookmark"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0706e:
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
	move.l %d0, G.3f1e(%a5)
	movea.l G.34c4(%a5), %a0
	tst.l 0x44c(%a0)
	bne.w L07168
	moveq #0,%d0
	movea.l %a4, %a2
	move.l %d0, 0x250(%a2)
	moveq #0,%d0
	move.l %d0, 0x24c(%a2)
	move.l #0x3e8, %d3
L070d2:
	move.l #0x54455854, -(%a7)	| 'TEXT'
	move.l %d3, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x4(%a6)
	tst.l %d0
	bne.s L070ee
	bra.w L072b2
L070ee:
	movea.l %a4, %a2
	move.w 0x18(%a2), %d0
	ext.l %d0
	move.w 0x14(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	movea.l %d0, %a3
	move.l G.3afc(%a5), -(%a7)
	move.l -0x4(%a6), -(%a7)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	move.l %d0, %d1
	move.l %a3, %d0
	sub.l %d1, %d0
	asr.l #0x1, %d0
	move.l %d0, %d4
	move.w 0x30(%a2), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.l %d3, %d1
	addi.l #0xfffffc18, %d1
	move.l %d1, %d2
	mulu.w #0xe, %d1
	swap %d2
	mulu.w #0xe, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	move.w 0x16(%a2), %d2
	ext.l %d2
	add.l %d2, %d1
	move.l %d1, -(%a7)
	move.w 0x14(%a2), %d1
	ext.l %d1
	add.l %d0, %d1
	move.l %d1, -(%a7)
	move.l -0x4(%a6), -(%a7)
	move.l G.3afc(%a5), -(%a7)
	move.l 0x10(%a2), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	addq.l #0x1, %d3
	bra.w L070d2
L07168:
	move.l %a4, -(%a7)
	jsr CBookmark..ReadBookmark(%pc)
	movea.l %a4, %a0
	tst.w 0x4de(%a0)
	beq.s L07184
	move.l #0x130, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L07184:
	move.l 0xc(%a6), %d0
	move.l %d0, -0x214(%a6)
	tst.l %d0
	beq.w L0729e
	movea.l -0x214(%a6), %a2
	move.l (%a2), -(%a7)
	move.l %a4, -(%a7)
	jsr CBookmark..GetType(%pc)
	move.b %d0, -0x210(%a6)
	move.b #0x1, -0x20f(%a6)
	clr.b -0x20e(%a6)
	move.b #0xc, -0x20d(%a6)
	moveq #16,%d0
	move.w %d0, -0x20a(%a6)
	moveq #2,%d0
	move.w %d0, -0x20c(%a6)
	clr.w %d0
	move.w %d0, -0x208(%a6)
	move.l %a2, -(%a7)
	pea.l -0x204(%a6)
	move.l %a4, -(%a7)
	jsr CBookmark..GetName(%pc)
	moveq #4,%d0
	move.l %d0, -(%a7)
	pea.l G.3edc(%a5)	| "ZZZZ"
	pea.l -0x204(%a6)
	jsr JT.strncmp(%a5)
	lea.l 0xc(%a7), %a7
	tst.l %d0
	beq.w L0729e
	movea.l %a4, %a2
	move.w 0x4f0(%a2), %d0
	ext.l %d0
	lea.l 0x4ec(%a2), %a2
	move.w (%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	moveq #-35,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	pea.l -0x104(%a6)
	pea.l -0x204(%a6)
	jsr JT.ReduceText(%a5)
	lea.l 0xc(%a7), %a7
	pea.l -0x210(%a6)
	clr.l -(%a7)
	move.w (%a2), %d0
	ext.l %d0
	addq.l #0x2, %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a3
	lea.l 0x4ee(%a3), %a3
	move.w (%a3), %d0
	ext.l %d0
	addq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CText..DrawIcon(%a5)
	movea.l %a4, %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w (%a3), %d0
	ext.l %d0
	addq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.w (%a2), %d0
	ext.l %d0
	moveq #20,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	pea.l -0x104(%a6)
	move.l G.3afc(%a5), -(%a7)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	moveq #16,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	lea.l 0x504(%a0), %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a4, %a0
	move.w 0x4de(%a0), %d0
	moveq #12,%d1
	cmp.w %d1, %d0
	blt.s L07290
	moveq #1,%d0
	move.l %d0, G.3f1e(%a5)
	bra.s L0729e
L07290:
	move.l #0x12f, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L0729e:
	move.l %a4, -(%a7)
	jsr JT.CScrollList..StartList(%a5)
	move.l %a4, -(%a7)
	jsr CBookmark..DisplayMarkList(%pc)
	moveq #0,%d0
	movea.l %a4, %a0
	move.l %d0, 0x4fc(%a0)
L072b2:
	lea.l G.3c76(%a5), %a0
	move.l %a0, G.3f1a(%a5)
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CBookmark..Close:			| 0x072c6
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x4fc(%a2)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x20(%a0), %a0
	jsr (%a0)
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
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CBookmark..ReadBookmark:			| 0x07338
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x4de(%a2)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	lea.l 0x36e(%a0), %a0
	move.l %a0, -(%a7)
	jsr JT.open(%a5)
	addq.w #0x8, %a7
	move.l %d0, 0x4d6(%a2)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L0736e
	jmp L073ee(%pc)
L0736e:
	moveq #10,%d0
	move.l %d0, %d3
	move.l %d3, -(%a7)
	movea.l %a3, %a2
	lea.l 0x514(%a2), %a2
	move.l %a2, -(%a7)
	movea.l %a3, %a0
	move.l 0x4d6(%a0), -(%a7)
	jsr JT.read(%a5)
	lea.l 0xc(%a7), %a7
	move.l %d3, %d1
	cmp.l %d1, %d0
	beq.s L0739e
	movea.l %a3, %a0
	move.l 0x4d6(%a0), -(%a7)
	jsr JT.close(%a5)
	addq.w #0x4, %a7
	bra.s L073ee
L0739e:
	movea.l %a3, %a2
	move.w 0x51a(%a2), %d0
	move.w %d0, 0x4de(%a2)
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, %d0
	mulu.w #0x3e, %d1
	swap %d0
	mulu.w #0x3e, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d1
	move.l %d1, %d3
	move.l %d3, -(%a7)
	move.l 0x4e0(%a2), -(%a7)
	move.l 0x4d6(%a2), -(%a7)
	jsr JT.read(%a5)
	lea.l 0xc(%a7), %a7
	move.l %d3, %d1
	cmp.l %d1, %d0
	beq.s L073e2
	pea.l G.3ed6(%a5)	| "Error reading NvramName"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L073e2:
	movea.l %a3, %a0
	move.l 0x4d6(%a0), -(%a7)
	jsr JT.close(%a5)
	addq.w #0x4, %a7
L073ee:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CBookmark..WriteBookmark:			| 0x073fa
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #3,%d0
	move.l %d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	lea.l 0x36e(%a0), %a0
	move.l %a0, -(%a7)
	jsr JT.open(%a5)
	addq.w #0x8, %a7
	movea.l %a3, %a0
	move.l %d0, 0x4d6(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L0742a
	jmp L074a8(%pc)
L0742a:
	movea.l %a3, %a2
	move.w 0x4de(%a2), %d0
	move.w %d0, 0x51a(%a2)
	moveq #10,%d0
	move.l %d0, %d3
	move.l %d3, -(%a7)
	lea.l 0x514(%a2), %a2
	move.l %a2, -(%a7)
	movea.l %a3, %a0
	move.l 0x4d6(%a0), -(%a7)
	jsr JT.write(%a5)
	lea.l 0xc(%a7), %a7
	move.l %d3, %d1
	cmp.l %d1, %d0
	beq.s L0745e
	pea.l G.3ebe(%a5)	| "Error writing to NvramName"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0745e:
	movea.l %a3, %a2
	move.w 0x4de(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	move.l %d0, %d3
	move.l %d3, -(%a7)
	move.l 0x4e0(%a2), -(%a7)
	move.l 0x4d6(%a2), -(%a7)
	jsr JT.write(%a5)
	lea.l 0xc(%a7), %a7
	move.l %d3, %d1
	cmp.l %d1, %d0
	beq.s L0749c
	pea.l G.3ebe(%a5)	| "Error writing to NvramName"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0749c:
	movea.l %a3, %a0
	move.l 0x4d6(%a0), -(%a7)
	jsr JT.close(%a5)
	addq.w #0x4, %a7
L074a8:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CBookmark..DoCommand:			| 0x074b4
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L074ec
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L074ec
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L074f2
	cmpi.l #0x11a, %d0
	beq.s L07508
	cmpi.l #0x119, %d0
	beq.s L07536
	bra.w L07588
L074ec:
	move.l %a3, -(%a7)
	jsr CBookmark..Close(%pc)
L074f2:
	move.l %d3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L07590
L07508:
	movea.l %a3, %a2
	lea.l 0x4fc(%a2), %a2
	move.l (%a2), %d0
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, (%a2)
	move.l #0x130, -(%a7)
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x20(%a0), %a0
	jsr (%a0)
	bra.s L07590
L07536:
	movea.l %a3, %a0
	tst.l 0x4fc(%a0)
	beq.s L0756a
	movea.l %a3, %a2
	lea.l 0x4fc(%a2), %a2
	move.l (%a2), %d0
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, (%a2)
	move.l #0x130, -(%a7)
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x20(%a0), %a0
	jsr (%a0)
L0756a:
	movea.l %a3, %a2
	lea.l 0x504(%a2), %a2
	move.l %a2, -(%a7)
	move.l %a3, -(%a7)
	jsr CBookmark..AddMark(%pc)
	move.l #0x12f, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L07590
L07588:
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CScrollList..DoCommand(%a5)
L07590:
	movea.l %a3, %a0
	tst.w 0x4de(%a0)
	beq.s L075a8
	move.l #0x130, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L075b6
L075a8:
	move.l #0x130, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L075b6:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CBookmark..AddMark:			| 0x075c2
	link.w %a6, #0xffbc
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	movea.l %a4, %a2
	move.l (%a2), %d0
	move.w %d0, -0x44(%a6)
	moveq #12,%d0
	move.l %d0, -(%a7)
	pea.l -0x42(%a6)
	addq.w #0x4, %a2
	move.l %a2, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l %a4, -(%a7)
	pea.l -0x36(%a6)
	move.l %a3, -(%a7)
	jsr CBookmark..GetName(%pc)
	movea.l %a3, %a0
	move.w 0x4de(%a0), %d0
	moveq #12,%d1
	cmp.w %d1, %d0
	blt.s L0767c
	moveq #1,%d0
	move.l %d0, %d5
L0760a:
	move.l %d5, %d3
	moveq #12,%d0
	cmp.l %d0, %d3
	bge.s L07658
	moveq #62,%d0
	move.l %d0, -(%a7)
	subq.l #0x1, %d3
	move.l %d3, %d0
	mulu.w #0x3e, %d3
	swap %d0
	mulu.w #0x3e, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a3, %a0
	move.l 0x4e0(%a0), %d4
	add.l %d4, %d3
	move.l %d3, -(%a7)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l %d4, %d0
	move.l %d0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	addq.l #0x1, %d5
	bra.s L0760a
L07658:
	moveq #62,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	movea.l 0x4e0(%a2), %a0
	lea.l 0x2aa(%a0), %a0
	move.l %a0, -(%a7)
	pea.l -0x44(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #12,%d0
	move.w %d0, 0x4de(%a2)
	bra.s L076b2
L0767c:
	moveq #62,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	lea.l 0x4de(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	add.l 0x4e0(%a0), %d0
	move.l %d0, -(%a7)
	pea.l -0x44(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	addq.w #0x1, (%a2)
L076b2:
	move.l %a3, -(%a7)
	jsr CBookmark..WriteBookmark(%pc)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a1
	movea.l 0x34(%a1), %a1
	jsr (%a1)
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0x222(%a0)
	clr.w %d0
	move.w %d0, 0x220(%a0)
	clr.w %d0
	move.w %d0, 0x22a(%a0)
	clr.w %d0
	move.w %d0, 0x228(%a0)
	moveq #0,%d0
	move.l %d0, 0x24c(%a0)
	movea.l 0x230(%a0), %a1
	move.w 0x4(%a1), %d0
	ext.l %d0
	move.l %d0, 0x250(%a0)
	move.w 0x24(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, %d5
	tst.l %d0
	bpl.s L07708
	moveq #0,%d0
	move.l %d0, %d5
L07708:
	move.l %d5, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CScrollList..ScrollToLine(%a5)
	move.l %a3, -(%a7)
	jsr JT.CText..ClearOffscreen(%a5)
	move.l %a3, -(%a7)
	jsr JT.CText..ClearPage(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CText..ResetLCT(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.w 0x2e(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr JT.CText..DrawPage(%a5)
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CBookmark..DoClick:			| 0x0774c
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0776c
	bra.s L0777a
L0776c:
	move.l 0x14(%a6), -(%a7)
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CScrollList..DoClick(%a5)
L0777a:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CBookmark..DisplayMarkList:			| 0x07788
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x24c(%a2)
	move.l %a2, -(%a7)
	jsr JT.CText..StartText(%a5)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CBookmark..ReadBlock:			| 0x077ae
	link.w %a6, #0xfedc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l %d4, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	movea.l %d0, %a4
	movea.l %d0, %a0
	moveq #62,%d1
	adda.l %d1, %a0
	move.l %a0, -0x20(%a6)
	clr.w %d1
	movea.l %d0, %a0
	move.w %d1, (%a0)
	clr.w %d1
	move.w %d1, 0x4(%a0)
	moveq #0,%d0
	move.l %d0, %d6
L077ee:
	movea.l %a3, %a0
	move.w 0x4de(%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	ble.w L0793e
	move.l -0x20(%a6), %d0
	move.l %a4, %d3
	sub.w %d3, %d0
	movea.l %d3, %a0
	move.w 0x4(%a0), %d1
	addq.w #0x1, 0x4(%a0)
	ext.l %d1
	asl.l #0x1, %d1
	moveq #12,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.w %d0, (%a0)
	move.l %d6, %d3
	move.l %d3, %d0
	mulu.w #0x3e, %d3
	swap %d0
	mulu.w #0x3e, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a3, %a2
	lea.l 0x4e0(%a2), %a2
	add.l (%a2), %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CBookmark..GetType(%pc)
	move.b %d0, -0xc(%a6)
	move.b #0x1, -0xb(%a6)
	clr.b -0xa(%a6)
	move.b #0xc, -0x9(%a6)
	moveq #16,%d0
	move.w %d0, -0x6(%a6)
	moveq #2,%d0
	move.w %d0, -0x8(%a6)
	clr.w %d0
	move.w %d0, -0x4(%a6)
	movea.l -0x20(%a6), %a0
	addq.l #0x1, -0x20(%a6)
	clr.b (%a0)
	movea.l -0x20(%a6), %a0
	addq.l #0x1, -0x20(%a6)
	move.b #0x1, (%a0)
	moveq #10,%d0
	move.l %d0, -(%a7)
	pea.l -0xc(%a6)
	move.l #0x88, -(%a7)
	move.l -0x20(%a6), -(%a7)
	jsr JT.StoreCommand(%a5)
	lea.l 0x10(%a7), %a7
	move.l %d0, -0x20(%a6)
	moveq #20,%d1
	move.w %d1, -0x2(%a6)
	moveq #2,%d1
	move.l %d1, -(%a7)
	pea.l -0x2(%a6)
	move.l #0x86, -(%a7)
	move.l %d0, -(%a7)
	jsr JT.StoreCommand(%a5)
	lea.l 0x10(%a7), %a7
	move.l %d0, -0x20(%a6)
	move.l %d6, %d1
	move.l %d1, %d2
	mulu.w #0x3e, %d1
	swap %d2
	mulu.w #0x3e, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l (%a2), %d1
	movea.l %d1, %a0
	moveq #14,%d1
	adda.l %d1, %a0
	move.l %a0, -0x124(%a6)
	movea.l %a3, %a1
	move.w 0x18(%a1), %d1
	ext.l %d1
	move.w 0x14(%a1), %d2
	ext.l %d2
	sub.l %d2, %d1
	moveq #-24,%d2
	add.l %d2, %d1
	move.l %d1, -(%a7)
	pea.l -0x120(%a6)
	move.l %a0, -(%a7)
	jsr JT.ReduceText(%a5)
	lea.l 0xc(%a7), %a7
	pea.l -0x120(%a6)
	move.l -0x20(%a6), -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	pea.l -0x120(%a6)
	jsr JT.strlen(%a5)
	addq.w #0x4, %a7
	add.l %d0, -0x20(%a6)
	movea.l -0x20(%a6), %a0
	addq.l #0x1, -0x20(%a6)
	clr.b (%a0)
	movea.l -0x20(%a6), %a0
	addq.l #0x1, -0x20(%a6)
	move.b #0x7f, (%a0)
	addq.l #0x1, %d6
	bra.w L077ee
L0793e:
	movea.l %a4, %a2
	move.w 0x4(%a2), %d0
	ext.l %d0
	movea.l %a3, %a0
	move.l %d0, 0x250(%a0)
	moveq #0,%d0
	move.l %d0, 0x6(%a2)
	moveq #1,%d0
	move.w %d0, 0x2(%a2)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CBookmark..ListSelection:			| 0x07966
	link.w %a6, #0xfd8c
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0x14(%a6), %d5
	movea.l %a4, %a0
	tst.l 0x4fc(%a0)
	beq.w L07aa2
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0799c
	move.l #0x57c, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L07e8a(%pc)
L0799c:
	move.l %d5, %d7
L0799e:
	movea.l %a4, %a2
	move.w 0x4de(%a2), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d7, %d3
	cmp.l %d3, %d0
	ble.s L079f2
	moveq #62,%d0
	move.l %d0, -(%a7)
	move.l %d3, %d0
	mulu.w #0x3e, %d3
	swap %d0
	mulu.w #0x3e, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	move.l 0x4e0(%a2), %d4
	add.l %d4, %d3
	move.l %d3, -(%a7)
	move.l %d7, %d0
	addq.l #0x1, %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l %d4, %d0
	move.l %d0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	addq.l #0x1, %d7
	bra.s L0799e
L079f2:
	movea.l %a4, %a2
	subq.w #0x1, 0x4de(%a2)
	move.l %a2, -(%a7)
	jsr CBookmark..WriteBookmark(%pc)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x34(%a0), %a0
	jsr (%a0)
	movea.l 0x230(%a2), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, 0x250(%a2)
	move.l 0x24c(%a2), %d1
	cmp.l %d0, %d1
	ble.s L07a3c
	clr.w %d0
	movea.l %a4, %a2
	move.w %d0, 0x222(%a2)
	clr.w %d0
	move.w %d0, 0x220(%a2)
	clr.w %d0
	move.w %d0, 0x22a(%a2)
	clr.w %d0
	move.w %d0, 0x228(%a2)
L07a3c:
	move.l %a4, -(%a7)
	jsr JT.CText..ClearOffscreen(%a5)
	move.l %a4, -(%a7)
	jsr JT.CText..ClearPage(%a5)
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
	movea.l %a4, %a0
	tst.w 0x4de(%a0)
	bne.s L07a84
	move.l #0x11a, -(%a7)
	move.l %a0, -(%a7)
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
L07a84:
	move.l G.3f1e(%a5), %d0
	beq.s L07a9e
	move.l #0x12f, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	moveq #0,%d0
	move.l %d0, G.3f1e(%a5)
L07a9e:
	jmp L07e8a(%pc)
L07aa2:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L07abe
	move.l #0x57b, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L07e8a(%pc)
L07abe:
	move.l %a4, -(%a7)
	jsr CBookmark..Close(%pc)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	add.l 0x4e0(%a0), %d0
	movea.l %d0, %a1
	move.w (%a1), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr CBookmark..GetType(%pc)
	moveq #7,%d1
	cmp.l %d1, %d0
	beq.s L07b24
	tst.l %d0
	beq.w L07bd8
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L07c56
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L07cd8
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L07d36
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L07d94
	moveq #6,%d1
	cmp.l %d1, %d0
	beq.w L07df2
	bra.w L07e76
L07b24:
	move.l %d5, %d3
	move.l %d3, %d0
	mulu.w #0x3e, %d3
	swap %d0
	mulu.w #0x3e, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	lea.l 0x4e0(%a2), %a2
	add.l (%a2), %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	ext.l %d0
	movea.l %a4, %a3
	lea.l 0x500(%a3), %a3
	movea.l (%a3), %a0
	move.l %d0, 0x4(%a0)
	pea.l -0x274(%a6)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l (%a2), %d0
	movea.l %d0, %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	move.l (%a3), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	moveq #54,%d0
	move.l %d0, -(%a7)
	pea.l -0x74(%a6)
	pea.l -0x274(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.w -0x40(%a6), %d0
	ext.l %d0
	move.l %d0, -0x3e(%a6)
	moveq #-1,%d0
	move.w %d0, -0x38(%a6)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l (%a2), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0x34(%a6)
	movea.l G.34c4(%a5), %a0
	move.l 0x3d2(%a0), -(%a7)
	pea.l -0x74(%a6)
	moveq #68,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.w L07e76
L07bd8:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3f6(%a0), %a0
	move.l 0xc(%a0), %d0
	movea.l %a4, %a2
	lea.l 0x500(%a2), %a2
	movea.l (%a2), %a0
	move.l %d0, 0x4(%a0)
	pea.l -0x274(%a6)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	add.l 0x4e0(%a0), %d0
	movea.l %d0, %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	moveq #-1,%d0
	move.w %d0, -0x174(%a6)
	clr.w %d0
	move.w %d0, -0x172(%a6)
	moveq #82,%d0
	move.l %d0, -(%a7)
	pea.l -0x170(%a6)
	pea.l -0x274(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	move.l 0x3f6(%a0), -(%a7)
	pea.l -0x174(%a6)
	moveq #86,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.w L07e76
L07c56:
	movea.l G.34c4(%a5), %a0
	movea.l 0x428(%a0), %a0
	move.l 0xc(%a0), %d0
	movea.l %a4, %a2
	lea.l 0x500(%a2), %a2
	movea.l (%a2), %a0
	move.l %d0, 0x4(%a0)
	pea.l -0x274(%a6)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	add.l 0x4e0(%a0), %d0
	movea.l %d0, %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	moveq #-1,%d0
	move.w %d0, -0x174(%a6)
	clr.w %d0
	move.w %d0, -0x172(%a6)
	move.l #0x82, -(%a7)
	pea.l -0x170(%a6)
	pea.l -0x274(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	move.l 0x428(%a0), -(%a7)
	pea.l -0x174(%a6)
	move.l #0x86, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.w L07e76
L07cd8:
	movea.l G.34c4(%a5), %a0
	movea.l 0x402(%a0), %a0
	move.l 0x14(%a0), %d0
	movea.l %a4, %a2
	lea.l 0x500(%a2), %a2
	movea.l (%a2), %a0
	move.l %d0, 0x4(%a0)
	pea.l -0x274(%a6)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	add.l 0x4e0(%a0), %d0
	movea.l %d0, %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	movea.l G.34c4(%a5), %a0
	move.l 0x402(%a0), -(%a7)
	pea.l -0x274(%a6)
	moveq #56,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.w L07e76
L07d36:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3fa(%a0), %a0
	move.l 0xc(%a0), %d0
	movea.l %a4, %a2
	lea.l 0x500(%a2), %a2
	movea.l (%a2), %a0
	move.l %d0, 0x4(%a0)
	pea.l -0x274(%a6)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	add.l 0x4e0(%a0), %d0
	movea.l %d0, %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	movea.l G.34c4(%a5), %a0
	move.l 0x3fa(%a0), -(%a7)
	pea.l -0x274(%a6)
	moveq #48,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.w L07e76
L07d94:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3fe(%a0), %a0
	move.l 0xc(%a0), %d0
	movea.l %a4, %a2
	lea.l 0x500(%a2), %a2
	movea.l (%a2), %a0
	move.l %d0, 0x4(%a0)
	pea.l -0x274(%a6)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	add.l 0x4e0(%a0), %d0
	movea.l %d0, %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	movea.l G.34c4(%a5), %a0
	move.l 0x3fe(%a0), -(%a7)
	pea.l -0x274(%a6)
	moveq #48,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	bra.w L07e76
L07df2:
	move.l %d5, %d3
	move.l %d3, %d0
	mulu.w #0x3e, %d3
	swap %d0
	mulu.w #0x3e, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	lea.l 0x4e0(%a2), %a2
	add.l (%a2), %d3
	movea.l %d3, %a0
	move.l 0x2(%a0), %d0
	move.l %d0, -0xc(%a6)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l (%a2), %d0
	movea.l %d0, %a0
	move.l 0x6(%a0), %d0
	move.l %d0, -0x8(%a6)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l (%a2), %d0
	movea.l %d0, %a0
	move.l 0xa(%a0), %d0
	move.l %d0, -0x4(%a6)
	moveq #-1,%d0
	move.l %d0, -0x10(%a6)
	movea.l G.34c4(%a5), %a0
	move.l 0x3ee(%a0), -(%a7)
	pea.l -0x30(%a6)
	moveq #48,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
L07e76:
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
L07e8a:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CBookmark..DoIdle:			| 0x07e98
	link.w %a6, #0xfffc
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	moveq #0,%d0
	move.l %d0, %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L07eb6
	jmp L07f74(%pc)
L07eb6:
	movea.l %a2, %a0
	tst.l 0x4fc(%a0)
	beq.s L07f26
	pea.l -0x4(%a6)
	jsr JT.GetPtr(%a5)
	addq.w #0x4, %a7
	movea.l %a2, %a0
	moveq #20,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.s L07f26
	movea.l G.3f1a(%a5), %a0
	lea.l G.3c4a(%a5), %a1
	cmpa.l %a1, %a0
	beq.s L07f22
	pea.l G.3c4a(%a5)
	clr.l -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	move.l G.3c26(%a5), -(%a7)
	move.l G.3c2a(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
	move.l G.3c22(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_col(%a5)
	addq.w #0x8, %a7
	lea.l G.3c4a(%a5), %a0
	move.l %a0, G.3f1a(%a5)
L07f22:
	moveq #1,%d0
	move.l %d0, %d3
L07f26:
	move.l %d3, %d0
	bne.s L07f6e
	movea.l G.3f1a(%a5), %a0
	lea.l G.3c76(%a5), %a1
	cmpa.l %a1, %a0
	beq.s L07f6e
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
	lea.l G.3c76(%a5), %a0
	move.l %a0, G.3f1a(%a5)
L07f6e:
	move.l %a2, -(%a7)
	jsr JT.CScrollList..DoIdle(%a5)
L07f74:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CBookmark..GetName:			| 0x07f80
	link.w %a6, #0xfef4
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l 0x10(%a6), %a0
	move.l (%a0), %d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ee(%a0), %a0
	movea.l 0x70(%a0), %a0
	move.l 0x4(%a0), %d1
	cmp.l %d1, %d0
	bne.s L07fb6
	pea.l G.3ea2(%a5)	| "ATLAS"
	move.l 0xc(%a6), -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	bra.s L07fee
L07fb6:
	movea.l 0x10(%a6), %a2
	move.l (%a2), %d0
	movea.l %a4, %a3
	lea.l 0x500(%a3), %a3
	movea.l (%a3), %a0
	move.l %d0, 0x4(%a0)
	pea.l -0x108(%a6)
	addq.w #0x4, %a2
	move.l %a2, -(%a7)
	move.l (%a3), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	move.l %d0, -0x8(%a6)
	move.l %d0, -(%a7)
	move.l 0xc(%a6), -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	movea.l 0xc(%a6), %a0
	clr.b 0x2f(%a0)
L07fee:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CBookmark..GetType:			| 0x07ffc
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	movea.l G.34c4(%a5), %a0
	movea.l 0x3f6(%a0), %a0
	move.l 0xc(%a0), %d0
	cmp.l %d4, %d0
	bne.s L08022
	moveq #0,%d0
	jmp L080ae(%pc)
L08022:
	movea.l G.34c4(%a5), %a2
	movea.l 0x3d2(%a2), %a0
	move.l 0x4fa(%a0), %d0
	move.l %d4, %d3
	cmp.l %d3, %d0
	beq.s L08040
	movea.l 0x3e2(%a2), %a0
	move.l 0x4ee(%a0), %d0
	cmp.l %d3, %d0
	bne.s L08044
L08040:
	moveq #7,%d0
	bra.s L080ae
L08044:
	movea.l G.34c4(%a5), %a0
	movea.l 0x428(%a0), %a0
	move.l 0xc(%a0), %d0
	cmp.l %d4, %d0
	bne.s L08058
	moveq #1,%d0
	bra.s L080ae
L08058:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3fa(%a0), %a0
	move.l 0xc(%a0), %d0
	cmp.l %d4, %d0
	bne.s L0806c
	moveq #3,%d0
	bra.s L080ae
L0806c:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3fe(%a0), %a0
	move.l 0xc(%a0), %d0
	cmp.l %d4, %d0
	bne.s L08080
	moveq #4,%d0
	bra.s L080ae
L08080:
	movea.l G.34c4(%a5), %a0
	movea.l 0x402(%a0), %a0
	move.l 0x14(%a0), %d0
	cmp.l %d4, %d0
	bne.s L08094
	moveq #2,%d0
	bra.s L080ae
L08094:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ee(%a0), %a0
	movea.l 0x70(%a0), %a0
	move.l 0x4(%a0), %d0
	cmp.l %d4, %d0
	bne.s L080ac
	moveq #6,%d0
	bra.s L080ae
L080ac:
	moveq #7,%d0
L080ae:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
