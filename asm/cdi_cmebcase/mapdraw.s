NewRecHFill:			| 0x1d370
	link.w %a6, #0xfff8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	move.l 0x8(%a6), %d3
	move.l 0xc(%a6), %d4
	movea.l 0x10(%a6), %a3
	movea.l %a3, %a4
	addq.l #0x1, G.338a(%a5)
	move.l G.35c8(%a5), %d0
	movea.l %d0, %a2
	jsr JT.GetStackAddr(%a5)
	move.l %d0, %d1
	move.l %a2, %d0
	sub.l %d1, %d0
	move.l %d0, -0x4(%a6)
	cmp.l G.35cc(%a5), %d0
	ble.s L1d3a8
	move.l %d0, G.35cc(%a5)
L1d3a8:
	move.l -0x4(%a6), %d0
	cmp.l G.35d0(%a5), %d0
	ble.s L1d3b8
	moveq #-1,%d0
	jmp L1d4f6(%pc)
L1d3b8:
	movea.l %a4, %a0
	move.b (%a0), %d0
	moveq #18,%d1
	cmp.b %d1, %d0
	beq.s L1d3c8
	moveq #0,%d0
	jmp L1d4f6(%pc)
L1d3c8:
	movea.l %a3, %a4
	move.l %d4, %d6
L1d3cc:
	move.w G.337e(%a5), %d0
	ext.l %d0
	cmp.l %d6, %d0
	ble.s L1d3ee
	movea.l %a4, %a0
	move.b (%a0), %d0
	moveq #18,%d1
	cmp.b %d1, %d0
	beq.s L1d3e2
	bra.s L1d3ee
L1d3e2:
	movea.l %a4, %a0
	move.b #0x14, (%a0)
	addq.l #0x1, %d6
	addq.w #0x1, %a4
	bra.s L1d3cc
L1d3ee:
	movea.l %a3, %a0
	subq.w #0x1, %a0
	movea.l %a0, %a4
	move.l %d4, %d0
	subq.l #0x1, %d0
	move.l %d0, %d7
L1d3fa:
	move.w G.3382(%a5), %d0
	ext.l %d0
	cmp.l %d7, %d0
	bgt.s L1d41c
	movea.l %a4, %a0
	move.b (%a0), %d0
	moveq #18,%d1
	cmp.b %d1, %d0
	beq.s L1d410
	bra.s L1d41c
L1d410:
	movea.l %a4, %a0
	move.b #0x14, (%a0)
	subq.l #0x1, %d7
	subq.w #0x1, %a4
	bra.s L1d3fa
L1d41c:
	move.w G.3380(%a5), %d0
	ext.l %d0
	cmp.l %d3, %d0
	bge.s L1d486
	movea.l %a3, %a4
	move.l %d4, %d5
L1d42a:
	move.l %d5, %d0
	cmp.l %d6, %d0
	bge.s L1d452
	movea.l %a4, %a2
	suba.l G.3386(%a5), %a2
	move.b (%a2), %d0
	moveq #18,%d1
	cmp.b %d1, %d0
	bne.s L1d44c
	move.l %a2, -(%a7)
	move.l %d5, -(%a7)
	move.l %d3, %d0
	subq.l #0x1, %d0
	move.l %d0, -(%a7)
	jsr NewRecHFill(%pc)
L1d44c:
	addq.l #0x1, %d5
	addq.w #0x1, %a4
	bra.s L1d42a
L1d452:
	movea.l %a3, %a0
	subq.w #0x1, %a0
	movea.l %a0, %a4
	move.l %d4, %d0
	subq.l #0x1, %d0
	move.l %d0, %d5
L1d45e:
	move.l %d5, %d0
	cmp.l %d7, %d0
	ble.s L1d486
	movea.l %a4, %a2
	suba.l G.3386(%a5), %a2
	move.b (%a2), %d0
	moveq #18,%d1
	cmp.b %d1, %d0
	bne.s L1d480
	move.l %a2, -(%a7)
	move.l %d5, -(%a7)
	move.l %d3, %d0
	subq.l #0x1, %d0
	move.l %d0, -(%a7)
	jsr NewRecHFill(%pc)
L1d480:
	subq.l #0x1, %d5
	subq.w #0x1, %a4
	bra.s L1d45e
L1d486:
	move.l %d3, %d0
	addq.l #0x1, %d0
	move.w G.337c(%a5), %d1
	ext.l %d1
	cmp.l %d1, %d0
	bge.s L1d4f4
	movea.l %a3, %a4
	move.l %d4, %d5
