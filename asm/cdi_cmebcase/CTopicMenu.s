CTopicMenu..Initialize:			| 0x16f90
	link.w %a6, #0xfff4
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	pea.l G.3728(%a5)	| "TOPICTREE"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x2c2(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.s L16fdc
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a2, (%a0)
L16fdc:
	move.l -0xc(%a6), %d0
	movea.l %a3, %a2
	move.l %d0, 0x2c6(%a2)
	clr.l -(%a7)
	move.l 0x2c2(%a2), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	move.l %a4, 0x2ca(%a2)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CTopicMenu..Start:			| 0x17004
	link.w %a6, #0xffc4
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
	moveq #11,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #11,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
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
	move.l %d0, -0x3c(%a6)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l -0x3c(%a6), -(%a7)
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
	moveq #0,%d0
	move.l %d0, %d4
L17150:
	move.l %d4, %d3
	moveq #19,%d0
	cmp.l %d0, %d3
	bge.s L1718c
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	addi.l #0x190, %d3
	move.l %d3, -(%a7)
	move.l %d4, %d0
	addi.l #0x12a, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	addq.l #0x1, %d4
	bra.s L17150
L1718c:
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
	clr.l -(%a7)
	movea.l %a4, %a2
	lea.l 0x2c6(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	movea.l (%a2), %a0
	movea.l 0x8(%a0), %a0
	move.l 0x26(%a0), %d0
	move.l %d0, -0x38(%a6)
	clr.w %d0
	move.w %d0, -0x34(%a6)
	pea.l -0x30(%a6)
	pea.l -0x38(%a6)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	movea.l %a4, %a3
	lea.l 0x2c2(%a3), %a3
	move.l (%a3), -(%a7)
	movea.l (%a2), %a0
	movea.l 0x8(%a0), %a0
	move.l 0x3e(%a0), %d0
	move.w -0x4(%a6), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l (%a3), -(%a7)
	movea.l %a4, %a0
	move.l 0x2ca(%a0), -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	move.l #0x800, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	moveq #46,%d0
	move.l %d0, -(%a7)
	pea.l G.36e6(%a5)
	pea.l -0x30(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CTopicMenu..Close:			| 0x1725c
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

CTopicMenu..DoCommand:			| 0x172b2
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d4
	move.l %d4, %d0
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L172e0
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L172e0
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L172e6
	cmpi.l #0x12a, %d0
	beq.s L172fa
	bra.s L172fa
L172e0:
	move.l %a2, -(%a7)
	jsr CTopicMenu..Close(%pc)
L172e6:
	move.l %d4, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.s L1731c
L172fa:
	move.l %d4, %d3
	cmpi.l #0x12a, %d3
	blt.s L1731c
	cmpi.l #0x13d, %d3
	bge.s L1731c
	move.l %d4, %d0
	addi.l #0xfffffed6, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CTopicMenu..GotoSelection(%pc)
L1731c:
	movem.l (%a7)+, %d3-%d4/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CTopicMenu..GotoSelection:			| 0x17328
	link.w %a6, #0xfd80
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	movea.l %a3, %a0
	move.l 0x2ca(%a0), %d0
	move.l %d0, -0x64(%a6)
	move.w G.36bc(%a5), %d0
	ext.l %d0
	add.l %d0, %d3
L1734a:
	movea.l -0x64(%a6), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	cmp.l %d3, %d0
	ble.s L17374
	move.l %d3, %d0
	asl.l #0x1, %d0
	movea.l -0x64(%a6), %a2
	moveq #12,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	add.l -0x64(%a6), %d0
	movea.l %d0, %a4
	bra.s L17390
L17374:
	movea.l -0x64(%a6), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	sub.l %d0, %d3
	movea.l %a3, %a0
	movea.l 0x2ca(%a0), %a0
	lea.l 0x800(%a0), %a0
	move.l %a0, -0x64(%a6)
	bra.s L1734a
L17390:
	move.l %a4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l -0x264(%a6)
	pea.l -0x280(%a6)
	move.l %a3, -(%a7)
	jsr JT.CText..GetWord(%a5)
	cmpi.w #0x2, -0x280(%a6)
	beq.s L173b8
	cmpi.w #0x8a, -0x27e(%a6)
	beq.s L173b8
	jmp L1747e(%pc)
L173b8:
	moveq #46,%d0
	move.l %d0, -(%a7)
	pea.l -0x60(%a6)
	move.l -0x26a(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #0,%d0
	move.l %d0, %d5
L173d0:
	cmpi.l #0x1ff, %d5
	bcc.s L17424
	movea.l %a4, %a0
	tst.b (%a0)
	bne.s L17410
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
	bne.s L173fa
	bra.s L17424
L173fa:
	cmpi.l #0x7f, %d4
	bge.s L17404
	bra.s L173d0
L17404:
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	bra.s L173d0
L17410:
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	move.l %d5, %d1
	addq.l #0x1, %d5
	lea.l -0x264(%a6), %a0
	move.b %d0, (%a0, %d1.w)
	bra.s L173d0
L17424:
	move.l %d5, %d0
	addq.l #0x1, %d5
	lea.l -0x264(%a6), %a2
	clr.b (%a2, %d0.w)
	move.l %d5, %d0
	addq.l #0x1, %d5
	move.b #0x7f, (%a2, %d0.w)
	move.l %d5, -(%a7)
	pea.l -0x32(%a6)
	pea.l -0x264(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l %a3, -(%a7)
	jsr CTopicMenu..Close(%pc)
	movea.l G.34c4(%a5), %a0
	move.l 0x3ea(%a0), -(%a7)
	pea.l -0x60(%a6)
	moveq #94,%d0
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
L1747e:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
