CAtlasMap..Draw:			| 0x1a0ae
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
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
	moveq #2,%d0
	move.w %d0, -(%a7)
	moveq #16,%d0
	move.w %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CAtlasMap..DrawVectors(%pc)
	move.l %a2, -(%a7)
	jsr CAtlasMap..LabProjectAndFill(%pc)
	moveq #3,%d0
	move.w %d0, -(%a7)
	moveq #23,%d0
	move.w %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CAtlasMap..DrawVectors(%pc)
	moveq #5,%d0
	move.w %d0, -(%a7)
	moveq #22,%d0
	move.w %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CAtlasMap..DrawVectors(%pc)
	moveq #4,%d0
	move.w %d0, -(%a7)
	moveq #21,%d0
	move.w %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CAtlasMap..DrawVectors(%pc)
	move.l %a2, -(%a7)
	jsr CAtlasMap..DrawLabels(%pc)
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
	moveq #1,%d0
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CAtlasMap..DrawVectors:			| 0x1a168
	link.w %a6, #0xffec
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.w 0xc(%a6), %d4
	move.w 0xe(%a6), %d5
	moveq #0,%d0
	move.l %d0, %d7
	moveq #0,%d0
	move.l %d0, -0x14(%a6)
	move.w %d5, %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l %a4, %a0
	lea.l 0xa8(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	tst.l (%a0)
	beq.s L1a1a0
	moveq #1,%d0
	jmp L1a3e2(%pc)
L1a1a0:
	move.w %d5, %d3
	ext.l %d3
	move.l %d3, -0x10(%a6)
	move.l %d3, %d0
	mulu.w #0xa, %d3
	swap %d0
	mulu.w #0xa, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	lea.l G.3402(%a5), %a2
	move.w (%a2, %d3.w), %d0
	movea.l %a4, %a3
	move.w 0x1e(%a3), %d1
	cmp.w %d1, %d0
	bgt.w L1a298
	move.w 0x1e(%a3), %d0
	move.l -0x10(%a6), %d1
	move.l %d1, %d2
	mulu.w #0xa, %d1
	swap %d2
	mulu.w #0xa, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w 0x2(%a0), %d1
	cmp.w %d1, %d0
	bgt.w L1a298
	move.w %d5, %d3
	ext.l %d3
	move.l %d3, -0xc(%a6)
	move.l %d3, %d0
	mulu.w #0xa, %d3
	swap %d0
	mulu.w #0xa, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	lea.l G.3402(%a5), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w 0x2(%a0), %d0
	ext.l %d0
	movea.l %a4, %a0
	move.w 0x1e(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l -0xc(%a6), %d1
	move.l %d1, %d2
	mulu.w #0xa, %d1
	swap %d2
	mulu.w #0xa, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w 0x8(%a0), %d1
	ext.l %d1
	jsr JT.ULMULT(%a5)
	move.l -0xc(%a6), %d1
	move.l %d1, %d2
	mulu.w #0xa, %d1
	swap %d2
	mulu.w #0xa, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w 0x2(%a0), %d1
	ext.l %d1
	move.l -0xc(%a6), %d2
	move.l %d2, %d3
	mulu.w #0xa, %d2
	swap %d3
	mulu.w #0xa, %d3
	swap %d3
	clr.w %d3
	add.l %d3, %d2
	move.w (%a2, %d2.w), %d2
	ext.l %d2
	sub.l %d2, %d1
	jsr JT.LDIVT(%a5)
	move.w %d0, %d6
	moveq #1,%d0
	move.l %d0, %d7
	bra.w L1a394
L1a298:
	move.w %d5, %d3
	ext.l %d3
	move.l %d3, -0x8(%a6)
	move.l %d3, %d0
	mulu.w #0xa, %d3
	swap %d0
	mulu.w #0xa, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	lea.l G.3402(%a5), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w 0x2(%a0), %d0
	movea.l %a4, %a3
	move.w 0x1e(%a3), %d1
	cmp.w %d1, %d0
	bgt.w L1a3c6
	move.w 0x1e(%a3), %d0
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0xa, %d1
	swap %d2
	mulu.w #0xa, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w 0x4(%a0), %d1
	cmp.w %d1, %d0
	bgt.w L1a3c6
	move.w %d5, %d3
	ext.l %d3
	move.l %d3, -0x4(%a6)
	move.l %d3, %d0
	mulu.w #0xa, %d3
	swap %d0
	mulu.w #0xa, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	lea.l G.3402(%a5), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	movea.l %a4, %a0
	move.w 0x1e(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l -0x4(%a6), %d1
	move.l %d1, %d2
	mulu.w #0xa, %d1
	swap %d2
	mulu.w #0xa, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w 0x6(%a0), %d1
	ext.l %d1
	jsr JT.ULMULT(%a5)
	move.l -0x4(%a6), %d1
	move.l %d1, %d2
	mulu.w #0xa, %d1
	swap %d2
	mulu.w #0xa, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w 0x4(%a0), %d1
	ext.l %d1
	move.l -0x4(%a6), %d2
	move.l %d2, %d3
	mulu.w #0xa, %d2
	swap %d3
	mulu.w #0xa, %d3
	swap %d3
	clr.w %d3
	add.l %d3, %d2
	add.l %a2, %d2
	movea.l %d2, %a0
	move.w 0x2(%a0), %d2
	ext.l %d2
	sub.l %d2, %d1
	jsr JT.LDIVT(%a5)
	move.w %d0, %d6
	moveq #0,%d0
	move.l %d0, %d7
L1a394:
	movea.l %a4, %a2
	move.w %d4, 0x1608(%a2)
	move.w %d5, %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #116,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	move.w %d6, -(%a7)
	move.l %d7, -(%a7)
	move.l %a4, -(%a7)
	jsr CAtlasMap..ScanData(%pc)
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, -0x14(%a6)
	tst.l %d0
	beq.s L1a3c6
	moveq #0,%d0
	bra.s L1a3e2
L1a3c6:
	clr.w %d0
	movea.l %a4, %a2
	move.w %d0, 0xd0(%a2)
	moveq #1,%d0
	move.w %d5, %d1
	ext.l %d1
	asl.l #0x2, %d1
	lea.l 0xa8(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	moveq #1,%d0
L1a3e2:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CAtlasMap..ScanData:			| 0x1a3ee
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.w 0x10(%a6), %d4
	movea.l 0x12(%a6), %a4
L1a406:
	movea.l %a3, %a0
	move.w 0xd0(%a0), %d0
	movea.l %a4, %a0
	move.w 0x1a(%a0), %d1
	cmp.w %d1, %d0
	bge.s L1a458
	movea.l %a3, %a2
	move.w 0xd0(%a2), -(%a7)
	moveq #50,%d0
	adda.l %d0, %a2
	addq.w #0x8, %a2
	move.l -(%a2), -(%a7)
	move.l -(%a2), -(%a7)
	move.l %a4, -(%a7)
	jsr CMapData..Overlap(%pc)
	tst.l %d0
	beq.s L1a450
	movea.l %a3, %a2
	lea.l 0xc4(%a2), %a2
	move.l %a2, -(%a7)
	move.l %a4, -(%a7)
	movea.l %a3, %a0
	move.w 0xd0(%a0), -(%a7)
	move.l %d3, -(%a7)
	move.l %a0, -(%a7)
	jsr CAtlasMap..SetDataLine(%pc)
	move.w %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..DrawDataLine(%pc)
L1a450:
	movea.l %a3, %a0
	addq.w #0x1, 0xd0(%a0)
	bra.s L1a406
L1a458:
	movea.l %a3, %a0
	move.w 0xd0(%a0), %d0
	movea.l %a4, %a0
	move.w 0x1a(%a0), %d1
	cmp.w %d1, %d0
	bne.s L1a46c
	moveq #1,%d0
	bra.s L1a46e
L1a46c:
	moveq #0,%d0
L1a46e:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xe(%a7), %a7
	jmp (%a0)

CAtlasMap..DrawDataLine:			| 0x1a47c
	link.w %a6, #0xffd8
	movem.l %d3-%d7/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.w 0xc(%a6), %d3
	moveq #1,%d0
	move.l %d0, -0x4(%a6)
	movea.l %a3, %a2
	lea.l 0xc8(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	move.w %d0, %d6
	addq.l #0x2, (%a2)
	cmpi.w #0x7fff, %d0
	bne.s L1a4ae
	jmp L1a680(%pc)
L1a4ae:
	movea.l %a3, %a2
	lea.l 0xc8(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	move.w %d0, %d7
	addq.l #0x2, (%a2)
	pea.l -0x24(%a6)
	move.w %d0, -(%a7)
	move.w %d6, -(%a7)
	movea.l %a3, %a0
	move.w 0x3c(%a0), -(%a7)
	jsr IDataPoint(%pc)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	move.l 0x14(%a0), -(%a7)
	moveq #58,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	pea.l -0x24(%a6)
	jsr JT.AsmProject(%a5)
	lea.l 0x10(%a7), %a7
	move.l -0xc(%a6), %d0
	beq.s L1a50a
	move.l -0x10(%a6), %d0
	move.l %d0, -0x8(%a6)
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..MoveTo(%pc)
	moveq #0,%d0
	move.l %d0, -0x4(%a6)
L1a50a:
	movea.l %a3, %a0
	move.w 0xce(%a0), %d0
	move.w %d0, -0x28(%a6)
	moveq #1,%d0
	move.w %d0, %d4
L1a518:
	move.w %d4, %d0
	cmp.w -0x28(%a6), %d0
	bge.w L1a680
	cmpi.w #0x0, %d3
	ble.s L1a56e
	move.w %d4, %d0
	ext.l %d0
	move.w %d3, %d1
	ext.l %d1
	add.l %d1, %d0
	move.w -0x28(%a6), %d1
	ext.l %d1
	subq.l #0x1, %d1
	cmp.l %d1, %d0
	bgt.s L1a56e
	moveq #1,%d0
	move.w %d0, %d5
L1a542:
	move.w %d5, %d0
	cmp.w %d3, %d0
	bgt.s L1a56a
	movea.l %a3, %a2
	lea.l 0xc8(%a2), %a2
	movea.l (%a2), %a0
	addq.l #0x1, (%a2)
	move.b (%a0), %d0
	ext.w %d0
	add.w %d0, -0x22(%a6)
	movea.l (%a2), %a0
	addq.l #0x1, (%a2)
	move.b (%a0), %d0
	ext.w %d0
	add.w %d0, -0x24(%a6)
	addq.w #0x1, %d5
	bra.s L1a542
L1a56a:
	move.w %d3, %d0
	add.w %d0, %d4
L1a56e:
	movea.l %a3, %a2
	lea.l 0xc8(%a2), %a2
	movea.l (%a2), %a0
	addq.l #0x1, (%a2)
	move.b (%a0), %d0
	ext.w %d0
	move.w %d0, %d6
	movea.l (%a2), %a0
	addq.l #0x1, (%a2)
	move.b (%a0), %d1
	ext.w %d1
	move.w %d1, %d7
	pea.l -0x24(%a6)
	move.w -0x24(%a6), %d2
	add.w %d1, %d2
	move.w %d2, -(%a7)
	move.w -0x22(%a6), %d1
	add.w %d0, %d1
	move.w %d1, -(%a7)
	movea.l %a3, %a0
	move.w 0x3c(%a0), -(%a7)
	jsr IDataPoint(%pc)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	move.l 0x14(%a0), -(%a7)
	moveq #58,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	pea.l -0x24(%a6)
	jsr JT.AsmProject(%a5)
	lea.l 0x10(%a7), %a7
	move.l -0xc(%a6), %d0
	beq.s L1a62c
	move.l -0x4(%a6), %d0
	beq.s L1a5e8
	move.l -0x10(%a6), -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..MoveTo(%pc)
	move.l -0x10(%a6), -0x8(%a6)
	moveq #0,%d0
	move.l %d0, -0x4(%a6)
	bra.w L1a67a
L1a5e8:
	movea.l %a3, %a2
	move.w 0x1608(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0xe(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x10(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x1606(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	lea.l 0x1604(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	movea.l 0x1600(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.DrawCLine(%a5)
	lea.l 0x18(%a7), %a7
	move.l -0x10(%a6), (%a2)
	bra.s L1a67a
L1a62c:
	move.l -0x4(%a6), %d0
	bne.s L1a67a
	movea.l %a3, %a2
	move.w 0x1608(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x6(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x8(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x1606(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	lea.l 0x1604(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	movea.l 0x1600(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.DrawCLine(%a5)
	lea.l 0x18(%a7), %a7
	move.l -0x8(%a6), (%a2)
	moveq #1,%d0
	move.l %d0, -0x4(%a6)
L1a67a:
	addq.w #0x1, %d4
	bra.w L1a518
L1a680:
	movem.l (%a7)+, %d3-%d7/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x6, %a7
	jmp (%a0)

CAtlasMap..MoveTo:			| 0x1a68c
	link.w %a6, #0x0
	move.l %d3, -(%a7)
	cmpi.w #0x0, 0xc(%a6)
	bpl.s L1a6a6
	clr.w %d0
	movea.l 0x8(%a6), %a0
	move.w %d0, 0x1604(%a0)
	bra.s L1a6c6
L1a6a6:
	move.w 0xc(%a6), %d0
	move.w #0x138, %d3
	cmp.w %d3, %d0
	ble.s L1a6bc
	movea.l 0x8(%a6), %a0
	move.w %d3, 0x1604(%a0)
	bra.s L1a6c6
L1a6bc:
	movea.l 0x8(%a6), %a0
	move.w 0xc(%a6), 0x1604(%a0)
L1a6c6:
	cmpi.w #0x0, 0xe(%a6)
	bpl.s L1a6da
	clr.w %d0
	movea.l 0x8(%a6), %a0
	move.w %d0, 0x1606(%a0)
	bra.s L1a6fa
L1a6da:
	move.w 0xe(%a6), %d0
	move.w #0x92, %d3
	cmp.w %d3, %d0
	ble.s L1a6f0
	movea.l 0x8(%a6), %a0
	move.w %d3, 0x1606(%a0)
	bra.s L1a6fa
L1a6f0:
	movea.l 0x8(%a6), %a0
	move.w 0xe(%a6), 0x1606(%a0)
L1a6fa:
	move.l (%a7)+, %d3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CAtlasMap..ZoomToLevel:			| 0x1a704
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.w 0xc(%a6), %d4
	clr.w %d0
	move.w %d0, %d5
L1a718:
	move.w %d5, %d3
	moveq #7,%d0
	cmp.w %d0, %d3
	bgt.s L1a73c
	move.w %d3, %d0
	ext.l %d0
	asl.l #0x1, %d0
	lea.l G.33c6(%a5), %a0
	move.w (%a0, %d0.w), %d0
	cmp.w %d4, %d0
	blt.s L1a738
	move.w %d3, %d0
	addq.w #0x1, %d0
	bra.s L1a73e
L1a738:
	addq.w #0x1, %d5
	bra.s L1a718
L1a73c:
	moveq #7,%d0
L1a73e:
	movem.l (%a7)+, %d3-%d5/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x6, %a7
	jmp (%a0)

CAtlasMap..UserInterrupt:			| 0x1a74a
	link.w %a6, #0xffec
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	moveq #0,%d0
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CAtlasMap..ILabData:			| 0x1a760
	link.w %a6, #0xfffc
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l 0xc(%a6), %a2
	move.l 0xc(%a2), %d0
	movea.l 0x10(%a6), %a3
	move.l %d0, 0xc(%a3)
	move.l 0x1c(%a2), %d0
	move.l %d0, 0x8(%a3)
	movea.l 0xd4(%a2), %a0
	adda.l 0xc(%a2), %a0
	suba.l 0xdc(%a2), %a0
	move.l %a0, -0x4(%a6)
	move.l %a0, 0x4(%a3)
	movea.l 0xd0(%a2), %a0
	adda.l 0x1c(%a2), %a0
	suba.l 0xd8(%a2), %a0
	move.l %a0, (%a3)
	move.l 0x10(%a2), %d0
	moveq #62,%d1
	jsr JT.ULDIVT(%a5)
	move.w %d0, 0x10(%a3)
	moveq #1,%d0
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CAtlasMap..SetDataLine:			| 0x1a7c4
	link.w %a6, #0xfff8
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d3
	move.w 0x10(%a6), %d4
	movea.l 0x12(%a6), %a0
	move.w 0x18(%a0), %d0
	ext.l %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L1a7f0
	tst.l %d0
	beq.s L1a84e
	bra.w L1a8d2
L1a7f0:
	movea.l 0x12(%a6), %a2
	move.l 0x8(%a2), %d0
	move.l %d0, -0x8(%a6)
	move.w %d4, %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0xe, %d0
	swap %d1
	mulu.w #0xe, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l %d0, -0x8(%a6)
	movea.l -0x8(%a6), %a0
	move.b 0x4(%a0), %d0
	ext.w %d0
	movea.l 0x16(%a6), %a3
	move.w %d0, 0xa(%a3)
	addq.w #0x1, %d0
	asl.w #0x1, %d0
	move.w %d0, 0x8(%a3)
	move.l (%a0), %d0
	add.l 0xc(%a2), %d0
	move.l %d0, -(%a7)
	move.w 0x8(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr CMapDataFile..Get(%pc)
	move.l %d0, 0x4(%a3)
	bra.w L1a8d2
L1a84e:
	movea.l 0x12(%a6), %a0
	move.l 0x8(%a0), %d0
	move.l %d0, -0x4(%a6)
	move.w %d4, %d0
	ext.l %d0
	asl.l #0x4, %d0
	add.l %d0, -0x4(%a6)
	move.l %d3, %d0
	beq.s L1a898
	movea.l -0x4(%a6), %a2
	move.b 0x6(%a2), %d0
	ext.w %d0
	movea.l 0x16(%a6), %a3
	move.w %d0, 0xa(%a3)
	addq.w #0x1, %d0
	asl.w #0x1, %d0
	move.w %d0, 0x8(%a3)
	movea.l 0x12(%a6), %a0
	movea.l 0x4(%a0), %a0
	move.w (%a2), %d1
	moveq #0,%d0
	move.w %d1, %d0
	adda.l %d0, %a0
	move.l %a0, 0x4(%a3)
	bra.s L1a8d2
L1a898:
	movea.l -0x4(%a6), %a2
	move.b 0x7(%a2), %d0
	ext.w %d0
	movea.l 0x16(%a6), %a3
	move.w %d0, 0xa(%a3)
	addq.w #0x1, %d0
	asl.w #0x1, %d0
	move.w %d0, 0x8(%a3)
	move.l 0x2(%a2), %d0
	movea.l 0x12(%a6), %a2
	add.l 0xc(%a2), %d0
	move.l %d0, -(%a7)
	move.w 0x8(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr CMapDataFile..Get(%pc)
	move.l %d0, 0x4(%a3)
L1a8d2:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x12(%a7), %a7
	jmp (%a0)

CAtlasMap..PointDistance:			| 0x1a8e0
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2, -(%a7)
	move.w 0xc(%a6), %d0
	ext.l %d0
	move.w 0x10(%a6), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, %d3
	asr.l #0x5, %d0
	move.l %d3, %d1
	asr.l #0x1, %d1
	move.l %d3, %d2
	asr.l #0x2, %d2
	add.l %d2, %d1
	add.l %d1, %d0
	move.l %d0, %d3
	move.w 0xe(%a6), %d1
	ext.l %d1
	move.w 0x12(%a6), %d2
	ext.l %d2
	sub.l %d2, %d1
	move.l %d1, %d4
	move.l %d0, %d1
	jsr JT.ULMULT(%a5)
	movea.l %d0, %a2
	move.l %d4, %d0
	move.l %d0, %d1
	jsr JT.ULMULT(%a5)
	move.l %d0, %d1
	move.l %a2, %d0
	add.l %d1, %d0
	movem.l (%a7)+, %d3-%d4/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CAtlasMap..OneStepCloser:			| 0x1a93c
	link.w %a6, #0xffe0
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	clr.w %d0
	move.w %d0, %d4
L1a94c:
	cmpi.w #0x7, %d4
	bgt.w L1aa20
	pea.l -0x20(%a6)
	movea.l 0x14(%a6), %a0
	move.w (%a0), %d3
	ext.l %d3
	move.l %d3, -0x4(%a6)
	asl.l #0x2, %d3
	lea.l G.33b8(%a5), %a2
	move.w (%a2, %d3.w), %d0
	movea.l 0x18(%a6), %a0
	move.w (%a0), %d3
	muls.w %d3, %d0
	movea.l 0x10(%a6), %a3
	add.w (%a3), %d0
	move.w %d0, -(%a7)
	move.l -0x4(%a6), %d0
	asl.l #0x2, %d0
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
	muls.w %d3, %d0
	add.w 0x2(%a3), %d0
	move.w %d0, -(%a7)
	movea.l %a4, %a2
	move.w 0x3c(%a2), -(%a7)
	jsr IDataPoint(%pc)
	move.l 0x10(%a2), -(%a7)
	move.l 0x14(%a2), -(%a7)
	moveq #58,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	pea.l -0x20(%a6)
	jsr JT.AsmProject(%a5)
	lea.l 0x10(%a7), %a7
	move.l -0x8(%a6), %d0
	beq.s L1aa0c
	move.l -0xc(%a6), -(%a7)
	movea.l 0x10(%a6), %a0
	move.l 0x14(%a0), -(%a7)
	move.l %a4, -(%a7)
	jsr CAtlasMap..PointDistance(%pc)
	move.l %d0, %d5
	movea.l 0xc(%a6), %a0
	move.l (%a0), %d1
	cmp.l %d0, %d1
	ble.s L1aa0c
	movea.l 0xc(%a6), %a0
	move.l %d5, (%a0)
	movea.l 0x10(%a6), %a2
	move.w -0x20(%a6), (%a2)
	move.l -0x1c(%a6), 0x4(%a2)
	move.l -0x18(%a6), 0x8(%a2)
	move.w -0x1e(%a6), 0x2(%a2)
	move.l -0x14(%a6), 0xc(%a2)
	move.l -0x10(%a6), 0x10(%a2)
	moveq #1,%d0
	bra.s L1aa2c
L1aa0c:
	movea.l 0x14(%a6), %a2
	move.w (%a2), %d0
	addq.w #0x1, %d0
	moveq #7,%d1
	and.w %d1, %d0
	move.w %d0, (%a2)
	addq.w #0x1, %d4
	bra.w L1a94c
L1aa20:
	movea.l 0x18(%a6), %a0
	move.w (%a0), %d0
	asr.w #0x1, %d0
	move.w %d0, (%a0)
	moveq #0,%d0
L1aa2c:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CAtlasMap..Walk:			| 0x1aa3a
	link.w %a6, #0xfffc
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.w 0xc(%a6), %d3
	clr.w %d0
	move.w %d0, %d4
	movea.l 0x16(%a6), %a2
	move.w (%a2), %d0
	movea.l 0x12(%a6), %a3
	move.w %d0, (%a3)
	move.l 0x4(%a2), %d0
	move.l %d0, 0x4(%a3)
	move.l 0x8(%a2), %d0
	move.l %d0, 0x8(%a3)
	move.w 0x2(%a2), %d0
	move.w %d0, 0x2(%a3)
	move.l 0xc(%a2), %d0
	move.l %d0, 0xc(%a3)
	move.l 0x10(%a2), %d0
	move.l %d0, 0x10(%a3)
	move.l 0x14(%a3), -(%a7)
	move.l 0x14(%a2), -(%a7)
	move.l %a4, -(%a7)
	jsr CAtlasMap..PointDistance(%pc)
	movea.l 0xe(%a6), %a0
	move.l %d0, (%a0)
	move.w %d3, -0x2(%a6)
	move.w #0x800, -0x4(%a6)
L1aaa0:
	movea.l 0xe(%a6), %a0
	tst.l (%a0)
	beq.s L1aad6
	move.w -0x4(%a6), %d0
	beq.s L1aad6
	clr.w %d0
	move.w %d0, %d4
L1aab2:
	movea.l 0xe(%a6), %a2
	tst.l (%a2)
	beq.s L1aaa0
	pea.l -0x4(%a6)
	pea.l -0x2(%a6)
	move.l 0x12(%a6), -(%a7)
	move.l %a2, -(%a7)
	move.l %a4, -(%a7)
	jsr CAtlasMap..OneStepCloser(%pc)
	tst.l %d0
	beq.s L1aaa0
	addq.w #0x1, %d4
	bra.s L1aab2
L1aad6:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x12(%a7), %a7
	jmp (%a0)

CAtlasMap..HiliteLabel:			| 0x1aae4
	link.w %a6, #0xfff8
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l 0x12(%a6), %a2
	move.w (%a2), %d3
	move.w %d3, %d0
	ext.l %d0
	move.l %d0, %d4
	movea.l %a4, %a3
	lea.l 0x1600(%a3), %a3
	movea.l (%a3), %a0
	movea.l 0xc(%a0), %a0
	add.w 0x12(%a0), %d3
	subq.w #0x2, %d3
	move.w %d3, -0x8(%a6)
	move.w 0x4(%a2), %d0
	movea.l (%a3), %a0
	movea.l 0xc(%a0), %a0
	add.w 0x12(%a0), %d0
	addq.w #0x2, %d0
	move.w %d0, -0x4(%a6)
	move.w 0x2(%a2), %d0
	movea.l (%a3), %a0
	movea.l 0xc(%a0), %a0
	add.w 0x14(%a0), %d0
	move.w %d0, -0x6(%a6)
	move.w 0x6(%a2), %d0
	movea.l (%a3), %a0
	movea.l 0xc(%a0), %a0
	add.w 0x14(%a0), %d0
	move.w %d0, -0x2(%a6)
	cmpi.b #0x1, 0xc(%a6)
	bne.s L1abaa
	movea.l %a4, %a2
	lea.l 0x1600(%a2), %a2
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l 0x12(%a6), %a3
	move.w (%a3), %d3
	ext.l %d3
	move.l %d3, -(%a7)
	move.w 0x2(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x4(%a3), %d0
	ext.l %d0
	sub.l %d3, %d0
	addq.l #0x4, %d0
	move.l %d0, -(%a7)
	move.w 0x6(%a3), %d0
	ext.l %d0
	move.w 0x2(%a3), %d1
	ext.l %d1
	sub.l %d1, %d0
	addq.l #0x4, %d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CAtlasMap..SaveArea(%a5)
	moveq #70,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpFrame(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L1abea
L1abaa:
	movea.l %a4, %a2
	movea.l 0x1600(%a2), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l 0x12(%a6), %a3
	move.w (%a3), %d3
	ext.l %d3
	move.l %d3, -(%a7)
	move.w 0x2(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x4(%a3), %d0
	ext.l %d0
	sub.l %d3, %d0
	addq.l #0x4, %d0
	move.l %d0, -(%a7)
	move.w 0x6(%a3), %d0
	ext.l %d0
	move.w 0x2(%a3), %d1
	ext.l %d1
	sub.l %d1, %d0
	addq.l #0x4, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CAtlasMap..RestoreSavedArea(%a5)
L1abea:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xe(%a7), %a7
	jmp (%a0)

CAtlasMap..XYToLatLon:			| 0x1abf8
	link.w %a6, #0xffc0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x24(%a6), %d3
	move.l 0x28(%a6), %d4
	lea.l -0x40(%a6), %a0
	move.l %a0, -0x24(%a6)
	moveq #-1,%d0
	move.w %d0, %d7
	move.l 0x18(%a6), -0x4(%a6)
	move.w %d4, %d0
	movea.l %a3, %a2
	lea.l 0x1600(%a2), %a2
	movea.l (%a2), %a1
	movea.l 0xc(%a1), %a1
	sub.w 0x12(%a1), %d0
	move.w %d0, 0x14(%a0)
	move.w %d3, %d0
	movea.l (%a2), %a1
	movea.l 0xc(%a1), %a1
	sub.w 0x14(%a1), %d0
	move.w %d0, 0x16(%a0)
	movea.l %a3, %a1
	tst.l 0x5a(%a1)
	beq.s L1ac6c
	move.l 0x14(%a0), -(%a7)
	move.l 0x4e(%a1), -(%a7)
	move.l %a1, -(%a7)
	jsr CAtlasMap..PointDistance(%pc)
	movea.l %a3, %a0
	move.l 0x18(%a0), %d1
	cmp.l %d1, %d0
	blt.s L1ac6c
	moveq #0,%d0
	bra.s L1ac6e
L1ac6c:
	moveq #1,%d0
L1ac6e:
	movea.l -0x24(%a6), %a0
	move.l %d0, 0x18(%a0)
	move.l 0x14(%a0), %d0
	move.l %d0, -0x14(%a6)
	tst.l 0x18(%a0)
	beq.s L1acc2
	movea.l %a3, %a2
	moveq #58,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.l -0x24(%a6), -(%a7)
	pea.l -0x20(%a6)
	moveq #2,%d0
	move.w %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..Walk(%pc)
	move.l -0x24(%a6), -(%a7)
	jsr FixLatLon(%pc)
	addq.w #0x4, %a7
	movea.l -0x24(%a6), %a0
	move.w (%a0), %d0
	ext.l %d0
	movea.l 0x20(%a6), %a1
	move.l %d0, (%a1)
	move.w 0x2(%a0), %d0
	ext.l %d0
	movea.l 0x1c(%a6), %a0
	move.l %d0, (%a0)
L1acc2:
	move.l 0x14(%a6), %d0
	bne.s L1acd8
	movea.l -0x24(%a6), %a0
	tst.l 0x18(%a0)
	bne.s L1acd8
	moveq #-2,%d0
	jmp L1add6(%pc)
L1acd8:
	clr.w %d0
	move.w %d0, %d6
	movea.l %a3, %a0
	lea.l 0xd2(%a0), %a0
	move.l %a0, -0x18(%a6)
	clr.w %d0
	move.w %d0, %d5
L1acea:
	movea.l %a3, %a0
	move.w 0x12d2(%a0), %d0
	cmp.w %d5, %d0
	ble.w L1adbe
	movea.l -0x18(%a6), %a2
	tst.w 0x10(%a2)
	beq.w L1adb2
	addq.w #0x4, %a2
	move.l %a2, -(%a7)
	move.l -0x14(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.w L1adb2
	movea.l -0x18(%a6), %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a2
	add.l 0x94(%a2), %d0
	move.l %d0, -0x1c(%a6)
	move.w %d5, 0x12d4(%a2)
	movea.l %d0, %a0
	move.w 0x38(%a0), %d1
	ext.l %d1
	movea.l 0x20(%a6), %a1
	move.l %d1, (%a1)
	move.w 0x3a(%a0), %d0
	ext.l %d0
	movea.l 0x1c(%a6), %a0
	move.l %d0, (%a0)
	move.l 0x14(%a6), %d0
	beq.s L1ad68
	movea.l 0x14(%a6), %a0
	move.l -0x1c(%a6), (%a0)
L1ad68:
	move.w %d5, %d7
	movea.l %a3, %a0
	movea.l 0x90(%a0), %a0
	movea.l -0x1c(%a6), %a1
	move.w 0x36(%a1), %d1
	moveq #0,%d0
	move.w %d1, %d0
	adda.l %d0, %a0
	move.l %a0, -0x8(%a6)
	addq.l #0x1, -0x8(%a6)
	move.b (%a0), %d0
	ext.w %d0
	move.w %d0, %d6
L1ad8c:
	move.w %d6, %d0
	subq.w #0x1, %d6
	tst.w %d0
	ble.s L1adaa
	movea.l -0x8(%a6), %a0
	addq.l #0x1, -0x8(%a6)
	move.b (%a0), %d0
	movea.l 0x18(%a6), %a0
	addq.l #0x1, 0x18(%a6)
	move.b %d0, (%a0)
	bra.s L1ad8c
L1adaa:
	movea.l 0x18(%a6), %a0
	clr.b (%a0)
	bra.s L1adbe
L1adb2:
	addq.w #0x1, %d5
	moveq #18,%d0
	add.l %d0, -0x18(%a6)
	bra.w L1acea
L1adbe:
	cmpi.w #0xffff, %d7
	bne.s L1add2
	movea.l -0x24(%a6), %a0
	tst.l 0x18(%a0)
	bne.s L1add2
	moveq #-2,%d0
	bra.s L1add6
L1add2:
	move.w %d7, %d0
	ext.l %d0
L1add6:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x24(%a7), %a7
	jmp (%a0)

CAtlasMap..SetLLWind:			| 0x1ade4
	link.w %a6, #0xffd0
	movem.l %d3-%d7/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l #0xffffdcd8, -(%a7)
	move.l #0x4650, -(%a7)
	move.l #0x2328, -(%a7)
	move.l #0xffffb9b0, -(%a7)
	movea.l %a3, %a2
	moveq #50,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	jsr JT.SetRect(%a5)
	lea.l 0x14(%a7), %a7
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x56(%a0)
	move.w 0x4e(%a0), %d0
	move.w %d0, -0x1c(%a6)
	clr.w %d0
	move.w %d0, -0x1a(%a6)
	moveq #58,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	pea.l -0x30(%a6)
	pea.l -0x14(%a6)
	moveq #2,%d0
	move.w %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..Walk(%pc)
	move.w -0x30(%a6), %d3
	move.w #0x2328, %d4
	cmp.w %d4, %d3
	ble.s L1ae58
	ext.l %d4
	move.l %d4, %d0
	bra.s L1ae60
L1ae58:
	move.w %d3, %d0
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, %d0
L1ae60:
	move.l %d0, %d6
	cmp.w %d4, %d3
	blt.s L1ae6a
	moveq #0,%d0
	bra.s L1ae6c
L1ae6a:
	moveq #1,%d0
L1ae6c:
	move.l %d0, %d0
	move.l %d0, -0x8(%a6)
	pea.l -0x30(%a6)
	move.w #0x2328, -(%a7)
	clr.w -(%a7)
	movea.l %a3, %a0
	move.w 0x3c(%a0), -(%a7)
	jsr IDataPoint(%pc)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	move.l 0x14(%a0), -(%a7)
	moveq #58,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	pea.l -0x30(%a6)
	jsr JT.AsmProject(%a5)
	lea.l 0x10(%a7), %a7
	move.l -0x18(%a6), %d0
	beq.s L1aede
	movea.l %a3, %a0
	move.w 0x22(%a0), %d0
	move.w -0x1c(%a6), %d3
	cmp.w %d3, %d0
	bgt.s L1aede
	move.w 0x26(%a0), %d0
	cmp.w %d3, %d0
	blt.s L1aede
	move.w 0x24(%a0), %d0
	move.w -0x1a(%a6), %d3
	cmp.w %d3, %d0
	bgt.s L1aede
	move.w 0x28(%a0), %d0
	cmp.w %d3, %d0
	blt.s L1aede
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
	move.l #0x2328, %d6
L1aede:
	movea.l %a3, %a2
	move.w 0x4e(%a2), %d0
	move.w %d0, -0x1c(%a6)
	move.l %a2, -(%a7)
	jsr JT.CAtlasMap..MapHeight(%a5)
	move.w %d0, -0x1a(%a6)
	moveq #58,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	pea.l -0x30(%a6)
	pea.l -0x14(%a6)
	moveq #6,%d0
	move.w %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..Walk(%pc)
	move.w -0x30(%a6), %d3
	move.w #0xdcd8, %d4
	cmp.w %d4, %d3
	bge.s L1af1c
	ext.l %d4
	move.l %d4, %d0
	bra.s L1af24
L1af1c:
	move.w %d3, %d0
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, %d0
L1af24:
	move.l %d0, -0x10(%a6)
	move.l -0x8(%a6), %d0
	beq.s L1af32
	cmp.w %d4, %d3
	bgt.s L1af36
L1af32:
	moveq #0,%d0
	bra.s L1af38
L1af36:
	moveq #1,%d0
L1af38:
	move.l %d0, -0x8(%a6)
	pea.l -0x30(%a6)
	move.w #0xdcd8, -(%a7)
	clr.w -(%a7)
	movea.l %a3, %a0
	move.w 0x3c(%a0), -(%a7)
	jsr IDataPoint(%pc)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	move.l 0x14(%a0), -(%a7)
	moveq #58,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	pea.l -0x30(%a6)
	jsr JT.AsmProject(%a5)
	lea.l 0x10(%a7), %a7
	move.l -0x18(%a6), %d0
	beq.s L1afaa
	movea.l %a3, %a0
	move.w 0x22(%a0), %d0
	move.w -0x1c(%a6), %d3
	cmp.w %d3, %d0
	bgt.s L1afaa
	move.w 0x26(%a0), %d0
	cmp.w %d3, %d0
	blt.s L1afaa
	move.w 0x24(%a0), %d0
	move.w -0x1a(%a6), %d3
	cmp.w %d3, %d0
	bgt.s L1afaa
	move.w 0x28(%a0), %d0
	cmp.w %d3, %d0
	blt.s L1afaa
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
	move.l #0xffffdcd8, -0x10(%a6)
L1afaa:
	clr.w %d0
	move.w %d0, -0x1c(%a6)
	clr.w %d0
	move.w %d0, -0x1a(%a6)
	movea.l %a3, %a2
	moveq #58,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	pea.l -0x30(%a6)
	pea.l -0x14(%a6)
	moveq #1,%d0
	move.w %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..Walk(%pc)
	move.l -0x8(%a6), %d0
	beq.s L1b00e
	cmpi.w #0x2328, -0x30(%a6)
	ble.s L1afee
	move.w -0x2e(%a6), %d0
	ext.l %d0
	addi.l #0xffffb9b0, %d0
	move.l %d0, %d5
	bra.s L1b00e
L1afee:
	cmpi.w #0xdcd8, -0x30(%a6)
	bge.s L1b006
	move.w -0x2e(%a6), %d0
	ext.l %d0
	addi.l #0xffffb9b0, %d0
	move.l %d0, %d5
	bra.s L1b00e
L1b006:
	move.w -0x2e(%a6), %d0
	ext.l %d0
	move.l %d0, %d5
L1b00e:
	move.w -0x30(%a6), %d3
	ext.l %d3
	move.l -0x10(%a6), %d4
	cmp.l %d4, %d3
	ble.s L1b020
	move.l %d4, %d0
	bra.s L1b022
L1b020:
	move.l %d3, %d0
L1b022:
	move.l %d0, -0x10(%a6)
	move.l %d6, %d4
	cmp.l %d4, %d3
	bge.s L1b030
	move.l %d4, %d0
	bra.s L1b032
L1b030:
	move.l %d3, %d0
L1b032:
	move.l %d0, %d6
	clr.w %d0
	move.w %d0, -0x1c(%a6)
	move.l %a3, -(%a7)
	jsr JT.CAtlasMap..MapHeight(%a5)
	move.w %d0, -0x1a(%a6)
	movea.l %a3, %a0
	moveq #58,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	pea.l -0x30(%a6)
	pea.l -0x14(%a6)
	moveq #7,%d0
	move.w %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..Walk(%pc)
	move.l -0x8(%a6), %d0
	beq.s L1b0b4
	cmpi.w #0x2328, -0x30(%a6)
	ble.s L1b07e
	move.w -0x2e(%a6), %d0
	ext.l %d0
	addi.l #0xffffb9b0, %d0
	move.l %d0, -0xc(%a6)
	bra.s L1b0a2
L1b07e:
	cmpi.w #0xdcd8, -0x30(%a6)
	bge.s L1b098
	move.w -0x2e(%a6), %d0
	ext.l %d0
	addi.l #0xffffb9b0, %d0
	move.l %d0, -0xc(%a6)
	bra.s L1b0a2
L1b098:
	move.w -0x2e(%a6), %d0
	ext.l %d0
	move.l %d0, -0xc(%a6)
L1b0a2:
	move.l %d5, %d3
	move.l -0xc(%a6), %d4
	cmp.l %d4, %d3
	bge.s L1b0b0
	move.l %d3, %d0
	bra.s L1b0b2
L1b0b0:
	move.l %d4, %d0
L1b0b2:
	move.l %d0, %d5
L1b0b4:
	move.w -0x30(%a6), %d3
	ext.l %d3
	move.l -0x10(%a6), %d4
	cmp.l %d4, %d3
	ble.s L1b0c6
	move.l %d4, %d0
	bra.s L1b0c8
L1b0c6:
	move.l %d3, %d0
L1b0c8:
	move.l %d0, -0x10(%a6)
	move.l %d6, %d4
	cmp.l %d4, %d3
	bge.s L1b0d6
	move.l %d4, %d0
	bra.s L1b0d8
L1b0d6:
	move.l %d3, %d0
L1b0d8:
	move.l %d0, %d6
	move.l -0x8(%a6), %d0
	bne.s L1b0ee
	move.l #0xffffb9b0, %d5
	move.l #0x4650, %d7
	bra.s L1b142
L1b0ee:
	movea.l %a3, %a2
	move.w 0x3c(%a2), %d0
	ext.l %d0
	sub.l %d5, %d0
	move.w 0x3c(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, %d7
	move.l %d5, %d1
	move.l #0xffffb9b0, %d3
	cmp.l %d3, %d1
	bge.s L1b116
	addi.l #0x8ca0, %d1
	bra.s L1b124
L1b116:
	cmpi.l #0x4650, %d1
	ble.s L1b124
	addi.l #0xffff7360, %d1
L1b124:
	move.l %d1, %d5
	cmp.l %d3, %d0
	bge.s L1b132
	addi.l #0x8ca0, %d0
	bra.s L1b140
L1b132:
	cmpi.l #0x4650, %d0
	ble.s L1b140
	addi.l #0xffff7360, %d0
L1b140:
	move.l %d0, %d7
L1b142:
	movea.l %a3, %a2
	tst.l 0x5a(%a2)
	beq.s L1b152
	move.l #0x3e8, %d0
	bra.s L1b154
L1b152:
	moveq #100,%d0
L1b154:
	move.w %d0, -0x4(%a6)
	move.w %d0, %d3
	move.w %d3, %d4
	ext.l %d4
	add.l %d4, %d7
	sub.l %d4, %d5
	add.l %d4, %d6
	sub.l %d4, -0x10(%a6)
	move.l -0x10(%a6), -(%a7)
	move.l %d7, -(%a7)
	move.l %d6, -(%a7)
	move.l %d5, -(%a7)
	moveq #50,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	jsr JT.SetRect(%a5)
	lea.l 0x14(%a7), %a7
	movea.l %a3, %a0
	move.l -0x8(%a6), 0x56(%a0)
	movem.l (%a7)+, %d3-%d7/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CAtlasMap..LabProjectAndFill:			| 0x1b194
	link.w %a6, #0xffd4
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	moveq #0,%d0
	move.l %d0, %d7
	moveq #20,%d0
	movea.l %a4, %a2
	move.w %d0, 0x1608(%a2)
	moveq #-1,%d0
	move.w %d0, %d4
	moveq #-1,%d0
	move.w %d0, 0x12d4(%a2)
	lea.l 0xd2(%a2), %a2
	move.l %a2, -0xc(%a6)
	movea.l %a4, %a0
	move.l 0x4e(%a0), %d0
	move.l %d0, (%a2)
	moveq #-1,%d0
	move.w %d0, 0xc(%a2)
	clr.w %d0
	move.w %d0, 0x10(%a2)
	moveq #1,%d0
	move.w %d0, 0x12d2(%a0)
	move.w 0x12d6(%a0), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x94(%a0), %d0
	move.l %d0, -0x10(%a6)
L1b1f8:
	movea.l %a4, %a2
	move.w 0x12d6(%a2), %d0
	move.w 0xa0(%a2), %d1
	cmp.w %d1, %d0
	bge.w L1b40e
	movea.l -0x10(%a6), %a0
	move.b 0x3d(%a0), %d0
	ext.w %d0
	movea.l %a4, %a0
	move.w 0x20(%a0), %d1
	cmp.w %d1, %d0
	ble.s L1b220
	bra.w L1b3fe
L1b220:
	movea.l %a4, %a2
	move.w 0x38(%a2), %d0
	movea.l -0x10(%a6), %a3
	move.w 0x38(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1b27c
	move.w 0x38(%a3), %d0
	move.w 0x34(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L1b27c
	move.w 0x32(%a2), %d0
	move.w 0x36(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L1b264
	move.w 0x32(%a2), %d0
	move.w 0x3a(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1b262
	move.w 0x3a(%a3), %d0
	move.w 0x36(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1b280
L1b262:
	bra.s L1b27c
L1b264:
	move.w 0x32(%a2), %d0
	move.w 0x3a(%a3), %d1
	cmp.w %d1, %d0
	ble.s L1b280
	move.w 0x3a(%a3), %d0
	move.w 0x36(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1b280
L1b27c:
	bra.w L1b3fe
L1b280:
	pea.l -0x2c(%a6)
	movea.l -0x10(%a6), %a2
	move.w 0x38(%a2), -(%a7)
	move.w 0x3a(%a2), -(%a7)
	movea.l %a4, %a2
	move.w 0x3c(%a2), -(%a7)
	jsr IDataPoint(%pc)
	move.l 0x10(%a2), -(%a7)
	move.l 0x14(%a2), -(%a7)
	moveq #58,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	pea.l -0x2c(%a6)
	jsr JT.AsmProject(%a5)
	lea.l 0x10(%a7), %a7
	move.l -0x14(%a6), %d0
	beq.s L1b2e4
	movea.l %a4, %a0
	move.w 0x2a(%a0), %d0
	move.w -0x18(%a6), %d3
	cmp.w %d3, %d0
	bgt.s L1b2e4
	move.w 0x2e(%a0), %d0
	cmp.w %d3, %d0
	blt.s L1b2e4
	move.w 0x2c(%a0), %d0
	move.w -0x16(%a6), %d3
	cmp.w %d3, %d0
	bgt.s L1b2e4
	move.w 0x30(%a0), %d0
	cmp.w %d3, %d0
	bge.s L1b2e8
L1b2e4:
	bra.w L1b3fe
L1b2e8:
	movea.l -0x10(%a6), %a2
	move.l 0x20(%a2), %d0
	cmpi.l #0x1454, %d0
	beq.w L1b3a2
	move.w 0x36(%a2), %d1
	moveq #0,%d0
	move.w %d1, %d0
	move.w %d4, %d1
	ext.l %d1
	cmp.l %d1, %d0
	beq.w L1b3a2
	movea.l %a4, %a0
	move.w 0x12d2(%a0), %d0
	cmpi.w #0x100, %d0
	bge.w L1b398
	movea.l -0x10(%a6), %a2
	move.w 0x38(%a2), %d0
	movea.l %a4, %a3
	move.w 0x3a(%a3), %d1
	cmp.w %d1, %d0
	bne.s L1b358
	move.w 0x3a(%a2), %d0
	move.w 0x3c(%a3), %d1
	cmp.w %d1, %d0
	bne.s L1b358
	movea.l %a4, %a2
	lea.l 0xd2(%a2), %a2
	move.l %a2, -0xc(%a6)
	move.l -0x18(%a6), (%a2)
	movea.l %a4, %a0
	move.w 0x12d6(%a0), %d0
	move.w %d0, 0xc(%a2)
	moveq #1,%d0
	move.w %d0, 0x10(%a2)
	bra.s L1b398
L1b358:
	movea.l %a4, %a2
	lea.l 0x12d2(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x12, %d0
	swap %d1
	mulu.w #0x12, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	lea.l 0xd2(%a0), %a0
	add.l %a0, %d0
	move.l %d0, -0xc(%a6)
	movea.l %d0, %a0
	move.l -0x18(%a6), (%a0)
	movea.l %a4, %a1
	move.w 0x12d6(%a1), %d1
	move.w %d1, 0xc(%a0)
	moveq #1,%d1
	move.w %d1, 0x10(%a0)
	addq.w #0x1, (%a2)
L1b398:
	movea.l -0x10(%a6), %a0
	move.w 0x36(%a0), %d0
	move.w %d0, %d4
L1b3a2:
	movea.l -0x10(%a6), %a0
	move.b 0x3c(%a0), %d0
	moveq #10,%d1
	cmp.b %d1, %d0
	bne.s L1b3fe
	movea.l %a4, %a2
	move.l 0x4e(%a2), -(%a7)
	move.l -0x18(%a6), -(%a7)
	move.l %a2, -(%a7)
	jsr CAtlasMap..PointDistance(%pc)
	move.l %d0, -0x8(%a6)
	tst.l 0x5a(%a2)
	beq.s L1b3d6
	move.l 0x18(%a2), %d0
	cmp.l -0x8(%a6), %d0
	bgt.s L1b3d6
	bra.s L1b3fe
L1b3d6:
	movea.l %a4, %a2
	movea.l 0x1600(%a2), %a0
	move.l 0xc(%a0), -(%a7)
	move.w -0x18(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x1608(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	jsr LineFloodFill(%pc)
L1b3fe:
	moveq #62,%d0
	add.l %d0, -0x10(%a6)
	movea.l %a4, %a0
	addq.w #0x1, 0x12d6(%a0)
	bra.w L1b1f8
L1b40e:
	movea.l %a4, %a0
	move.w 0x12d2(%a0), %d0
	moveq #35,%d1
	cmp.w %d1, %d0
	ble.w L1b518
	clr.w %d0
	move.w %d0, %d6
	moveq #1,%d0
	move.w %d0, %d5
	movea.l %a4, %a0
	lea.l 0xe4(%a0), %a0
	move.l %a0, -0xc(%a6)
L1b42e:
	movea.l %a4, %a0
	move.w 0x12d2(%a0), %d0
	cmp.w %d5, %d0
	ble.s L1b4a0
	movea.l -0xc(%a6), %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a3
	add.l 0x94(%a3), %d0
	move.l %d0, -0x10(%a6)
	movea.l %d0, %a0
	move.b 0x3c(%a0), %d1
	moveq #9,%d2
	cmp.b %d2, %d1
	beq.s L1b47e
	move.b 0x3c(%a0), %d1
	moveq #11,%d2
	cmp.b %d2, %d1
	beq.s L1b47e
	move.b 0x3c(%a0), %d1
	moveq #7,%d2
	cmp.b %d2, %d1
	bne.s L1b494
L1b47e:
	move.b 0x3d(%a0), %d0
	ext.w %d0
	move.w 0x20(%a3), %d1
	cmp.w %d1, %d0
	beq.s L1b494
	clr.w %d0
	move.w %d0, 0x10(%a2)
	bra.s L1b496
L1b494:
	addq.w #0x1, %d6
L1b496:
	addq.w #0x1, %d5
	moveq #18,%d0
	add.l %d0, -0xc(%a6)
	bra.s L1b42e
L1b4a0:
	cmpi.w #0x1e, %d6
	ble.s L1b518
	moveq #1,%d0
	move.w %d0, %d5
	movea.l %a4, %a0
	lea.l 0xe4(%a0), %a0
	move.l %a0, -0xc(%a6)
L1b4b4:
	movea.l %a4, %a0
	move.w 0x12d2(%a0), %d0
	cmp.w %d5, %d0
	ble.s L1b518
	movea.l -0xc(%a6), %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a3
	add.l 0x94(%a3), %d0
	move.l %d0, -0x10(%a6)
	movea.l %d0, %a0
	move.b 0x3c(%a0), %d1
	moveq #1,%d2
	cmp.b %d2, %d1
	beq.s L1b4fa
	move.b 0x3c(%a0), %d1
	moveq #5,%d2
	cmp.b %d2, %d1
	bne.s L1b50e
L1b4fa:
	move.b 0x3d(%a0), %d0
	ext.w %d0
	move.w 0x20(%a3), %d1
	cmp.w %d1, %d0
	beq.s L1b50e
	clr.w %d0
	move.w %d0, 0x10(%a2)
L1b50e:
	addq.w #0x1, %d5
	moveq #18,%d0
	add.l %d0, -0xc(%a6)
	bra.s L1b4b4
L1b518:
	movea.l %a4, %a0
	move.l 0xa2(%a0), %d0
	move.l %d0, -0x4(%a6)
	clr.w %d0
	move.w %d0, %d5
L1b526:
	movea.l %a4, %a0
	move.w 0xa6(%a0), %d0
	cmp.w %d5, %d0
	ble.w L1b66c
	movea.l -0x4(%a6), %a0
	move.b 0x5(%a0), %d0
	ext.w %d0
	movea.l %a4, %a0
	move.w 0x20(%a0), %d1
	cmp.w %d1, %d0
	ble.s L1b54a
	bra.w L1b662
L1b54a:
	movea.l %a4, %a2
	move.w 0x38(%a2), %d0
	movea.l -0x4(%a6), %a3
	move.w (%a3), %d3
	cmp.w %d3, %d0
	bgt.s L1b5a0
	move.w 0x34(%a2), %d0
	cmp.w %d0, %d3
	bgt.s L1b5a0
	move.w 0x32(%a2), %d0
	move.w 0x36(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L1b588
	move.w 0x32(%a2), %d0
	move.w 0x2(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1b586
	move.w 0x2(%a3), %d0
	move.w 0x36(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1b5a4
L1b586:
	bra.s L1b5a0
L1b588:
	move.w 0x32(%a2), %d0
	move.w 0x2(%a3), %d1
	cmp.w %d1, %d0
	ble.s L1b5a4
	move.w 0x2(%a3), %d0
	move.w 0x36(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1b5a4
L1b5a0:
	bra.w L1b662
L1b5a4:
	pea.l -0x2c(%a6)
	movea.l -0x4(%a6), %a2
	move.w (%a2), -(%a7)
	move.w 0x2(%a2), -(%a7)
	movea.l %a4, %a2
	move.w 0x3c(%a2), -(%a7)
	jsr IDataPoint(%pc)
	move.l 0x10(%a2), -(%a7)
	move.l 0x14(%a2), -(%a7)
	moveq #58,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	pea.l -0x2c(%a6)
	jsr JT.AsmProject(%a5)
	lea.l 0x10(%a7), %a7
	move.l -0x14(%a6), %d0
	beq.s L1b606
	movea.l %a4, %a0
	move.w 0x2a(%a0), %d0
	move.w -0x18(%a6), %d3
	cmp.w %d3, %d0
	bgt.s L1b606
	move.w 0x2e(%a0), %d0
	cmp.w %d3, %d0
	blt.s L1b606
	move.w 0x2c(%a0), %d0
	move.w -0x16(%a6), %d3
	cmp.w %d3, %d0
	bgt.s L1b606
	move.w 0x30(%a0), %d0
	cmp.w %d3, %d0
	bge.s L1b608
L1b606:
	bra.s L1b662
L1b608:
	movea.l %a4, %a2
	move.l 0x4e(%a2), -(%a7)
	move.l -0x18(%a6), -(%a7)
	move.l %a2, -(%a7)
	jsr CAtlasMap..PointDistance(%pc)
	move.l %d0, -0x8(%a6)
	tst.l 0x5a(%a2)
	beq.s L1b62e
	move.l 0x18(%a2), %d0
	cmp.l -0x8(%a6), %d0
	bgt.s L1b62e
	bra.s L1b662
L1b62e:
	movea.l %a4, %a2
	movea.l 0x1600(%a2), %a0
	move.l 0xc(%a0), -(%a7)
	move.w -0x18(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x1608(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	jsr LineFloodFill(%pc)
	move.l %a2, -(%a7)
	jsr CAtlasMap..UserInterrupt(%pc)
	tst.l %d0
	beq.s L1b662
	bra.s L1b66c
L1b662:
	addq.w #0x1, %d5
	addq.l #0x6, -0x4(%a6)
	bra.w L1b526
L1b66c:
	movea.l %a4, %a2
	move.w 0x12d6(%a2), %d0
	move.w 0xa0(%a2), %d1
	cmp.w %d1, %d0
	bge.s L1b67e
	moveq #0,%d0
	bra.s L1b680
L1b67e:
	moveq #1,%d0
L1b680:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CAtlasMap..ObstacleEncountered:			| 0x1b68c
	link.w %a6, #0xffc0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	move.w 0xc(%a6), %d5
	movea.l 0x8(%a6), %a2
	move.w 0x15fe(%a2), %d3
	ext.l %d3
	move.l %d3, %d6
	asl.l #0x3, %d3
	lea.l 0x12da(%a2), %a2
	add.l %a2, %d3
	move.l %d3, -0x40(%a6)
L1b6b0:
	movea.l 0x8(%a6), %a0
	move.w 0x15fa(%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	ble.w L1b784
	movea.l -0x40(%a6), %a2
	move.w (%a2), %d3
	movea.l 0xe(%a6), %a3
	move.w (%a3), %d4
	cmp.w %d4, %d3
	bgt.s L1b6d8
	move.w 0x4(%a2), %d0
	cmp.w %d0, %d4
	ble.s L1b70c
L1b6d8:
	move.w 0x4(%a3), %d0
	cmp.w %d0, %d3
	bgt.s L1b6ec
	move.w 0x4(%a3), %d0
	move.w 0x4(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1b70c
L1b6ec:
	cmp.w %d3, %d4
	bgt.s L1b6f8
	move.w 0x4(%a3), %d0
	cmp.w %d0, %d3
	ble.s L1b70c
L1b6f8:
	move.w 0x4(%a2), %d0
	cmp.w %d0, %d4
	bgt.s L1b77a
	move.w 0x4(%a2), %d0
	move.w 0x4(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1b77a
L1b70c:
	move.w 0x2(%a2), %d0
	move.w 0x2(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1b724
	move.w 0x2(%a3), %d0
	move.w 0x6(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1b76c
L1b724:
	move.w 0x2(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1b73c
	move.w 0x6(%a3), %d0
	move.w 0x6(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1b76c
L1b73c:
	move.w 0x2(%a3), %d0
	move.w 0x2(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L1b754
	move.w 0x2(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	ble.s L1b76c
L1b754:
	move.w 0x2(%a3), %d0
	move.w 0x6(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L1b77a
	move.w 0x6(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1b77a
L1b76c:
	movea.l 0x8(%a6), %a0
	move.w %d6, 0x15fe(%a0)
	moveq #1,%d0
	jmp L1bb7a(%pc)
L1b77a:
	addq.l #0x1, %d6
	addq.l #0x8, -0x40(%a6)
	bra.w L1b6b0
L1b784:
	moveq #0,%d0
	move.l %d0, %d6
	movea.l 0x8(%a6), %a0
	lea.l 0x12da(%a0), %a0
	move.l %a0, -0x40(%a6)
L1b794:
	movea.l 0x8(%a6), %a0
	move.w 0x15fe(%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	ble.w L1b868
	movea.l -0x40(%a6), %a2
	move.w (%a2), %d3
	movea.l 0xe(%a6), %a3
	move.w (%a3), %d4
	cmp.w %d4, %d3
	bgt.s L1b7bc
	move.w 0x4(%a2), %d0
	cmp.w %d0, %d4
	ble.s L1b7f0
L1b7bc:
	move.w 0x4(%a3), %d0
	cmp.w %d0, %d3
	bgt.s L1b7d0
	move.w 0x4(%a3), %d0
	move.w 0x4(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1b7f0
L1b7d0:
	cmp.w %d3, %d4
	bgt.s L1b7dc
	move.w 0x4(%a3), %d0
	cmp.w %d0, %d3
	ble.s L1b7f0
L1b7dc:
	move.w 0x4(%a2), %d0
	cmp.w %d0, %d4
	bgt.s L1b85e
	move.w 0x4(%a2), %d0
	move.w 0x4(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1b85e
L1b7f0:
	move.w 0x2(%a2), %d0
	move.w 0x2(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1b808
	move.w 0x2(%a3), %d0
	move.w 0x6(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1b850
L1b808:
	move.w 0x2(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1b820
	move.w 0x6(%a3), %d0
	move.w 0x6(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1b850
L1b820:
	move.w 0x2(%a3), %d0
	move.w 0x2(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L1b838
	move.w 0x2(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	ble.s L1b850
L1b838:
	move.w 0x2(%a3), %d0
	move.w 0x6(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L1b85e
	move.w 0x6(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1b85e
L1b850:
	movea.l 0x8(%a6), %a0
	move.w %d6, 0x15fe(%a0)
	moveq #1,%d0
	jmp L1bb7a(%pc)
L1b85e:
	addq.l #0x1, %d6
	addq.l #0x8, -0x40(%a6)
	bra.w L1b794
L1b868:
	moveq #0,%d0
	move.l %d0, %d6
	movea.l 0x8(%a6), %a0
	lea.l 0xd2(%a0), %a0
	move.l %a0, -0x34(%a6)
L1b878:
	movea.l 0x8(%a6), %a0
	move.w 0x12d2(%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	ble.w L1b9d8
	movea.l -0x34(%a6), %a0
	tst.w 0x10(%a0)
	bne.s L1b896
	bra.w L1b9cc
L1b896:
	movea.l -0x34(%a6), %a0
	move.w 0xe(%a0), %d0
	ble.w L1b9cc
	move.w %d5, %d0
	ext.l %d0
	cmp.l %d6, %d0
	bne.s L1b8b0
	moveq #0,%d0
	move.l %d0, %d7
	bra.s L1b8b4
L1b8b0:
	moveq #0,%d0
	move.l %d0, %d7
L1b8b4:
	movea.l -0x34(%a6), %a2
	move.w 0xe(%a2), %d0
	ext.l %d0
	add.l %d7, %d0
	move.l %d0, %d7
	move.w (%a2), %d0
	sub.w %d7, %d0
	move.w %d0, -0x3c(%a6)
	move.w 0x2(%a2), %d0
	sub.w %d7, %d0
	move.w %d0, -0x3a(%a6)
	move.w (%a2), %d0
	add.w %d7, %d0
	move.w %d0, -0x38(%a6)
	move.w 0x2(%a2), %d0
	add.w %d7, %d0
	move.w %d0, -0x36(%a6)
	movea.l 0xe(%a6), %a2
	move.w (%a2), %d3
	move.w -0x3c(%a6), %d4
	cmp.w %d4, %d3
	blt.s L1b8fa
	cmp.w -0x38(%a6), %d3
	ble.s L1b92c
L1b8fa:
	move.w 0x4(%a2), %d1
	cmp.w %d4, %d1
	blt.s L1b90c
	move.w 0x4(%a2), %d1
	cmp.w -0x38(%a6), %d1
	ble.s L1b92c
L1b90c:
	cmp.w %d4, %d3
	bgt.s L1b918
	move.w 0x4(%a2), %d1
	cmp.w %d4, %d1
	bge.s L1b92c
L1b918:
	move.w -0x38(%a6), %d4
	cmp.w %d4, %d3
	bgt.w L1b9cc
	move.w 0x4(%a2), %d1
	cmp.w %d4, %d1
	blt.w L1b9cc
L1b92c:
	move.w 0x2(%a2), %d1
	move.w -0x3a(%a6), %d3
	cmp.w %d3, %d1
	blt.s L1b940
	move.w 0x2(%a2), %d1
	cmp.w %d0, %d1
	ble.s L1b970
L1b940:
	move.w 0x6(%a2), %d1
	cmp.w %d3, %d1
	blt.s L1b950
	move.w 0x6(%a2), %d1
	cmp.w %d0, %d1
	ble.s L1b970
L1b950:
	move.w 0x2(%a2), %d1
	cmp.w %d3, %d1
	bgt.s L1b960
	move.w 0x6(%a2), %d1
	cmp.w %d3, %d1
	bge.s L1b970
L1b960:
	move.w 0x2(%a2), %d1
	cmp.w %d0, %d1
	bgt.s L1b9cc
	move.w 0x6(%a2), %d1
	cmp.w %d0, %d1
	blt.s L1b9cc
L1b970:
	movea.l 0x8(%a6), %a2
	lea.l 0x15fa(%a2), %a2
	move.w (%a2), %d3
	moveq #99,%d0
	cmp.w %d0, %d3
	ble.s L1b984
	moveq #99,%d0
	bra.s L1b98c
L1b984:
	move.w %d3, %d0
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, %d0
L1b98c:
	movea.l 0x8(%a6), %a0
	move.w %d0, 0x15fe(%a0)
	lea.l -0x3c(%a6), %a1
	move.w %d0, %d1
	ext.l %d1
	asl.l #0x3, %d1
	lea.l 0x12da(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l (%a1)+, (%a0)+
	move.l (%a1)+, (%a0)+
	move.w (%a2), %d3
	ext.l %d3
	move.l %d3, -0x14(%a6)
	addq.l #0x1, %d3
	moveq #100,%d0
	cmp.l %d0, %d3
	ble.s L1b9be
	moveq #100,%d0
	bra.s L1b9c4
L1b9be:
	move.l -0x14(%a6), %d0
	addq.l #0x1, %d0
L1b9c4:
	move.w %d0, (%a2)
	moveq #1,%d0
	jmp L1bb7a(%pc)
L1b9cc:
	addq.l #0x1, %d6
	moveq #18,%d0
	add.l %d0, -0x34(%a6)
	bra.w L1b878
L1b9d8:
	moveq #0,%d0
	move.l %d0, %d6
	movea.l 0x8(%a6), %a0
	lea.l 0xd2(%a0), %a0
	move.l %a0, -0x34(%a6)
L1b9e8:
	move.w %d5, %d0
	ext.l %d0
	cmp.l %d6, %d0
	ble.w L1bb78
	movea.l -0x34(%a6), %a0
	tst.w 0x10(%a0)
	bne.s L1ba00
	bra.w L1bb6c
L1ba00:
	movea.l -0x34(%a6), %a2
	move.w 0x4(%a2), %d0
	movea.l 0xe(%a6), %a3
	move.w (%a3), %d3
	cmp.w %d3, %d0
	bgt.s L1ba1a
	move.w 0x8(%a2), %d0
	cmp.w %d0, %d3
	ble.s L1ba5e
L1ba1a:
	move.w 0x4(%a2), %d0
	move.w 0x4(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1ba32
	move.w 0x4(%a3), %d0
	move.w 0x8(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1ba5e
L1ba32:
	move.w 0x4(%a2), %d0
	cmp.w %d0, %d3
	bgt.s L1ba46
	move.w 0x4(%a2), %d0
	move.w 0x4(%a3), %d1
	cmp.w %d1, %d0
	ble.s L1ba5e
L1ba46:
	move.w 0x8(%a2), %d0
	cmp.w %d0, %d3
	bgt.w L1bb6c
	move.w 0x8(%a2), %d0
	move.w 0x4(%a3), %d1
	cmp.w %d1, %d0
	bgt.w L1bb6c
L1ba5e:
	move.w 0x6(%a2), %d0
	move.w 0x2(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1ba76
	move.w 0x2(%a3), %d0
	move.w 0xa(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1bac2
L1ba76:
	move.w 0x6(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1ba8e
	move.w 0x6(%a3), %d0
	move.w 0xa(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1bac2
L1ba8e:
	move.w 0x2(%a3), %d0
	move.w 0x6(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L1baa6
	move.w 0x6(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	ble.s L1bac2
L1baa6:
	move.w 0x2(%a3), %d0
	move.w 0xa(%a2), %d1
	cmp.w %d1, %d0
	bgt.w L1bb6c
	move.w 0xa(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	bgt.w L1bb6c
L1bac2:
	movea.l 0x8(%a6), %a2
	lea.l 0x15fa(%a2), %a2
	move.w (%a2), %d3
	moveq #99,%d0
	cmp.w %d0, %d3
	movem.l %a2, -0x8(%a6)
	ble.s L1badc
	moveq #99,%d0
	bra.s L1bae4
L1badc:
	move.w %d3, %d0
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, %d0
L1bae4:
	movea.l 0x8(%a6), %a3
	lea.l 0x15fe(%a3), %a3
	move.w %d0, (%a3)
	movea.l -0x34(%a6), %a4
	move.w 0x4(%a4), %d1
	subq.w #0x2, %d1
	move.w %d0, %d2
	ext.l %d2
	asl.l #0x3, %d2
	movea.l 0x8(%a6), %a2
	lea.l 0x12da(%a2), %a2
	add.l %a2, %d2
	movea.l %d2, %a0
	move.w %d1, (%a0)
	move.w 0x6(%a4), %d0
	subq.w #0x1, %d0
	move.w (%a3), %d1
	ext.l %d1
	asl.l #0x3, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w %d0, 0x2(%a0)
	move.w 0x8(%a4), %d0
	addq.w #0x2, %d0
	move.w (%a3), %d1
	ext.l %d1
	asl.l #0x3, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w %d0, 0x4(%a0)
	move.w 0xa(%a4), %d0
	addq.w #0x1, %d0
	move.w (%a3), %d1
	ext.l %d1
	asl.l #0x3, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w %d0, 0x6(%a0)
	movea.l -0x8(%a6), %a0
	move.w (%a0), %d3
	ext.l %d3
	move.l %d3, -0x4(%a6)
	addq.l #0x1, %d3
	moveq #100,%d0
	cmp.l %d0, %d3
	ble.s L1bb60
	moveq #100,%d0
	bra.s L1bb66
L1bb60:
	move.l -0x4(%a6), %d0
	addq.l #0x1, %d0
L1bb66:
	move.w %d0, (%a0)
	moveq #1,%d0
	bra.s L1bb7a
L1bb6c:
	addq.l #0x1, %d6
	moveq #18,%d0
	add.l %d0, -0x34(%a6)
	bra.w L1b9e8
L1bb78:
	moveq #0,%d0
L1bb7a:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xa(%a7), %a7
	jmp (%a0)

CAtlasMap..GoodChoice:			| 0x1bb88
	link.w %a6, #0xfff8
	movem.l %d3-%d5/%a2, -(%a7)
	move.l 0x16(%a6), -(%a7)
	move.w 0x14(%a6), -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr CAtlasMap..ObstacleEncountered(%pc)
	tst.l %d0
	beq.s L1bbaa
	moveq #0,%d0
	jmp L1bd12(%pc)
L1bbaa:
	movea.l 0x16(%a6), %a2
	move.w (%a2), %d0
	move.w 0x10(%a6), %d3
	cmp.w %d3, %d0
	bgt.s L1bbc8
	move.w 0x4(%a2), %d0
	cmp.w %d3, %d0
	blt.s L1bbc8
	clr.w %d0
	move.w %d0, -0x8(%a6)
	bra.s L1bc30
L1bbc8:
	movea.l 0x16(%a6), %a2
	move.w (%a2), %d3
	ext.l %d3
	move.w 0x10(%a6), %d4
	ext.l %d4
	sub.l %d4, %d3
	movem.l %d3, -0x4(%a6)
	bpl.s L1bbe2
	neg.l %d3
L1bbe2:
	move.w 0x4(%a2), %d0
	ext.l %d0
	sub.l %d4, %d0
	bpl.s L1bbf8
	move.w 0x4(%a2), %d0
	ext.l %d0
	sub.l %d4, %d0
	neg.l %d0
	bra.s L1bc00
L1bbf8:
	move.w 0x4(%a2), %d0
	ext.l %d0
	sub.l %d4, %d0
L1bc00:
	cmp.l %d0, %d3
	bge.s L1bc0e
	move.l -0x4(%a6), %d0
	bpl.s L1bc0c
	neg.l %d0
L1bc0c:
	bra.s L1bc2c
L1bc0e:
	move.w 0x4(%a2), %d0
	ext.l %d0
	sub.l %d4, %d0
	bpl.s L1bc24
	move.w 0x4(%a2), %d0
	ext.l %d0
	sub.l %d4, %d0
	neg.l %d0
	bra.s L1bc2c
L1bc24:
	move.w 0x4(%a2), %d0
	ext.l %d0
	sub.l %d4, %d0
L1bc2c:
	move.w %d0, -0x8(%a6)
L1bc30:
	movea.l 0x16(%a6), %a2
	move.w 0x2(%a2), %d0
	move.w 0x12(%a6), %d3
	cmp.w %d3, %d0
	bgt.s L1bc52
	move.w 0x6(%a2), %d0
	cmp.w %d3, %d0
	blt.s L1bc52
	clr.w %d0
	move.w %d0, -0x6(%a6)
	bra.w L1bcde
L1bc52:
	movea.l 0x16(%a6), %a2
	move.w 0x2(%a2), %d0
	ext.l %d0
	move.w 0x12(%a6), %d3
	ext.l %d3
	sub.l %d3, %d0
	bpl.s L1bc72
	move.w 0x2(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
	neg.l %d0
	bra.s L1bc7a
L1bc72:
	move.w 0x2(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
L1bc7a:
	move.w 0x6(%a2), %d1
	ext.l %d1
	sub.l %d3, %d1
	bpl.s L1bc90
	move.w 0x6(%a2), %d1
	ext.l %d1
	sub.l %d3, %d1
	neg.l %d1
	bra.s L1bc98
L1bc90:
	move.w 0x6(%a2), %d1
	ext.l %d1
	sub.l %d3, %d1
L1bc98:
	cmp.l %d1, %d0
	bge.s L1bcbc
	move.w 0x2(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
	bpl.s L1bcb2
	move.w 0x2(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
	neg.l %d0
	bra.s L1bcba
L1bcb2:
	move.w 0x2(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
L1bcba:
	bra.s L1bcda
L1bcbc:
	move.w 0x6(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
	bpl.s L1bcd2
	move.w 0x6(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
	neg.l %d0
	bra.s L1bcda
L1bcd2:
	move.w 0x6(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
L1bcda:
	move.w %d0, -0x6(%a6)
L1bcde:
	move.w -0x8(%a6), %d0
	ext.l %d0
	move.w -0x6(%a6), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, %d5
	movea.l 0xc(%a6), %a0
	move.w 0x8(%a0), %d1
	ext.l %d1
	cmp.l %d0, %d1
	ble.s L1bd10
	movea.l 0x16(%a6), %a0
	movea.l 0xc(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	movea.l 0xc(%a6), %a0
	move.w %d5, 0x8(%a0)
L1bd10:
	moveq #1,%d0
L1bd12:
	movem.l (%a7)+, %d3-%d5/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x12(%a7), %a7
	jmp (%a0)

CAtlasMap..CheckUpDown:			| 0x1bd20
	link.w %a6, #0xfffc
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.w 0x14(%a6), %d4
	move.l 0x16(%a6), -(%a7)
	move.w %d4, -(%a7)
	move.l 0x10(%a6), -(%a7)
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..GoodChoice(%pc)
	tst.l %d0
	beq.s L1bd4c
	bra.s L1bdc8
L1bd4c:
	movea.l %a3, %a2
	move.w 0x15fe(%a2), %d3
	ext.l %d3
	move.l %d3, -0x4(%a6)
	asl.l #0x3, %d3
	lea.l 0x12da(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w 0x2(%a0), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, %d5
	move.l -0x4(%a6), %d0
	asl.l #0x3, %d0
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w 0x6(%a0), %d0
	ext.l %d0
	addq.l #0x1, %d0
	move.l %d0, %d6
	move.w %d5, %d3
	movea.l 0x16(%a6), %a2
	sub.w 0x6(%a2), %d3
	add.w 0x2(%a2), %d3
	move.w %d3, 0x2(%a2)
	move.w %d5, 0x6(%a2)
	move.l %a2, -(%a7)
	move.w %d4, -(%a7)
	move.l 0x10(%a6), -(%a7)
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..GoodChoice(%pc)
	move.w %d6, %d3
	sub.w 0x2(%a2), %d3
	add.w 0x6(%a2), %d3
	move.w %d3, 0x6(%a2)
	move.w %d6, 0x2(%a2)
	move.l %a2, -(%a7)
	move.w %d4, -(%a7)
	move.l 0x10(%a6), -(%a7)
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..GoodChoice(%pc)
L1bdc8:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x12(%a7), %a7
	jmp (%a0)

CAtlasMap..CheckLeftRight:			| 0x1bdd6
	link.w %a6, #0xfffc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.w 0x14(%a6), %d4
	movea.l %a3, %a2
	move.w 0x15fe(%a2), %d3
	ext.l %d3
	move.l %d3, -0x4(%a6)
	asl.l #0x3, %d3
	lea.l 0x12da(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, %d5
	move.l -0x4(%a6), %d0
	asl.l #0x3, %d0
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	addq.l #0x1, %d0
	move.l %d0, %d6
	movea.l 0x16(%a6), %a2
	move.w 0x2(%a2), %d0
	ext.l %d0
	move.l %d0, %d7
	move.w %d5, %d3
	sub.w 0x4(%a2), %d3
	add.w (%a2), %d3
	move.w %d3, (%a2)
	move.w %d5, 0x4(%a2)
	move.l %a2, -(%a7)
	move.w %d4, -(%a7)
	move.l 0x10(%a6), -(%a7)
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..CheckUpDown(%pc)
	move.w %d6, %d3
	sub.w (%a2), %d3
	add.w 0x4(%a2), %d3
	move.w %d3, 0x4(%a2)
	move.w %d6, (%a2)
	move.w 0x2(%a2), %d0
	ext.l %d0
	cmp.l %d7, %d0
	beq.s L1be74
	move.w %d7, %d3
	movea.l 0x16(%a6), %a2
	sub.w 0x2(%a2), %d3
	add.w 0x6(%a2), %d3
	move.w %d3, 0x6(%a2)
	move.w %d7, 0x2(%a2)
L1be74:
	move.l 0x16(%a6), -(%a7)
	move.w %d4, -(%a7)
	move.l 0x10(%a6), -(%a7)
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..CheckUpDown(%pc)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x12(%a7), %a7
	jmp (%a0)

CAtlasMap..RePlaceLabel:			| 0x1be94
	link.w %a6, #0xffdc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.w 0xc(%a6), %d4
	clr.w %d0
	move.w %d0, -0xa(%a6)
	move.w %d4, %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x12, %d0
	swap %d1
	mulu.w #0x12, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	lea.l 0xd2(%a0), %a0
	add.l %a0, %d0
	move.l %d0, -0x20(%a6)
	movea.l 0x12(%a6), %a2
	move.b 0x3c(%a2), %d0
	moveq #4,%d1
	cmp.b %d1, %d0
	beq.s L1bef0
	move.b 0x3c(%a2), %d0
	moveq #2,%d1
	cmp.b %d1, %d0
	beq.s L1bef0
	move.b 0x3c(%a2), %d0
	moveq #3,%d1
	cmp.b %d1, %d0
	bne.w L1bf92
L1bef0:
	movea.l %a4, %a2
	lea.l 0x12da(%a2), %a2
	move.l %a2, -0x8(%a6)
	movea.l %a4, %a0
	lea.l 0x12e2(%a0), %a0
	move.l (%a2)+, (%a0)+
	move.l (%a2)+, (%a0)+
	movea.l -0x20(%a6), %a2
	move.w (%a2), %d0
	sub.w 0xe(%a2), %d0
	movea.l -0x8(%a6), %a0
	move.w %d0, (%a0)
	move.w 0x2(%a2), %d0
	sub.w 0xe(%a2), %d0
	movea.l %a4, %a0
	move.w %d0, 0x12dc(%a0)
	move.w (%a2), %d0
	add.w 0xe(%a2), %d0
	addq.w #0x1, %d0
	move.w %d0, 0x12de(%a0)
	move.w 0x2(%a2), %d0
	add.w 0xe(%a2), %d0
	move.w %d0, 0x12e0(%a0)
	clr.w %d0
	move.w %d0, 0x15fe(%a0)
	moveq #2,%d0
	move.w %d0, 0x15fa(%a0)
	movea.l 0xe(%a6), %a3
	move.w 0x4(%a3), %d0
	ext.l %d0
	move.w (%a3), %d1
	ext.l %d1
	sub.l %d1, %d0
	asr.l #0x1, %d0
	move.w %d0, -0x24(%a6)
	move.w 0x6(%a3), %d1
	ext.l %d1
	move.w 0x2(%a3), %d2
	ext.l %d2
	sub.l %d2, %d1
	asr.l #0x1, %d1
	move.w %d1, -0x22(%a6)
	move.w (%a2), %d2
	sub.w %d0, %d2
	move.w %d2, (%a3)
	move.w 0x2(%a2), %d2
	sub.w %d1, %d2
	move.w %d2, 0x2(%a3)
	move.w (%a2), %d2
	add.w %d0, %d2
	move.w %d2, 0x4(%a3)
	move.w 0x2(%a2), %d0
	add.w %d1, %d0
	move.w %d0, 0x6(%a3)
L1bf92:
	movea.l %a4, %a2
	move.w 0x15fe(%a2), %d3
	ext.l %d3
	move.l %d3, -0x4(%a6)
	asl.l #0x3, %d3
	lea.l 0x12da(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w 0x2(%a0), %d0
	move.w %d0, %d5
	move.l -0x4(%a6), %d0
	asl.l #0x3, %d0
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w 0x6(%a0), %d0
	move.w %d0, %d6
	movea.l 0xe(%a6), %a2
	move.w (%a2), %d0
	move.w %d0, %d7
	move.w #0x7fff, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, -0x1c(%a6)
	moveq #0,%d0
	move.l %d0, -0x18(%a6)
	move.l %a2, -(%a7)
	move.w %d4, -(%a7)
	movea.l -0x20(%a6), %a0
	move.l (%a0), -(%a7)
	pea.l -0x14(%a6)
	move.l %a4, -(%a7)
	jsr CAtlasMap..CheckLeftRight(%pc)
L1bfec:
	movea.l %a4, %a2
	move.w 0x2a(%a2), %d0
	movea.l 0xe(%a6), %a3
	move.w (%a3), %d3
	cmp.w %d3, %d0
	bgt.s L1c004
	move.w 0x2e(%a2), %d0
	cmp.w %d0, %d3
	ble.s L1c048
L1c004:
	move.w 0x2a(%a2), %d0
	move.w 0x4(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1c01c
	move.w 0x4(%a3), %d0
	move.w 0x2e(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1c048
L1c01c:
	move.w 0x2a(%a2), %d0
	cmp.w %d0, %d3
	bgt.s L1c030
	move.w 0x2a(%a2), %d0
	move.w 0x4(%a3), %d1
	cmp.w %d1, %d0
	ble.s L1c048
L1c030:
	move.w 0x2e(%a2), %d0
	cmp.w %d0, %d3
	bgt.w L1c23c
	move.w 0x2e(%a2), %d0
	move.w 0x4(%a3), %d1
	cmp.w %d1, %d0
	bgt.w L1c23c
L1c048:
	move.w 0x2c(%a2), %d0
	move.w 0x2(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1c060
	move.w 0x2(%a3), %d0
	move.w 0x30(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1c0ac
L1c060:
	move.w 0x2c(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1c078
	move.w 0x6(%a3), %d0
	move.w 0x30(%a2), %d1
	cmp.w %d1, %d0
	ble.s L1c0ac
L1c078:
	move.w 0x2(%a3), %d0
	move.w 0x2c(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L1c090
	move.w 0x2c(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	ble.s L1c0ac
L1c090:
	move.w 0x2(%a3), %d0
	move.w 0x30(%a2), %d1
	cmp.w %d1, %d0
	bgt.w L1c23c
	move.w 0x30(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	bgt.w L1c23c
L1c0ac:
	move.l -0x1c(%a6), %d0
	beq.s L1c0ba
	move.l -0x18(%a6), %d0
	bne.w L1c23c
L1c0ba:
	move.w -0xa(%a6), %d0
	addq.w #0x1, -0xa(%a6)
	moveq #80,%d1
	cmp.w %d1, %d0
	ble.s L1c0d2
	move.w #0xc8, -0xc(%a6)
	bra.w L1c23c
L1c0d2:
	move.l -0x18(%a6), %d0
	bne.w L1c182
	move.w %d7, %d3
	movea.l 0xe(%a6), %a2
	sub.w (%a2), %d3
	add.w 0x4(%a2), %d3
	move.w %d3, 0x4(%a2)
	move.w %d6, %d3
	addq.w #0x1, %d3
	sub.w 0x2(%a2), %d3
	add.w 0x6(%a2), %d3
	move.w %d3, 0x6(%a2)
	move.w %d7, (%a2)
	move.w %d6, %d0
	addq.w #0x1, %d0
	move.w %d0, 0x2(%a2)
	move.l %a2, -(%a7)
	move.w %d4, -(%a7)
	movea.l -0x20(%a6), %a0
	move.l (%a0), -(%a7)
	pea.l -0x14(%a6)
	move.l %a4, -(%a7)
	jsr CAtlasMap..GoodChoice(%pc)
	tst.l %d0
	beq.s L1c124
	moveq #1,%d0
	move.l %d0, -0x18(%a6)
	bra.s L1c182
L1c124:
	movea.l %a4, %a2
	move.w 0x15fe(%a2), %d0
	ext.l %d0
	asl.l #0x3, %d0
	lea.l 0x12da(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w 0x6(%a0), %d0
	cmp.w %d6, %d0
	bne.s L1c146
	moveq #1,%d0
	move.l %d0, -0x18(%a6)
	bra.s L1c182
L1c146:
	movea.l %a4, %a2
	move.w 0x15fe(%a2), %d0
	ext.l %d0
	asl.l #0x3, %d0
	lea.l 0x12da(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w 0x6(%a0), %d0
	move.w %d0, %d6
	move.l 0xe(%a6), -(%a7)
	move.w %d4, -(%a7)
	movea.l -0x20(%a6), %a0
	move.l (%a0), -(%a7)
	pea.l -0x14(%a6)
	move.l %a4, -(%a7)
	jsr CAtlasMap..CheckLeftRight(%pc)
	move.w %d6, %d0
	cmp.w -0xc(%a6), %d0
	ble.s L1c182
	moveq #1,%d0
	move.l %d0, -0x18(%a6)
L1c182:
	move.l -0x1c(%a6), %d0
	bne.w L1bfec
	move.w %d7, %d3
	movea.l 0xe(%a6), %a2
	sub.w (%a2), %d3
	add.w 0x4(%a2), %d3
	move.w %d3, 0x4(%a2)
	move.w %d5, %d3
	subq.w #0x1, %d3
	sub.w 0x2(%a2), %d3
	add.w 0x6(%a2), %d3
	move.w %d3, 0x6(%a2)
	move.w %d7, (%a2)
	move.w %d5, %d0
	subq.w #0x1, %d0
	move.w %d0, 0x2(%a2)
	move.l %a2, -(%a7)
	move.w %d4, -(%a7)
	movea.l -0x20(%a6), %a0
	move.l (%a0), -(%a7)
	pea.l -0x14(%a6)
	move.l %a4, -(%a7)
	jsr CAtlasMap..GoodChoice(%pc)
	tst.l %d0
	beq.s L1c1d6
	moveq #1,%d0
	move.l %d0, -0x1c(%a6)
	bra.w L1bfec
L1c1d6:
	movea.l %a4, %a2
	move.w 0x15fe(%a2), %d0
	ext.l %d0
	asl.l #0x3, %d0
	lea.l 0x12da(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
	cmp.w %d5, %d0
	bne.s L1c1fa
	moveq #1,%d0
	move.l %d0, -0x1c(%a6)
	bra.w L1bfec
L1c1fa:
	movea.l %a4, %a2
	move.w 0x15fe(%a2), %d0
	ext.l %d0
	asl.l #0x3, %d0
	lea.l 0x12da(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
	move.w %d0, %d5
	move.l 0xe(%a6), -(%a7)
	move.w %d4, -(%a7)
	movea.l -0x20(%a6), %a0
	move.l (%a0), -(%a7)
	pea.l -0x14(%a6)
	move.l %a4, -(%a7)
	jsr CAtlasMap..CheckLeftRight(%pc)
	move.w %d5, %d0
	cmp.w -0xc(%a6), %d0
	ble.w L1bfec
	moveq #1,%d0
	move.l %d0, -0x1c(%a6)
	bra.w L1bfec
L1c23c:
	cmpi.w #0xc8, -0xc(%a6)
	blt.s L1c248
	moveq #0,%d0
	bra.s L1c294
L1c248:
	lea.l -0x14(%a6), %a0
	movea.l 0xe(%a6), %a2
	move.l (%a0)+, (%a2)+
	move.l (%a0)+, (%a2)+
	movea.l %a4, %a2
	move.w -0xc(%a6), 0x15fc(%a2)
	movea.l 0xe(%a6), %a0
	move.w (%a0), %d0
	move.w 0x2a(%a2), %d1
	cmp.w %d1, %d0
	blt.s L1c292
	move.w 0x4(%a0), %d0
	move.w 0x2e(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L1c292
	move.w 0x2(%a0), %d0
	move.w 0x2c(%a2), %d1
	cmp.w %d1, %d0
	blt.s L1c292
	move.w 0x6(%a0), %d0
	move.w 0x30(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L1c292
	moveq #1,%d0
	bra.s L1c294
L1c292:
	moveq #0,%d0
L1c294:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xe(%a7), %a7
	jmp (%a0)

CAtlasMap..EasyCheck:			| 0x1c2a2
	link.w %a6, #0xfff0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.w 0xc(%a6), %d5
	moveq #0,%d0
	move.l %d0, %d7
	movea.l 0xe(%a6), %a2
	move.w (%a2), %d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ee(%a0), %a3
	move.w 0x2a(%a3), %d1
	cmp.w %d1, %d0
	blt.s L1c2f6
	move.w 0x4(%a2), %d0
	move.w 0x2e(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1c2f6
	move.w 0x2(%a2), %d0
	move.w 0x2c(%a3), %d1
	cmp.w %d1, %d0
	blt.s L1c2f6
	move.w 0x6(%a2), %d0
	move.w 0x30(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L1c2f6
	moveq #1,%d0
	move.l %d0, %d7
	bra.s L1c2fc
L1c2f6:
	moveq #0,%d0
	jmp L1c520(%pc)
L1c2fc:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ee(%a0), %a0
	lea.l 0xd2(%a0), %a0
	move.l %a0, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, %d6
L1c310:
	move.w %d5, %d0
	ext.l %d0
	cmp.l %d6, %d0
	ble.w L1c3ec
	movea.l -0xc(%a6), %a0
	tst.w 0x10(%a0)
	bne.s L1c328
	bra.w L1c3e0
L1c328:
	movea.l -0xc(%a6), %a2
	move.w 0x4(%a2), %d0
	subq.w #0x2, %d0
	move.w %d0, -0x8(%a6)
	move.w 0x6(%a2), %d0
	subq.w #0x1, %d0
	move.w %d0, -0x6(%a6)
	move.w 0x8(%a2), %d0
	addq.w #0x2, %d0
	move.w %d0, -0x4(%a6)
	move.w 0xa(%a2), %d0
	addq.w #0x1, %d0
	move.w %d0, -0x2(%a6)
	movea.l 0xe(%a6), %a2
	move.w (%a2), %d3
	move.w -0x8(%a6), %d4
	cmp.w %d4, %d3
	blt.s L1c368
	cmp.w -0x4(%a6), %d3
	ble.s L1c396
L1c368:
	move.w 0x4(%a2), %d1
	cmp.w %d4, %d1
	blt.s L1c37a
	move.w 0x4(%a2), %d1
	cmp.w -0x4(%a6), %d1
	ble.s L1c396
L1c37a:
	cmp.w %d4, %d3
	bgt.s L1c386
	move.w 0x4(%a2), %d1
	cmp.w %d4, %d1
	bge.s L1c396
L1c386:
	move.w -0x4(%a6), %d4
	cmp.w %d4, %d3
	bgt.s L1c3e0
	move.w 0x4(%a2), %d1
	cmp.w %d4, %d1
	blt.s L1c3e0
L1c396:
	move.w 0x2(%a2), %d1
	move.w -0x6(%a6), %d3
	cmp.w %d3, %d1
	blt.s L1c3aa
	move.w 0x2(%a2), %d1
	cmp.w %d0, %d1
	ble.s L1c3da
L1c3aa:
	move.w 0x6(%a2), %d1
	cmp.w %d3, %d1
	blt.s L1c3ba
	move.w 0x6(%a2), %d1
	cmp.w %d0, %d1
	ble.s L1c3da
L1c3ba:
	move.w 0x2(%a2), %d1
	cmp.w %d3, %d1
	bgt.s L1c3ca
	move.w 0x6(%a2), %d1
	cmp.w %d3, %d1
	bge.s L1c3da
L1c3ca:
	move.w 0x2(%a2), %d1
	cmp.w %d0, %d1
	bgt.s L1c3e0
	move.w 0x6(%a2), %d1
	cmp.w %d0, %d1
	blt.s L1c3e0
L1c3da:
	moveq #0,%d0
	move.l %d0, %d7
	bra.s L1c3ec
L1c3e0:
	addq.l #0x1, %d6
	moveq #18,%d0
	add.l %d0, -0xc(%a6)
	bra.w L1c310
L1c3ec:
	move.l %d7, %d0
	bne.s L1c3f6
	move.l %d7, %d0
	jmp L1c520(%pc)
L1c3f6:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ee(%a0), %a0
	lea.l 0xd2(%a0), %a0
	move.l %a0, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, %d6
L1c40a:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ee(%a0), %a0
	move.w 0x12d2(%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	ble.w L1c51e
	movea.l -0xc(%a6), %a2
	tst.w 0x10(%a2)
	beq.s L1c42e
	move.w 0xe(%a2), %d0
	bgt.s L1c432
L1c42e:
	bra.w L1c512
L1c432:
	move.w %d5, %d0
	ext.l %d0
	cmp.l %d6, %d0
	bne.s L1c442
	moveq #0,%d0
	move.l %d0, -0x10(%a6)
	bra.s L1c448
L1c442:
	moveq #0,%d0
	move.l %d0, -0x10(%a6)
L1c448:
	movea.l -0xc(%a6), %a2
	move.w 0xe(%a2), %d0
	ext.l %d0
	add.l -0x10(%a6), %d0
	move.l %d0, -0x10(%a6)
	move.w (%a2), %d0
	sub.w -0xe(%a6), %d0
	move.w %d0, -0x8(%a6)
	move.w 0x2(%a2), %d0
	sub.w -0xe(%a6), %d0
	move.w %d0, -0x6(%a6)
	move.w (%a2), %d0
	add.w -0xe(%a6), %d0
	move.w %d0, -0x4(%a6)
	move.w 0x2(%a2), %d0
	add.w -0xe(%a6), %d0
	move.w %d0, -0x2(%a6)
	movea.l 0xe(%a6), %a2
	move.w (%a2), %d3
	move.w -0x8(%a6), %d4
	cmp.w %d4, %d3
	blt.s L1c49a
	cmp.w -0x4(%a6), %d3
	ble.s L1c4c8
L1c49a:
	move.w 0x4(%a2), %d1
	cmp.w %d4, %d1
	blt.s L1c4ac
	move.w 0x4(%a2), %d1
	cmp.w -0x4(%a6), %d1
	ble.s L1c4c8
L1c4ac:
	cmp.w %d4, %d3
	bgt.s L1c4b8
	move.w 0x4(%a2), %d1
	cmp.w %d4, %d1
	bge.s L1c4c8
L1c4b8:
	move.w -0x4(%a6), %d4
	cmp.w %d4, %d3
	bgt.s L1c512
	move.w 0x4(%a2), %d1
	cmp.w %d4, %d1
	blt.s L1c512
L1c4c8:
	move.w 0x2(%a2), %d1
	move.w -0x6(%a6), %d3
	cmp.w %d3, %d1
	blt.s L1c4dc
	move.w 0x2(%a2), %d1
	cmp.w %d0, %d1
	ble.s L1c50c
L1c4dc:
	move.w 0x6(%a2), %d1
	cmp.w %d3, %d1
	blt.s L1c4ec
	move.w 0x6(%a2), %d1
	cmp.w %d0, %d1
	ble.s L1c50c
L1c4ec:
	move.w 0x2(%a2), %d1
	cmp.w %d3, %d1
	bgt.s L1c4fc
	move.w 0x6(%a2), %d1
	cmp.w %d3, %d1
	bge.s L1c50c
L1c4fc:
	move.w 0x2(%a2), %d1
	cmp.w %d0, %d1
	bgt.s L1c512
	move.w 0x6(%a2), %d1
	cmp.w %d0, %d1
	blt.s L1c512
L1c50c:
	moveq #0,%d0
	move.l %d0, %d7
	bra.s L1c51e
L1c512:
	addq.l #0x1, %d6
	moveq #18,%d0
	add.l %d0, -0xc(%a6)
	bra.w L1c40a
L1c51e:
	move.l %d7, %d0
L1c520:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xa(%a7), %a7
	jmp (%a0)

CAtlasMap..EasyRePlaceLabel:			| 0x1c52e
	link.w %a6, #0xffc0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.w 0xc(%a6), %d5
	movea.l 0xe(%a6), %a4
	clr.w %d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ee(%a0), %a0
	move.w %d0, 0x15fc(%a0)
	movea.l %a4, %a2
	move.w 0x4(%a2), %d0
	ext.l %d0
	move.w (%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, %d6
	move.w 0x6(%a2), %d1
	ext.l %d1
	move.w 0x2(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	move.l %d1, %d7
	move.w %d5, %d2
	ext.l %d2
	move.l %d2, %d3
	mulu.w #0x12, %d2
	swap %d3
	mulu.w #0x12, %d3
	swap %d3
	clr.w %d3
	add.l %d3, %d2
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ee(%a0), %a0
	lea.l 0xd2(%a0), %a0
	add.l %a0, %d2
	move.l %d2, -0x34(%a6)
	movea.l %d2, %a0
	move.w (%a0), %d3
	ext.l %d3
	move.w 0xe(%a0), %d4
	ext.l %d4
	add.l %d4, %d3
	move.l %d3, -0x30(%a6)
	move.w 0x2(%a0), %d4
	ext.l %d4
	sub.l %d1, %d4
	move.l %d4, -0x18(%a6)
	move.l %d3, -0x2c(%a6)
	move.w 0x2(%a0), %d3
	ext.l %d3
	move.l %d3, -0x14(%a6)
	move.w (%a0), %d3
	ext.l %d3
	move.w 0xe(%a0), %d4
	ext.l %d4
	sub.l %d4, %d3
	sub.l %d0, %d3
	move.l %d3, -0x28(%a6)
	move.w 0x2(%a0), %d4
	ext.l %d4
	sub.l %d1, %d4
	move.l %d4, -0x10(%a6)
	move.l %d3, -0x24(%a6)
	move.w 0x2(%a0), %d3
	ext.l %d3
	move.l %d3, -0xc(%a6)
	move.w (%a0), %d3
	ext.l %d3
	asr.l #0x1, %d0
	sub.l %d0, %d3
	move.l %d3, -0x20(%a6)
	move.w 0x2(%a0), %d0
	ext.l %d0
	move.w 0xe(%a0), %d4
	ext.l %d4
	sub.l %d4, %d0
	sub.l %d1, %d0
	move.l %d0, -0x8(%a6)
	move.l %d3, -0x1c(%a6)
	move.w 0x2(%a0), %d0
	ext.l %d0
	move.w 0xe(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -0x4(%a6)
	move.l %d6, %d0
	moveq #6,%d1
	jsr JT.LMODT(%a5)
	move.l %d0, -0x3c(%a6)
	moveq #0,%d0
	move.l %d0, -0x40(%a6)
L1c638:
	cmpi.l #0x6, -0x40(%a6)
	bge.s L1c69e
	move.l -0x3c(%a6), %d0
	moveq #6,%d1
	jsr JT.LMODT(%a5)
	move.l %d0, -0x38(%a6)
	asl.l #0x2, %d0
	lea.l -0x30(%a6), %a0
	move.l (%a0, %d0.w), %d0
	movea.l %a4, %a2
	move.w %d0, (%a2)
	move.l -0x38(%a6), %d0
	asl.l #0x2, %d0
	lea.l -0x18(%a6), %a0
	move.l (%a0, %d0.w), %d0
	move.w %d0, 0x2(%a2)
	move.w (%a2), %d0
	add.w %d6, %d0
	move.w %d0, 0x4(%a2)
	move.w 0x2(%a2), %d0
	add.w %d7, %d0
	move.w %d0, 0x6(%a2)
	move.l %a2, -(%a7)
	move.w %d5, -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..EasyCheck(%pc)
	tst.l %d0
	beq.s L1c694
	moveq #1,%d0
	bra.s L1c6a0
L1c694:
	addq.l #0x1, -0x40(%a6)
	addq.l #0x1, -0x3c(%a6)
	bra.s L1c638
L1c69e:
	moveq #0,%d0
L1c6a0:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xe(%a7), %a7
	jmp (%a0)

CAtlasMap..DrawLabels:			| 0x1c6ae
	link.w %a6, #0xffb4
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a0
	tst.l 0x5e(%a0)
	bne.s L1c6c8
	moveq #1,%d0
	jmp L1cde2(%pc)
L1c6c8:
	clr.w %d0
	move.w %d0, %d5
	movea.l %a4, %a0
	lea.l 0xd2(%a0), %a0
	move.l %a0, -0x2c(%a6)
L1c6d6:
	movea.l %a4, %a0
	move.w 0x12d2(%a0), %d0
	cmp.w %d5, %d0
	ble.w L1c7b4
	movea.l -0x2c(%a6), %a0
	move.w 0xc(%a0), %d0
	bpl.s L1c6fa
	clr.w %d0
	movea.l -0x2c(%a6), %a0
	move.w %d0, 0xe(%a0)
	bra.w L1c7a8
L1c6fa:
	movea.l -0x2c(%a6), %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	add.l 0x94(%a0), %d0
	move.l %d0, -0x30(%a6)
	movea.l %d0, %a0
	move.b 0x3c(%a0), %d0
	ext.w %d0
	ext.l %d0
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L1c73e
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L1c74a
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L1c774
	bra.s L1c79e
L1c73e:
	moveq #1,%d0
	movea.l -0x2c(%a6), %a0
	move.w %d0, 0xe(%a0)
	bra.s L1c7a8
L1c74a:
	moveq #4,%d0
	movea.l -0x2c(%a6), %a0
	move.w %d0, 0xe(%a0)
	movea.l %a4, %a2
	move.w 0x20(%a2), %d0
	moveq #3,%d1
	cmp.w %d1, %d0
	blt.s L1c7a8
	move.w 0x20(%a2), %d0
	moveq #5,%d1
	cmp.w %d1, %d0
	bgt.s L1c7a8
	movea.l -0x2c(%a6), %a0
	subq.w #0x1, 0xe(%a0)
	bra.s L1c7a8
L1c774:
	moveq #3,%d0
	movea.l -0x2c(%a6), %a0
	move.w %d0, 0xe(%a0)
	movea.l %a4, %a2
	move.w 0x20(%a2), %d0
	moveq #3,%d1
	cmp.w %d1, %d0
	blt.s L1c7a8
	move.w 0x20(%a2), %d0
	moveq #5,%d1
	cmp.w %d1, %d0
	bgt.s L1c7a8
	movea.l -0x2c(%a6), %a0
	subq.w #0x1, 0xe(%a0)
	bra.s L1c7a8
L1c79e:
	clr.w %d0
	movea.l -0x2c(%a6), %a0
	move.w %d0, 0xe(%a0)
L1c7a8:
	addq.w #0x1, %d5
	moveq #18,%d0
	add.l %d0, -0x2c(%a6)
	bra.w L1c6d6
L1c7b4:
	movea.l %a4, %a0
	lea.l 0xd2(%a0), %a0
	move.l %a0, -0x2c(%a6)
	clr.w %d0
	move.w %d0, %d5
L1c7c2:
	movea.l %a4, %a0
	move.w 0x12d2(%a0), %d0
	cmp.w %d5, %d0
	ble.w L1cde0
	movea.l -0x2c(%a6), %a0
	tst.w 0x10(%a0)
	bne.s L1c7dc
	bra.w L1cdd4
L1c7dc:
	movea.l -0x2c(%a6), %a0
	move.w 0xc(%a0), %d0
	bpl.s L1c7ea
	bra.w L1cdd4
L1c7ea:
	movea.l -0x2c(%a6), %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x3e, %d0
	swap %d1
	mulu.w #0x3e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	add.l 0x94(%a0), %d0
	move.l %d0, -0x30(%a6)
	movea.l %d0, %a0
	move.b 0x3c(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.s L1c824
	moveq #20,%d0
	move.l %d0, -0x4(%a6)
	bra.s L1c84a
L1c824:
	movea.l -0x30(%a6), %a2
	move.b 0x3c(%a2), %d0
	moveq #2,%d1
	cmp.b %d1, %d0
	beq.s L1c83c
	move.b 0x3c(%a2), %d0
	moveq #3,%d1
	cmp.b %d1, %d0
	bne.s L1c844
L1c83c:
	moveq #10,%d0
	move.l %d0, -0x4(%a6)
	bra.s L1c84a
L1c844:
	moveq #0,%d0
	move.l %d0, -0x4(%a6)
L1c84a:
	movea.l %a4, %a0
	movea.l 0x90(%a0), %a0
	movea.l -0x30(%a6), %a2
	move.w 0x36(%a2), %d1
	moveq #0,%d0
	move.w %d1, %d0
	adda.l %d0, %a0
	move.l %a0, -0x4c(%a6)
	move.b (%a0), %d0
	ext.w %d0
	andi.w #0xff, %d0
	move.w %d0, %d4
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	pea.l -0x44(%a6)
	jsr JT.strncpy(%a5)
	lea.l 0xc(%a7), %a7
	clr.b -0x3c(%a6)
	move.l -0x4c(%a6), -(%a7)
	pea.l -0x38(%a6)
	pea.l -0x34(%a6)
	jsr GetTextExtent(%pc)
	move.l -0x38(%a6), %d0
	asr.l #0x1, %d0
	move.l %d0, -0x38(%a6)
	move.l -0x34(%a6), %d0
	asr.l #0x1, %d0
	move.l %d0, -0x34(%a6)
	move.l -0x2c(%a6), %d3
	move.l %d3, -0x28(%a6)
	movea.l -0x2c(%a6), %a0
	addq.w #0x4, %a0
	move.l %a0, -0x24(%a6)
	movea.l %d3, %a0
	move.w (%a0), %d0
	sub.w -0x36(%a6), %d0
	move.w %d0, -0x20(%a6)
	move.w 0x2(%a0), %d0
	sub.w -0x32(%a6), %d0
	move.w %d0, -0x1e(%a6)
	move.w (%a0), %d0
	add.w -0x36(%a6), %d0
	move.w %d0, -0x1c(%a6)
	move.w 0x2(%a0), %d0
	add.w -0x32(%a6), %d0
	move.w %d0, -0x1a(%a6)
	move.b 0x3c(%a2), %d0
	moveq #4,%d1
	cmp.b %d1, %d0
	beq.s L1c906
	move.b 0x3c(%a2), %d0
	moveq #2,%d1
	cmp.b %d1, %d0
	beq.s L1c906
	move.b 0x3c(%a2), %d0
	moveq #3,%d1
	cmp.b %d1, %d0
	bne.w L1c9dc
L1c906:
	move.w %d4, %d0
	ext.l %d0
	divs.w #0x4, %d0
	swap %d0
	ext.l %d0
	beq.s L1c92c
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L1c958
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L1c984
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L1c9b2
	bra.w L1c9dc
L1c92c:
	movea.l -0x2c(%a6), %a2
	move.w 0xe(%a2), %d0
	ext.l %d0
	add.l -0x34(%a6), %d0
	move.l %d0, -(%a7)
	move.w 0xe(%a2), %d0
	ext.l %d0
	add.l -0x38(%a6), %d0
	move.l %d0, -(%a7)
	pea.l -0x20(%a6)
	jsr JT.OffsetRect(%a5)
	lea.l 0xc(%a7), %a7
	bra.w L1c9dc
L1c958:
	movea.l -0x2c(%a6), %a2
	move.w 0xe(%a2), %d0
	ext.l %d0
	add.l -0x34(%a6), %d0
	move.l %d0, -(%a7)
	move.w 0xe(%a2), %d0
	ext.l %d0
	add.l -0x38(%a6), %d0
	neg.l %d0
	move.l %d0, -(%a7)
	pea.l -0x20(%a6)
	jsr JT.OffsetRect(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L1c9dc
L1c984:
	movea.l -0x2c(%a6), %a2
	move.w 0xe(%a2), %d0
	ext.l %d0
	add.l -0x34(%a6), %d0
	neg.l %d0
	move.l %d0, -(%a7)
	move.w 0xe(%a2), %d0
	ext.l %d0
	add.l -0x38(%a6), %d0
	neg.l %d0
	move.l %d0, -(%a7)
	pea.l -0x20(%a6)
	jsr JT.OffsetRect(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L1c9dc
L1c9b2:
	movea.l -0x2c(%a6), %a2
	move.w 0xe(%a2), %d0
	ext.l %d0
	add.l -0x34(%a6), %d0
	neg.l %d0
	move.l %d0, -(%a7)
	move.w 0xe(%a2), %d0
	ext.l %d0
	add.l -0x38(%a6), %d0
	move.l %d0, -(%a7)
	pea.l -0x20(%a6)
	jsr JT.OffsetRect(%a5)
	lea.l 0xc(%a7), %a7
L1c9dc:
	clr.w %d0
	movea.l %a4, %a2
	move.w %d0, 0x15fa(%a2)
	clr.w %d0
	move.w %d0, 0x15fe(%a2)
	move.w 0x2a(%a2), %d0
	cmp.w -0x20(%a6), %d0
	bgt.s L1ca16
	move.w 0x2e(%a2), %d0
	cmp.w -0x1c(%a6), %d0
	blt.s L1ca16
	move.w 0x2c(%a2), %d0
	cmp.w -0x1e(%a6), %d0
	bgt.s L1ca16
	move.w 0x30(%a2), %d0
	cmp.w -0x1a(%a6), %d0
	blt.s L1ca16
	moveq #0,%d0
	bra.s L1ca18
L1ca16:
	moveq #1,%d0
L1ca18:
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, %d6
	tst.l %d0
	bne.s L1ca32
	clr.w %d0
	movea.l -0x2c(%a6), %a0
	move.w %d0, 0x10(%a0)
	bra.w L1cdd4
L1ca32:
	pea.l -0x20(%a6)
	move.w %d5, -(%a7)
	move.l %a4, -(%a7)
	jsr CAtlasMap..ObstacleEncountered(%pc)
	tst.l %d0
	beq.w L1cae4
	lea.l -0x20(%a6), %a0
	lea.l -0x10(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.l -0x30(%a6), -(%a7)
	pea.l -0x10(%a6)
	move.w %d5, -(%a7)
	move.l %a4, -(%a7)
	jsr CAtlasMap..EasyRePlaceLabel(%pc)
	move.l %d0, %d6
	tst.l %d0
	beq.s L1ca74
	lea.l -0x10(%a6), %a0
	lea.l -0x20(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	bra.s L1ca86
L1ca74:
	move.l -0x30(%a6), -(%a7)
	pea.l -0x20(%a6)
	move.w %d5, -(%a7)
	move.l %a4, -(%a7)
	jsr CAtlasMap..RePlaceLabel(%pc)
	move.l %d0, %d6
L1ca86:
	move.l %d6, %d0
	beq.s L1cae4
	movea.l -0x30(%a6), %a2
	move.b 0x3c(%a2), %d0
	moveq #4,%d1
	cmp.b %d1, %d0
	beq.s L1cad4
	move.b 0x3c(%a2), %d0
	moveq #2,%d1
	cmp.b %d1, %d0
	beq.s L1cad4
	move.b 0x3c(%a2), %d0
	moveq #3,%d1
	cmp.b %d1, %d0
	beq.s L1cad4
	move.b 0x3c(%a2), %d0
	moveq #5,%d1
	cmp.b %d1, %d0
	beq.s L1cad4
	move.b 0x3c(%a2), %d0
	moveq #6,%d1
	cmp.b %d1, %d0
	beq.s L1cad4
	move.b 0x3c(%a2), %d0
	moveq #8,%d1
	cmp.b %d1, %d0
	beq.s L1cad4
	move.b 0x3c(%a2), %d0
	moveq #10,%d1
	cmp.b %d1, %d0
	bne.s L1cae4
L1cad4:
	movea.l %a4, %a0
	move.w 0x15fc(%a0), %d0
	moveq #15,%d1
	cmp.w %d1, %d0
	blt.s L1cae4
	moveq #0,%d0
	move.l %d0, %d6
L1cae4:
	move.l %d6, %d0
	beq.w L1cdca
	movea.l -0x28(%a6), %a2
	move.w (%a2), %d0
	ext.l %d0
	movea.l %a4, %a0
	movea.l 0x1600(%a0), %a3
	movea.l 0xc(%a3), %a0
	move.w 0x12(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, %d7
	move.w 0x2(%a2), %d0
	ext.l %d0
	movea.l 0xc(%a3), %a0
	move.w 0x14(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -0x8(%a6)
	movea.l -0x30(%a6), %a0
	move.b 0x3c(%a0), %d0
	ext.w %d0
	ext.l %d0
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L1cb40
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L1cb9e
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L1cc86
	bra.w L1cd6a
L1cb40:
	move.l #0x118, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreatePort(%a5)
	clr.w %d0
	move.w %d0, -0x18(%a6)
	clr.w %d0
	move.w %d0, -0x16(%a6)
	moveq #4,%d0
	move.w %d0, -0x14(%a6)
	moveq #4,%d0
	move.w %d0, -0x12(%a6)
	move.l %d7, %d0
	subq.l #0x2, %d0
	move.l %d0, %d7
	move.l -0x8(%a6), %d1
	subq.l #0x2, %d1
	move.l %d1, -0x8(%a6)
	clr.l -(%a7)
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	pea.l -0x18(%a6)
	movea.l %a4, %a0
	movea.l 0x1600(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l G.2f38(%a5), %a0
	move.l 0x31c(%a0), -(%a7)
	jsr JT.GpCopyTr(%a5)
	lea.l 0x18(%a7), %a7
	bra.w L1cd6a
L1cb9e:
	movea.l %a4, %a2
	move.w 0x20(%a2), %d0
	moveq #3,%d1
	cmp.w %d1, %d0
	blt.s L1cbc4
	move.w 0x20(%a2), %d0
	moveq #5,%d1
	cmp.w %d1, %d0
	bgt.s L1cbc4
	move.l #0x11b, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreatePort(%a5)
	bra.s L1cbd2
L1cbc4:
	move.l #0x11c, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreatePort(%a5)
L1cbd2:
	movea.l %a4, %a2
	move.w 0x20(%a2), %d0
	moveq #3,%d1
	cmp.w %d1, %d0
	blt.s L1cc34
	move.w 0x20(%a2), %d0
	moveq #5,%d1
	cmp.w %d1, %d0
	bgt.s L1cc34
	clr.w %d0
	move.w %d0, -0x18(%a6)
	clr.w %d0
	move.w %d0, -0x16(%a6)
	movea.l G.2f38(%a5), %a2
	lea.l 0x31c(%a2), %a2
	movea.l (%a2), %a0
	move.w 0xc(%a0), %d0
	move.w %d0, -0x14(%a6)
	movea.l (%a2), %a0
	move.w 0xe(%a0), %d0
	move.w %d0, -0x12(%a6)
	move.l %d7, %d0
	movea.l (%a2), %a2
	move.w 0xc(%a2), %d1
	ext.l %d1
	asr.l #0x1, %d1
	sub.l %d1, %d0
	move.l %d0, %d7
	move.l -0x8(%a6), %d0
	move.w 0xe(%a2), %d1
	ext.l %d1
	asr.l #0x1, %d1
	sub.l %d1, %d0
	move.l %d0, -0x8(%a6)
	bra.s L1cc5c
L1cc34:
	clr.w %d0
	move.w %d0, -0x18(%a6)
	clr.w %d0
	move.w %d0, -0x16(%a6)
	moveq #13,%d0
	move.w %d0, -0x14(%a6)
	moveq #10,%d0
	move.w %d0, -0x12(%a6)
	move.l %d7, %d0
	subq.l #0x6, %d0
	move.l %d0, %d7
	move.l -0x8(%a6), %d0
	subq.l #0x5, %d0
	move.l %d0, -0x8(%a6)
L1cc5c:
	clr.l -(%a7)
	move.l -0x8(%a6), -(%a7)
	move.l %d7, -(%a7)
	pea.l -0x18(%a6)
	movea.l %a4, %a0
	movea.l 0x1600(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l G.2f38(%a5), %a0
	move.l 0x31c(%a0), -(%a7)
	jsr JT.GpCopyTr(%a5)
	lea.l 0x18(%a7), %a7
	bra.w L1cd6a
L1cc86:
	movea.l %a4, %a2
	move.w 0x20(%a2), %d0
	moveq #3,%d1
	cmp.w %d1, %d0
	blt.s L1ccac
	move.w 0x20(%a2), %d0
	moveq #5,%d1
	cmp.w %d1, %d0
	bgt.s L1ccac
	move.l #0x119, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreatePort(%a5)
	bra.s L1ccba
L1ccac:
	move.l #0x11a, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreatePort(%a5)
L1ccba:
	movea.l %a4, %a2
	move.w 0x20(%a2), %d0
	moveq #3,%d1
	cmp.w %d1, %d0
	blt.s L1cd1c
	move.w 0x20(%a2), %d0
	moveq #5,%d1
	cmp.w %d1, %d0
	bgt.s L1cd1c
	clr.w %d0
	move.w %d0, -0x18(%a6)
	clr.w %d0
	move.w %d0, -0x16(%a6)
	movea.l G.2f38(%a5), %a2
	lea.l 0x31c(%a2), %a2
	movea.l (%a2), %a0
	move.w 0xc(%a0), %d0
	move.w %d0, -0x14(%a6)
	movea.l (%a2), %a0
	move.w 0xe(%a0), %d0
	move.w %d0, -0x12(%a6)
	move.l %d7, %d0
	movea.l (%a2), %a2
	move.w 0xc(%a2), %d1
	ext.l %d1
	asr.l #0x1, %d1
	sub.l %d1, %d0
	move.l %d0, %d7
	move.l -0x8(%a6), %d0
	move.w 0xe(%a2), %d1
	ext.l %d1
	asr.l #0x1, %d1
	sub.l %d1, %d0
	move.l %d0, -0x8(%a6)
	bra.s L1cd44
L1cd1c:
	clr.w %d0
	move.w %d0, -0x18(%a6)
	clr.w %d0
	move.w %d0, -0x16(%a6)
	moveq #11,%d0
	move.w %d0, -0x14(%a6)
	moveq #9,%d0
	move.w %d0, -0x12(%a6)
	move.l %d7, %d0
	subq.l #0x5, %d0
	move.l %d0, %d7
	move.l -0x8(%a6), %d0
	subq.l #0x4, %d0
	move.l %d0, -0x8(%a6)
L1cd44:
	clr.l -(%a7)
	move.l -0x8(%a6), -(%a7)
	move.l %d7, -(%a7)
	pea.l -0x18(%a6)
	movea.l %a4, %a0
	movea.l 0x1600(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l G.2f38(%a5), %a0
	move.l 0x31c(%a0), -(%a7)
	jsr JT.GpCopyTr(%a5)
	lea.l 0x18(%a7), %a7
L1cd6a:
	movea.l -0x24(%a6), %a2
	move.w -0x20(%a6), (%a2)
	move.w -0x1e(%a6), 0x2(%a2)
	move.w -0x1c(%a6), 0x4(%a2)
	move.w -0x1a(%a6), 0x6(%a2)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l -0x4c(%a6), -(%a7)
	move.w (%a2), %d0
	ext.l %d0
	movea.l %a4, %a0
	movea.l 0x1600(%a0), %a3
	movea.l 0xc(%a3), %a0
	move.w 0x12(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.w 0x2(%a2), %d0
	ext.l %d0
	movea.l 0xc(%a3), %a0
	move.w 0x14(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	jsr MapDrawText(%pc)
	bra.s L1cdd4
L1cdca:
	clr.w %d0
	movea.l -0x2c(%a6), %a0
	move.w %d0, 0x10(%a0)
L1cdd4:
	addq.w #0x1, %d5
	moveq #18,%d0
	add.l %d0, -0x2c(%a6)
	bra.w L1c7c2
L1cde0:
	moveq #1,%d0
L1cde2:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