L1d498:
	move.l %d5, %d0
	cmp.l %d6, %d0
	bge.s L1d4c0
	movea.l %a4, %a2
	adda.l G.3386(%a5), %a2
	move.b (%a2), %d0
	moveq #18,%d1
	cmp.b %d1, %d0
	bne.s L1d4ba
	move.l %a2, -(%a7)
	move.l %d5, -(%a7)
	move.l %d3, %d0
	addq.l #0x1, %d0
	move.l %d0, -(%a7)
	jsr NewRecHFill(%pc)
L1d4ba:
	addq.l #0x1, %d5
	addq.w #0x1, %a4
	bra.s L1d498
L1d4c0:
	movea.l %a3, %a0
	subq.w #0x1, %a0
	movea.l %a0, %a4
	move.l %d4, %d0
	subq.l #0x1, %d0
	move.l %d0, %d5
L1d4cc:
	move.l %d5, %d0
	cmp.l %d7, %d0
	ble.s L1d4f4
	movea.l %a4, %a2
	adda.l G.3386(%a5), %a2
	move.b (%a2), %d0
	moveq #18,%d1
	cmp.b %d1, %d0
	bne.s L1d4ee
	move.l %a2, -(%a7)
	move.l %d5, -(%a7)
	move.l %d3, %d0
	addq.l #0x1, %d0
	move.l %d0, -(%a7)
	jsr NewRecHFill(%pc)
L1d4ee:
	subq.l #0x1, %d5
	subq.w #0x1, %a4
	bra.s L1d4cc
L1d4f4:
	moveq #0,%d0
L1d4f6:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

LineFloodFill:			| 0x1d504
	link.w %a6, #0x0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	move.l 0x8(%a6), %d5
	move.l 0xc(%a6), %d6
	move.l 0x10(%a6), %d7
	movea.l 0x18(%a6), %a3
	movea.l %a3, %a2
	move.w 0x10(%a2), %d0
	ext.l %d0
	move.l %d0, G.3386(%a5)
	moveq #18,%d0
	adda.l %d0, %a2
	lea.l G.3382(%a5), %a0
	move.l (%a2)+, (%a0)+
	move.l (%a2)+, (%a0)+
	move.w G.3382(%a5), %d3
	ext.l %d3
	add.l %d3, 0x14(%a6)
	move.w G.3380(%a5), %d4
	ext.l %d4
	add.l %d4, %d7
	cmp.l 0x14(%a6), %d3
	bgt.s L1d566
	move.w G.337e(%a5), %d0
	ext.l %d0
	cmp.l 0x14(%a6), %d0
	ble.s L1d566
	cmp.l %d7, %d4
	bgt.s L1d566
	move.w G.337c(%a5), %d0
	ext.l %d0
	cmp.l %d7, %d0
	bgt.s L1d56c
L1d566:
	moveq #0,%d0
	jmp L1d606(%pc)
L1d56c:
	moveq #1,%d0
	move.l %d0, G.338a(%a5)
	move.l %d7, %d0
	move.l G.3386(%a5), %d1
	jsr JT.ULMULT(%a5)
	movea.l %a3, %a0
	add.l 0x4(%a0), %d0
	movea.l %d0, %a0
	adda.l 0x14(%a6), %a0
	movea.l %a0, %a4
	move.b (%a0), %d3
	moveq #20,%d0
	cmp.b %d0, %d3
	beq.s L1d598
	moveq #18,%d0
	cmp.b %d0, %d3
	beq.s L1d59c
L1d598:
	moveq #0,%d0
	bra.s L1d606
L1d59c:
	move.l %a4, -(%a7)
	move.l 0x14(%a6), -(%a7)
	move.l %d7, -(%a7)
	jsr NewRecHFill(%pc)
	move.l %d5, %d0
	beq.s L1d604
	movea.l %a4, %a2
	move.b #0x6, (%a2)
	move.w G.3382(%a5), %d0
	ext.l %d0
	cmp.l 0x14(%a6), %d0
	bge.s L1d5c4
	move.b #0x6, -0x1(%a2)
L1d5c4:
	move.w G.337e(%a5), %d0
	ext.l %d0
	subq.l #0x1, %d0
	cmp.l 0x14(%a6), %d0
	ble.s L1d5da
	movea.l %a4, %a0
	move.b #0x6, 0x1(%a0)
L1d5da:
	move.w G.3380(%a5), %d0
	ext.l %d0
	cmp.l %d7, %d0
	bge.s L1d5ee
	movea.l %a4, %a0
	suba.l G.3386(%a5), %a0
	move.b #0x6, (%a0)
L1d5ee:
	move.w G.337c(%a5), %d0
	ext.l %d0
	subq.l #0x1, %d0
	cmp.l %d7, %d0
	ble.s L1d604
	movea.l %a4, %a0
	adda.l G.3386(%a5), %a0
	move.b #0x6, (%a0)
L1d604:
	moveq #1,%d0
L1d606:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

ConvertPtoC:			| 0x1d614
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, %d3
L1d636:
	move.l %d3, %d0
	subq.l #0x1, %d3
	tst.l %d0
	ble.s L1d64c
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b (%a0), %d0
	movea.l %a2, %a0
	addq.w #0x1, %a2
	move.b %d0, (%a0)
	bra.s L1d636
L1d64c:
	movea.l %a2, %a0
	clr.b (%a0)
	moveq #0,%d0
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

GetTextExtent:			| 0x1d65e
	link.w %a6, #0xff00
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l %a4, -(%a7)
	pea.l -0x100(%a6)
	jsr ConvertPtoC(%pc)
	move.l G.3ad8(%a5), -(%a7)
	pea.l -0x100(%a6)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	movea.l %a3, %a0
	move.l %d0, (%a0)
	movea.l G.3afc(%a5), %a0
	move.w 0x10(%a0), %d0
	ext.l %d0
	movea.l G.3ad8(%a5), %a0
	move.w 0x12(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	movea.l %a2, %a0
	move.l %d0, (%a0)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

MapDrawText:			| 0x1d6b6
	link.w %a6, #0xfdf0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	move.l 0x8(%a6), %d3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	movea.l 0x14(%a6), %a3
	movea.l 0x18(%a6), %a4
	movea.l G.3afc(%a5), %a0
	move.w 0x10(%a0), %d0
	movea.l G.3ad8(%a5), %a0
	add.w 0x12(%a0), %d0
	move.w %d0, %d7
	move.l %a3, -(%a7)
	pea.l -0x210(%a6)
	jsr ConvertPtoC(%pc)
	move.w %d7, %d0
	move.w %d0, %d1
	ext.l %d1
	add.l %d4, %d1
	movea.l %a4, %a2
	move.w 0x18(%a2), %d2
	ext.l %d2
	cmp.l %d2, %d1
	ble.s L1d710
	move.w 0x18(%a2), %d1
	ext.l %d1
	move.w %d0, %d2
	ext.l %d2
	sub.l %d2, %d1
	move.l %d1, %d4
L1d710:
	move.l %d3, %d0
	moveq #60,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %d4, -(%a7)
	move.l %d5, -(%a7)
	pea.l -0x210(%a6)
	move.l G.3ad8(%a5), -(%a7)
	move.l %a4, -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

FillCircle:			| 0x1d73c
	link.w %a6, #0xffa0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	move.w 0xc(%a6), %d6
	move.w 0xe(%a6), %d7
	movea.l 0x14(%a6), %a3
	movea.l 0x18(%a6), %a4
	movea.l %a4, %a2
	move.w 0x12(%a2), %d0
	add.w %d0, 0x12(%a6)
	move.w 0x14(%a2), %d0
	add.w %d0, 0x10(%a6)
	move.w 0x12(%a6), %d0
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, -0x4c(%a6)
	move.w 0x10(%a6), %d0
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, -0x48(%a6)
	clr.w %d0
	move.w %d0, -0x60(%a6)
L1d784:
	cmpi.w #0x2328, -0x60(%a6)
	bgt.w L1dc6a
	move.w -0x60(%a6), %d3
	bpl.w L1d868
	move.w %d3, %d4
	ext.l %d4
	neg.l %d4
	move.l #0x2328, %d5
	cmp.l %d5, %d4
	bgt.s L1d7ce
	cmpi.l #0x1194, %d4
	bgt.s L1d7bc
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1d7c8
L1d7bc:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w (%a0), %d0
L1d7c8:
	ext.l %d0
	jmp L1d864(%pc)
L1d7ce:
	cmpi.l #0x4650, %d4
	bgt.s L1d804
	addi.l #0xffffdcd8, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1d7f0
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1d7fe
L1d7f0:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w 0x2(%a0), %d0
L1d7fe:
	ext.l %d0
	neg.l %d0
	bra.s L1d864
L1d804:
	cmpi.l #0x6978, %d4
	bgt.s L1d83a
	addi.l #0xffffb9b0, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1d828
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1d834
L1d828:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w (%a0), %d0
L1d834:
	ext.l %d0
	neg.l %d0
	bra.s L1d864
L1d83a:
	addi.l #0xffff9688, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1d854
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1d862
L1d854:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w 0x2(%a0), %d0
L1d862:
	ext.l %d0
L1d864:
	jmp L1d952(%pc)
L1d868:
	cmpi.w #0x2328, %d3
	bgt.s L1d8a2
	cmpi.w #0x1194, %d3
	bgt.s L1d886
	move.w %d3, %d0
	ext.l %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
	bra.s L1d89c
L1d886:
	move.l #0x2328, %d0
	move.w %d3, %d1
	ext.l %d1
	sub.l %d1, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
L1d89c:
	ext.l %d0
	jmp L1d952(%pc)
L1d8a2:
	cmpi.w #0x4650, %d3
	bgt.s L1d8e0
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffffdcd8, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1d8c6
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1d8da
L1d8c6:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
L1d8da:
	ext.l %d0
	neg.l %d0
	bra.s L1d952
L1d8e0:
	cmpi.w #0x6978, %d3
	bgt.s L1d91e
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffffb9b0, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1d906
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1d918
L1d906:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
L1d918:
	ext.l %d0
	neg.l %d0
	bra.s L1d952
L1d91e:
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffff9688, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1d93c
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1d950
L1d93c:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
L1d950:
	ext.l %d0
L1d952:
	move.w %d7, %d1
	ext.l %d1
	jsr JT.ULMULT(%a5)
	move.l %d0, -0x5c(%a6)
	tst.w %d3
	bpl.w L1da38
	move.w %d3, %d4
	ext.l %d4
	neg.l %d4
	move.l #0x2328, %d5
	cmp.l %d5, %d4
	bgt.s L1d99c
	cmpi.l #0x1194, %d4
	bgt.s L1d988
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1d996
L1d988:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w 0x2(%a0), %d0
L1d996:
	ext.l %d0
	jmp L1da32(%pc)
L1d99c:
	cmpi.l #0x4650, %d4
	bgt.s L1d9d0
	addi.l #0xffffdcd8, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1d9c0
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1d9cc
L1d9c0:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w (%a0), %d0
L1d9cc:
	ext.l %d0
	bra.s L1da32
L1d9d0:
	cmpi.l #0x6978, %d4
	bgt.s L1da06
	addi.l #0xffffb9b0, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1d9f2
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1da00
L1d9f2:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w 0x2(%a0), %d0
L1da00:
	ext.l %d0
	neg.l %d0
	bra.s L1da32
L1da06:
	addi.l #0xffff9688, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1da22
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1da2e
L1da22:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w (%a0), %d0
L1da2e:
	ext.l %d0
	neg.l %d0
L1da32:
	neg.l %d0
	jmp L1db22(%pc)
L1da38:
	cmpi.w #0x2328, %d3
	bgt.s L1da72
	cmpi.w #0x1194, %d3
	bgt.s L1da54
	move.w %d3, %d0
	ext.l %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	bra.s L1da6c
L1da54:
	move.l #0x2328, %d0
	move.w %d3, %d1
	ext.l %d1
	sub.l %d1, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
L1da6c:
	ext.l %d0
	jmp L1db22(%pc)
L1da72:
	cmpi.w #0x4650, %d3
	bgt.s L1daae
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffffdcd8, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1da98
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1daaa
L1da98:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
L1daaa:
	ext.l %d0
	bra.s L1db22
L1daae:
	cmpi.w #0x6978, %d3
	bgt.s L1daec
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffffb9b0, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1dad2
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1dae6
L1dad2:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
L1dae6:
	ext.l %d0
	neg.l %d0
	bra.s L1db22
L1daec:
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffff9688, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1db0c
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1db1e
L1db0c:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
L1db1e:
	ext.l %d0
	neg.l %d0
L1db22:
	move.w %d6, %d1
	ext.l %d1
	jsr JT.ULMULT(%a5)
	move.l %d0, -0x58(%a6)
	move.l -0x5c(%a6), %d0
	moveq #15,%d1
	asr.l %d1, %d0
	move.l %d0, -0x5c(%a6)
	move.l %d0, -0x5c(%a6)
	move.l -0x58(%a6), %d1
	moveq #15,%d2
	asr.l %d2, %d1
	move.l %d1, -0x58(%a6)
	move.l %d1, -0x58(%a6)
	neg.l %d0
	move.w 0x12(%a6), %d3
	ext.l %d3
	add.l %d3, %d0
	move.l %d0, -0x54(%a6)
	move.w 0x10(%a6), %d4
	ext.l %d4
	move.l %d4, -0x4(%a6)
	add.l %d1, %d4
	move.l %d4, -0x50(%a6)
	add.l -0x5c(%a6), %d3
	move.l %d3, -0x5c(%a6)
	neg.l %d1
	move.l -0x4(%a6), %d0
	add.l %d0, %d1
	move.l %d1, -0x58(%a6)
	cmp.l -0x4c(%a6), %d3
	bne.s L1db90
	cmp.l -0x48(%a6), %d1
	bne.s L1db90
	bra.w L1dc60
L1db90:
	move.l -0x5c(%a6), -0x4c(%a6)
	move.l -0x58(%a6), -0x48(%a6)
	movea.l %a4, %a0
	move.w 0x14(%a0), %d0
	ext.l %d0
	cmp.l -0x58(%a6), %d0
	ble.s L1dbae
	bra.w L1dc60
L1dbae:
	movea.l %a4, %a2
	move.w 0x12(%a2), %d0
	ext.l %d0
	cmp.l -0x54(%a6), %d0
	ble.s L1dbc6
	move.w 0x12(%a2), %d0
	ext.l %d0
	move.l %d0, -0x54(%a6)
L1dbc6:
	movea.l %a4, %a2
	move.w 0x16(%a2), %d0
	ext.l %d0
	cmp.l -0x5c(%a6), %d0
	bgt.s L1dbe0
	move.w 0x16(%a2), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, -0x5c(%a6)
L1dbe0:
	movea.l %a4, %a2
	move.w 0x10(%a2), %d0
	ext.l %d0
	move.l -0x58(%a6), %d1
	jsr JT.ULMULT(%a5)
	add.l 0x4(%a2), %d0
	add.l -0x54(%a6), %d0
	move.l %d0, -0x44(%a6)
	move.w 0x10(%a2), %d0
	ext.l %d0
	move.l -0x50(%a6), %d1
	jsr JT.ULMULT(%a5)
	add.l 0x4(%a2), %d0
	add.l -0x54(%a6), %d0
	move.l %d0, -0x40(%a6)
	move.b 0x8(%a6), %d3
	movea.l -0x44(%a6), %a0
	move.b %d3, -0x1(%a0)
	movea.l %d0, %a0
	move.b %d3, -0x1(%a0)
L1dc28:
	move.l -0x54(%a6), %d0
	addq.l #0x1, -0x54(%a6)
	cmp.l -0x5c(%a6), %d0
	bgt.s L1dc50
	move.b 0xa(%a6), %d3
	movea.l -0x44(%a6), %a0
	addq.l #0x1, -0x44(%a6)
	move.b %d3, (%a0)
	movea.l -0x40(%a6), %a0
	addq.l #0x1, -0x40(%a6)
	move.b %d3, (%a0)
	bra.s L1dc28
L1dc50:
	move.b 0x8(%a6), %d3
	movea.l -0x44(%a6), %a0
	move.b %d3, (%a0)
	movea.l -0x40(%a6), %a0
	move.b %d3, (%a0)
L1dc60:
	addi.w #0x1e, -0x60(%a6)
	bra.w L1d784
L1dc6a:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

IDataPoint:			| 0x1dc78
	link.w %a6, #0xfffc
	movem.l %d3-%d7/%a2-%a3, -(%a7)
	move.w 0x8(%a6), %d6
	move.w 0xa(%a6), %d7
	movea.l 0xe(%a6), %a3
	move.w 0xc(%a6), %d3
	movea.l %a3, %a2
	move.w %d3, (%a2)
	move.w %d7, 0x2(%a2)
	tst.w %d3
	bpl.w L1dd70
	move.w %d3, %d4
	ext.l %d4
	neg.l %d4
	move.l #0x2328, %d5
	cmp.l %d5, %d4
	bgt.s L1dcd6
	cmpi.l #0x1194, %d4
	bgt.s L1dcc4
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1dcd0
L1dcc4:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w (%a0), %d0
L1dcd0:
	ext.l %d0
	jmp L1dd6c(%pc)
L1dcd6:
	cmpi.l #0x4650, %d4
	bgt.s L1dd0c
	addi.l #0xffffdcd8, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1dcf8
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1dd06
L1dcf8:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w 0x2(%a0), %d0
L1dd06:
	ext.l %d0
	neg.l %d0
	bra.s L1dd6c
L1dd0c:
	cmpi.l #0x6978, %d4
	bgt.s L1dd42
	addi.l #0xffffb9b0, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1dd30
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1dd3c
L1dd30:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w (%a0), %d0
L1dd3c:
	ext.l %d0
	neg.l %d0
	bra.s L1dd6c
L1dd42:
	addi.l #0xffff9688, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1dd5c
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1dd6a
L1dd5c:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w 0x2(%a0), %d0
L1dd6a:
	ext.l %d0
L1dd6c:
	jmp L1de5a(%pc)
L1dd70:
	cmpi.w #0x2328, %d3
	bgt.s L1ddaa
	cmpi.w #0x1194, %d3
	bgt.s L1dd8e
	move.w %d3, %d0
	ext.l %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
	bra.s L1dda4
L1dd8e:
	move.l #0x2328, %d0
	move.w %d3, %d1
	ext.l %d1
	sub.l %d1, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
L1dda4:
	ext.l %d0
	jmp L1de5a(%pc)
L1ddaa:
	cmpi.w #0x4650, %d3
	bgt.s L1dde8
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffffdcd8, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1ddce
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1dde2
L1ddce:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
L1dde2:
	ext.l %d0
	neg.l %d0
	bra.s L1de5a
L1dde8:
	cmpi.w #0x6978, %d3
	bgt.s L1de26
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffffb9b0, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1de0e
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1de20
L1de0e:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
L1de20:
	ext.l %d0
	neg.l %d0
	bra.s L1de5a
L1de26:
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffff9688, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1de44
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1de58
L1de44:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
L1de58:
	ext.l %d0
L1de5a:
	move.l %d0, 0x8(%a2)
	tst.w %d3
	bpl.w L1df38
	move.w %d3, %d4
	ext.l %d4
	neg.l %d4
	move.l #0x2328, %d5
	cmp.l %d5, %d4
	bgt.s L1de9c
	cmpi.l #0x1194, %d4
	bgt.s L1de88
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1de96
L1de88:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w 0x2(%a0), %d0
L1de96:
	ext.l %d0
	jmp L1df32(%pc)
L1de9c:
	cmpi.l #0x4650, %d4
	bgt.s L1ded0
	addi.l #0xffffdcd8, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1dec0
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1decc
L1dec0:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w (%a0), %d0
L1decc:
	ext.l %d0
	bra.s L1df32
L1ded0:
	cmpi.l #0x6978, %d4
	bgt.s L1df06
	addi.l #0xffffb9b0, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1def2
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1df00
L1def2:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w 0x2(%a0), %d0
L1df00:
	ext.l %d0
	neg.l %d0
	bra.s L1df32
L1df06:
	addi.l #0xffff9688, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1df22
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1df2e
L1df22:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w (%a0), %d0
L1df2e:
	ext.l %d0
	neg.l %d0
L1df32:
	neg.l %d0
	jmp L1e022(%pc)
L1df38:
	cmpi.w #0x2328, %d3
	bgt.s L1df72
	cmpi.w #0x1194, %d3
	bgt.s L1df54
	move.w %d3, %d0
	ext.l %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	bra.s L1df6c
L1df54:
	move.l #0x2328, %d0
	move.w %d3, %d1
	ext.l %d1
	sub.l %d1, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
L1df6c:
	ext.l %d0
	jmp L1e022(%pc)
L1df72:
	cmpi.w #0x4650, %d3
	bgt.s L1dfae
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffffdcd8, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1df98
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1dfaa
L1df98:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
L1dfaa:
	ext.l %d0
	bra.s L1e022
L1dfae:
	cmpi.w #0x6978, %d3
	bgt.s L1dfec
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffffb9b0, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1dfd2
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d0
	bra.s L1dfe6
L1dfd2:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
L1dfe6:
	ext.l %d0
	neg.l %d0
	bra.s L1e022
L1dfec:
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffff9688, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e00c
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d0
	bra.s L1e01e
L1e00c:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
L1e01e:
	ext.l %d0
	neg.l %d0
L1e022:
	move.l %d0, 0x4(%a2)
	move.w 0x2(%a2), %d0
	ext.l %d0
	move.w %d6, %d3
	ext.l %d3
	sub.l %d3, %d0
	cmpi.l #0xffffb9b0, %d0
	bge.s L1e04a
	move.w 0x2(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
	addi.l #0x8ca0, %d0
	bra.s L1e072
L1e04a:
	move.w 0x2(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
	cmpi.l #0x4650, %d0
	ble.s L1e06a
	move.w 0x2(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
	addi.l #0xffff7360, %d0
	bra.s L1e072
L1e06a:
	move.w 0x2(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
L1e072:
	move.w %d0, -0x4(%a6)
	tst.w %d0
	bpl.w L1e150
	move.w %d0, %d3
	move.w %d3, %d4
	ext.l %d4
	neg.l %d4
	move.l #0x2328, %d5
	cmp.l %d5, %d4
	bgt.s L1e0b6
	cmpi.l #0x1194, %d4
	bgt.s L1e0a4
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d1
	bra.s L1e0b0
L1e0a4:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w (%a0), %d1
L1e0b0:
	ext.l %d1
	jmp L1e14c(%pc)
L1e0b6:
	cmpi.l #0x4650, %d4
	bgt.s L1e0ec
	addi.l #0xffffdcd8, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e0d8
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d1
	bra.s L1e0e6
L1e0d8:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w 0x2(%a0), %d1
L1e0e6:
	ext.l %d1
	neg.l %d1
	bra.s L1e14c
L1e0ec:
	cmpi.l #0x6978, %d4
	bgt.s L1e122
	addi.l #0xffffb9b0, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e110
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d1
	bra.s L1e11c
L1e110:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w (%a0), %d1
L1e11c:
	ext.l %d1
	neg.l %d1
	bra.s L1e14c
L1e122:
	addi.l #0xffff9688, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e13c
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d1
	bra.s L1e14a
L1e13c:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w 0x2(%a0), %d1
L1e14a:
	ext.l %d1
L1e14c:
	jmp L1e240(%pc)
L1e150:
	cmpi.w #0x2328, %d0
	bgt.s L1e18a
	cmpi.w #0x1194, %d0
	bgt.s L1e16e
	move.w %d0, %d1
	ext.l %d1
	asl.l #0x2, %d1
	add.l G.3f22(%a5), %d1
	movea.l %d1, %a0
	move.w 0x2(%a0), %d1
	bra.s L1e184
L1e16e:
	move.l #0x2328, %d1
	move.w %d0, %d2
	ext.l %d2
	sub.l %d2, %d1
	asl.l #0x2, %d1
	add.l G.3f22(%a5), %d1
	movea.l %d1, %a0
	move.w (%a0), %d1
L1e184:
	ext.l %d1
	jmp L1e240(%pc)
L1e18a:
	cmpi.w #0x4650, %d0
	bgt.s L1e1ca
	move.w %d0, %d3
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffffdcd8, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e1b0
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d1
	bra.s L1e1c4
L1e1b0:
	move.l #0x2328, %d1
	sub.l %d4, %d1
	asl.l #0x2, %d1
	add.l G.3f22(%a5), %d1
	movea.l %d1, %a0
	move.w 0x2(%a0), %d1
L1e1c4:
	ext.l %d1
	neg.l %d1
	bra.s L1e240
L1e1ca:
	cmpi.w #0x6978, %d0
	bgt.s L1e20a
	move.w %d0, %d3
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffffb9b0, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e1f2
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d1
	bra.s L1e204
L1e1f2:
	move.l #0x2328, %d1
	sub.l %d4, %d1
	asl.l #0x2, %d1
	add.l G.3f22(%a5), %d1
	movea.l %d1, %a0
	move.w (%a0), %d1
L1e204:
	ext.l %d1
	neg.l %d1
	bra.s L1e240
L1e20a:
	move.w %d0, %d3
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffff9688, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e22a
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d1
	bra.s L1e23e
L1e22a:
	move.l #0x2328, %d1
	sub.l %d4, %d1
	asl.l #0x2, %d1
	add.l G.3f22(%a5), %d1
	movea.l %d1, %a0
	move.w 0x2(%a0), %d1
L1e23e:
	ext.l %d1
L1e240:
	move.l %d1, 0x10(%a2)
	tst.w %d0
	bpl.w L1e320
	move.w %d0, %d3
	move.w %d3, %d4
	ext.l %d4
	neg.l %d4
	move.l #0x2328, %d5
	cmp.l %d5, %d4
	bgt.s L1e284
	cmpi.l #0x1194, %d4
	bgt.s L1e270
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d1
	bra.s L1e27e
L1e270:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w 0x2(%a0), %d1
L1e27e:
	ext.l %d1
	jmp L1e31a(%pc)
L1e284:
	cmpi.l #0x4650, %d4
	bgt.s L1e2b8
	addi.l #0xffffdcd8, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e2a8
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d1
	bra.s L1e2b4
L1e2a8:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w (%a0), %d1
L1e2b4:
	ext.l %d1
	bra.s L1e31a
L1e2b8:
	cmpi.l #0x6978, %d4
	bgt.s L1e2ee
	addi.l #0xffffb9b0, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e2da
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d1
	bra.s L1e2e8
L1e2da:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w 0x2(%a0), %d1
L1e2e8:
	ext.l %d1
	neg.l %d1
	bra.s L1e31a
L1e2ee:
	addi.l #0xffff9688, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e30a
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d1
	bra.s L1e316
L1e30a:
	sub.l %d4, %d5
	asl.l #0x2, %d5
	add.l G.3f22(%a5), %d5
	movea.l %d5, %a0
	move.w (%a0), %d1
L1e316:
	ext.l %d1
	neg.l %d1
L1e31a:
	neg.l %d1
	jmp L1e410(%pc)
L1e320:
	cmpi.w #0x2328, %d0
	bgt.s L1e35a
	cmpi.w #0x1194, %d0
	bgt.s L1e33c
	move.w %d0, %d1
	ext.l %d1
	asl.l #0x2, %d1
	add.l G.3f22(%a5), %d1
	movea.l %d1, %a0
	move.w (%a0), %d1
	bra.s L1e354
L1e33c:
	move.l #0x2328, %d1
	move.w %d0, %d2
	ext.l %d2
	sub.l %d2, %d1
	asl.l #0x2, %d1
	add.l G.3f22(%a5), %d1
	movea.l %d1, %a0
	move.w 0x2(%a0), %d1
L1e354:
	ext.l %d1
	jmp L1e410(%pc)
L1e35a:
	cmpi.w #0x4650, %d0
	bgt.s L1e398
	move.w %d0, %d3
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffffdcd8, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e382
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d1
	bra.s L1e394
L1e382:
	move.l #0x2328, %d1
	sub.l %d4, %d1
	asl.l #0x2, %d1
	add.l G.3f22(%a5), %d1
	movea.l %d1, %a0
	move.w (%a0), %d1
L1e394:
	ext.l %d1
	bra.s L1e410
L1e398:
	cmpi.w #0x6978, %d0
	bgt.s L1e3d8
	move.w %d0, %d3
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffffb9b0, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e3be
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w (%a0), %d1
	bra.s L1e3d2
L1e3be:
	move.l #0x2328, %d1
	sub.l %d4, %d1
	asl.l #0x2, %d1
	add.l G.3f22(%a5), %d1
	movea.l %d1, %a0
	move.w 0x2(%a0), %d1
L1e3d2:
	ext.l %d1
	neg.l %d1
	bra.s L1e410
L1e3d8:
	move.w %d0, %d3
	move.w %d3, %d4
	ext.l %d4
	addi.l #0xffff9688, %d4
	cmpi.l #0x1194, %d4
	bgt.s L1e3fa
	asl.l #0x2, %d4
	add.l G.3f22(%a5), %d4
	movea.l %d4, %a0
	move.w 0x2(%a0), %d1
	bra.s L1e40c
L1e3fa:
	move.l #0x2328, %d0
	sub.l %d4, %d0
	asl.l #0x2, %d0
	add.l G.3f22(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d1
L1e40c:
	ext.l %d1
	neg.l %d1
L1e410:
	move.l %d1, 0xc(%a2)
	movem.l (%a7)+, %d3-%d7/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xa(%a7), %a7
	jmp (%a0)

FixLatLon:			| 0x1e422
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	move.w (%a0), %d0
	cmpi.w #0x2328, %d0
	ble.s L1e49a
	move.w #0x4650, %d0
	movea.l %a3, %a2
	sub.w (%a2), %d0
	move.w %d0, (%a2)
	move.w 0x2(%a2), %d0
	ext.l %d0
	addi.l #0xffffb9b0, %d0
	move.l #0xffffb9b0, %d1
	cmp.l %d1, %d0
	bge.s L1e466
	move.w 0x2(%a2), %d0
	ext.l %d0
	addi.l #0x4650, %d0
	bra.s L1e494
L1e466:
	move.w 0x2(%a2), %d0
	ext.l %d0
	addi.l #0xffffb9b0, %d0
	cmpi.l #0x4650, %d0
	ble.s L1e488
	move.w 0x2(%a2), %d0
	ext.l %d0
	addi.l #0xffff2d10, %d0
	bra.s L1e494
L1e488:
	move.w 0x2(%a2), %d0
	ext.l %d0
	addi.l #0xffffb9b0, %d0
L1e494:
	move.w %d0, 0x2(%a2)
	bra.s L1e504
L1e49a:
	movea.l %a3, %a0
	move.w (%a0), %d0
	cmpi.w #0xdcd8, %d0
	bge.s L1e504
	move.w #0xb9b0, %d0
	movea.l %a3, %a2
	sub.w (%a2), %d0
	move.w %d0, (%a2)
	move.w 0x2(%a2), %d0
	ext.l %d0
	addi.l #0xffffb9b0, %d0
	move.l #0xffffb9b0, %d1
	cmp.l %d1, %d0
	bge.s L1e4d2
	move.w 0x2(%a2), %d0
	ext.l %d0
	addi.l #0x4650, %d0
	bra.s L1e500
L1e4d2:
	move.w 0x2(%a2), %d0
	ext.l %d0
	addi.l #0xffffb9b0, %d0
	cmpi.l #0x4650, %d0
	ble.s L1e4f4
	move.w 0x2(%a2), %d0
	ext.l %d0
	addi.l #0xffff2d10, %d0
	bra.s L1e500
L1e4f4:
	move.w 0x2(%a2), %d0
	ext.l %d0
	addi.l #0xffffb9b0, %d0
L1e500:
	move.w %d0, 0x2(%a2)
L1e504:
	movea.l %a3, %a2
	move.w 0x2(%a2), %d0
	cmpi.w #0xb9b0, %d0
	bge.s L1e51e
	move.w 0x2(%a2), %d0
	ext.l %d0
	addi.l #0x8ca0, %d0
	bra.s L1e53c
L1e51e:
	move.w 0x2(%a2), %d0
	cmpi.w #0x4650, %d0
	ble.s L1e536
	move.w 0x2(%a2), %d0
	ext.l %d0
	addi.l #0xffff7360, %d0
	bra.s L1e53c
L1e536:
	move.w 0x2(%a2), %d0
	ext.l %d0
L1e53c:
	move.w %d0, 0x2(%a2)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	rts
