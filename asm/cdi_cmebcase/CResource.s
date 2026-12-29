CResource..IResource:			| 0x28820
	link.w %a6, #0xfee8
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x10(%a6), -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..Open(%pc)
	movea.l %a3, %a0
	move.l %d0, 0x1ca(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L2884e
	moveq #-1,%d0
	jmp L289e8(%pc)
L2884e:
	moveq #30,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	beq.s L2886a
	move.l %d0, -0x4(%a6)
	lea.l G.2f3c(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
L2886a:
	move.l -0x8(%a6), %d0
	movea.l %a3, %a0
	move.l %d0, 0x31c(%a0)
	tst.l %d0
	bne.s L2887e
	moveq #-1,%d0
	jmp L289e8(%pc)
L2887e:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x320(%a2)
	lea.l 0x1ca(%a2), %a2
	move.l (%a2), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..SetPos(%pc)
	move.l (%a2), -(%a7)
	move.l %a4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..Read(%pc)
	move.l #0x1c6, -(%a7)
	movea.l %a3, %a0
	addq.w #0x4, %a0
	move.l %a0, -(%a7)
	move.l %a4, -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x2ce(%a0)
	moveq #-1,%d0
	move.w %d0, 0x31a(%a0)
	moveq #0,%d0
	move.l %d0, %d4
L288d8:
	cmpi.l #0x20, %d4
	bge.s L2892c
	moveq #0,%d0
	move.l %d4, %d3
	asl.l #0x2, %d3
	movea.l %a3, %a2
	lea.l 0x1ce(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l %d0, (%a0)
	moveq #-1,%d0
	move.l %d4, %d1
	asl.l #0x1, %d1
	movea.l %a3, %a0
	lea.l 0x2da(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.w %d0, (%a0)
	moveq #0,%d0
	move.l %d4, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	lea.l 0x324(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	moveq #0,%d0
	move.l %d4, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	lea.l 0x24e(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L288d8
L2892c:
	move.l %a3, %d3
	move.l %d3, G.2f38(%a5)
	moveq #0,%d0
	movea.l %d3, %a0
	move.l %d0, 0x320(%a0)
	tst.l %d0
	beq.w L289e6
	movea.l %a3, %a2
	move.l 0x2d6(%a2), %d0
	move.l %d0, %d5
	move.l 0x2d2(%a2), %d0
	move.l %d0, -0x118(%a6)
	moveq #1,%d0
	move.l %d0, %d4
L28954:
	cmpi.l #0x20, %d4
	bge.w L289e6
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0xe, %d0
	swap %d1
	mulu.w #0xe, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	moveq #10,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0xa(%a0), %d0
	cmp.l %d5, %d0
	bgt.s L289e6
	move.l %d4, %d3
	move.l %d3, %d0
	mulu.w #0xe, %d3
	swap %d0
	mulu.w #0xe, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a3, %a2
	moveq #10,%d0
	adda.l %d0, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l 0xa(%a0), %d0
	sub.l %d0, %d5
	move.l %d4, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	lea.l 0x24e(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l -0x118(%a6), (%a0)
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0xe, %d0
	swap %d1
	mulu.w #0xe, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	moveq #10,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0xa(%a0), %d0
	add.l %d0, -0x118(%a6)
	addq.l #0x1, %d4
	bra.w L28954
L289e6:
	moveq #0,%d0
L289e8:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CResource..GetSegmentSize:			| 0x289f6
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	movea.l %a3, %a2
	move.l 0x1ca(%a2), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L28a20
	move.l %d4, %d3
	bmi.s L28a20
	move.w 0x8(%a2), %d0
	ext.l %d0
	cmp.l %d3, %d0
	bgt.s L28a24
L28a20:
	moveq #-1,%d0
	bra.s L28a46
L28a24:
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0xe, %d0
	swap %d1
	mulu.w #0xe, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	moveq #10,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x6(%a0), %d0
L28a46:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CResource..LoadSegment:			| 0x28a52
	link.w %a6, #0xfff8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0x10(%a6), %d6
	movea.l %a4, %a2
	move.l 0x1ca(%a2), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L28a7c
	move.l %d6, %d3
	bmi.s L28a7c
	move.w 0x8(%a2), %d0
	ext.l %d0
	cmp.l %d3, %d0
	bgt.s L28a82
L28a7c:
	moveq #-1,%d0
	jmp L28cf4(%pc)
L28a82:
	moveq #0,%d0
	move.l %d0, -0x4(%a6)
L28a88:
	move.l -0x4(%a6), %d3
	moveq #32,%d0
	cmp.l %d0, %d3
	bge.s L28ac0
	asl.l #0x2, %d3
	movea.l %a4, %a2
	lea.l 0x1ce(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	cmpa.l 0xc(%a6), %a0
	bne.s L28aba
	moveq #-1,%d0
	move.l -0x4(%a6), %d1
	asl.l #0x1, %d1
	movea.l %a4, %a0
	lea.l 0x2da(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.w %d0, (%a0)
L28aba:
	addq.l #0x1, -0x4(%a6)
	bra.s L28a88
L28ac0:
	move.l %d6, %d3
	move.l %d3, %d0
	mulu.w #0xe, %d3
	swap %d0
	mulu.w #0xe, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	moveq #10,%d0
	adda.l %d0, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l 0x6(%a0), %d0
	move.l %d0, %d7
	movea.l %a4, %a0
	tst.l 0x320(%a0)
	beq.s L28b22
	move.l %d6, %d0
	beq.s L28b22
	move.l %d6, %d0
	asl.l #0x2, %d0
	lea.l 0x324(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	tst.l (%a0)
	beq.s L28b22
	move.l %d7, -(%a7)
	move.l 0xc(%a6), -(%a7)
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l %a4, %a0
	lea.l 0x24e(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
	bra.w L28cc4
L28b22:
	movea.l %a4, %a2
	tst.l 0x320(%a2)
	beq.w L28c40
	move.l %d6, %d0
	beq.w L28c40
	move.l %d6, %d0
	asl.l #0x2, %d0
	lea.l 0x324(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	tst.l (%a0)
	bne.w L28c40
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l %a4, %a0
	lea.l 0x24e(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	tst.l (%a0)
	beq.w L28c40
	move.l %d6, %d3
	move.l %d3, %d0
	mulu.w #0xe, %d3
	swap %d0
	mulu.w #0xe, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	moveq #10,%d0
	adda.l %d0, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l 0xa(%a0), %d0
	move.l %d0, -0x8(%a6)
	movea.l %a4, %a2
	lea.l 0x1ca(%a2), %a2
	move.l (%a2), -(%a7)
	clr.l -(%a7)
	move.l %d6, %d1
	move.l %d1, %d2
	mulu.w #0xe, %d1
	swap %d2
	mulu.w #0xe, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l %a4, %a0
	moveq #10,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l (%a0), %d0
	move.l #0x914, %d1
	jsr JT.LDIVT(%a5)
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..SetPos(%pc)
	move.l (%a2), -(%a7)
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l %a4, %a2
	lea.l 0x24e(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	move.l -0x8(%a6), %d0
	move.l #0x914, %d1
	jsr JT.LDIVT(%a5)
	movea.l %d0, %a3
	move.l -0x8(%a6), %d0
	move.l #0x914, %d1
	jsr JT.LMODT(%a5)
	move.l %d0, %d1
	bgt.s L28bf4
	moveq #0,%d1
	bra.s L28bf6
L28bf4:
	moveq #1,%d1
L28bf6:
	move.l %d1, %d1
	move.l %a3, %d0
	add.l %d1, %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	move.w 0x6(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..Read(%pc)
	move.l %d7, -(%a7)
	move.l 0xc(%a6), -(%a7)
	move.l %d6, %d0
	asl.l #0x2, %d0
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
	moveq #1,%d0
	move.l %d6, %d1
	asl.l #0x2, %d1
	movea.l %a4, %a0
	lea.l 0x324(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	bra.w L28cc4
L28c40:
	movea.l %a4, %a2
	lea.l 0x1ca(%a2), %a2
	move.l (%a2), -(%a7)
	clr.l -(%a7)
	move.l %d6, %d0
	move.l %d0, %d1
	mulu.w #0xe, %d0
	swap %d1
	mulu.w #0xe, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	moveq #10,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	move.l #0x914, %d1
	jsr JT.LDIVT(%a5)
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..SetPos(%pc)
	move.l (%a2), -(%a7)
	move.l 0xc(%a6), -(%a7)
	move.l %d7, %d0
	move.l #0x914, %d1
	jsr JT.LDIVT(%a5)
	movea.l %d0, %a2
	move.l %d7, %d0
	move.l #0x914, %d1
	jsr JT.LMODT(%a5)
	move.l %d0, %d1
	bgt.s L28ca6
	moveq #0,%d1
	bra.s L28ca8
L28ca6:
	moveq #1,%d1
L28ca8:
	move.l %d1, %d1
	move.l %a2, %d0
	add.l %d1, %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	move.w 0x6(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..Read(%pc)
L28cc4:
	move.w %d6, %d3
	movea.l %a4, %a2
	move.w %d3, 0x31a(%a2)
	move.l 0xc(%a6), %d4
	move.l %d4, 0x2ce(%a2)
	move.l %d6, %d5
	asl.l #0x2, %d5
	lea.l 0x1ce(%a2), %a2
	add.l %a2, %d5
	movea.l %d5, %a0
	move.l %d4, (%a0)
	move.l %d6, %d0
	asl.l #0x1, %d0
	movea.l %a4, %a0
	lea.l 0x2da(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w %d3, (%a0)
	moveq #0,%d0
L28cf4:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CResource..UseSegment:			| 0x28d02
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	movea.l %a3, %a2
	move.l 0x1ca(%a2), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L28d3c
	move.l %d4, %d3
	bmi.s L28d3c
	move.w 0x8(%a2), %d0
	ext.l %d0
	cmp.l %d3, %d0
	ble.s L28d3c
	move.l %d4, %d0
	asl.l #0x2, %d0
	lea.l 0x1ce(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	tst.l (%a0)
	bne.s L28d40
L28d3c:
	moveq #-1,%d0
	bra.s L28d5c
L28d40:
	move.l %d4, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a2
	lea.l 0x1ce(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	movea.l %a3, %a0
	move.l %d0, 0x2ce(%a0)
	move.w %d4, 0x31a(%a0)
	moveq #0,%d0
L28d5c:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CResource..GetSResInfo:			| 0x28d68
	link.w %a6, #0xfff8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	movea.l %a3, %a2
	move.l 0x1ca(%a2), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L28d92
	tst.l 0x2ce(%a2)
	bne.s L28d98
L28d92:
	moveq #-1,%d0
	jmp L28e5c(%pc)
L28d98:
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
L28d9e:
	cmpi.l #0x20, -0x8(%a6)
	bge.w L28e5a
	move.l -0x8(%a6), %d0
	asl.l #0x1, %d0
	movea.l %a3, %a0
	lea.l 0x2da(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.s L28dc6
	bra.w L28e52
L28dc6:
	move.l -0x8(%a6), %d3
	asl.l #0x1, %d3
	movea.l %a3, %a2
	lea.l 0x2da(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0xe, %d0
	swap %d1
	mulu.w #0xe, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	moveq #10,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, %d7
	move.l -0x8(%a6), %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	lea.l 0x1ce(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	move.l %d0, -0x4(%a6)
	moveq #0,%d0
	move.l %d0, %d6
L28e18:
	move.l %d6, %d0
	cmp.l %d7, %d0
	bge.s L28e52
	movea.l -0x4(%a6), %a2
	move.l (%a2), %d0
	cmp.l %d5, %d0
	bne.s L28e48
	move.w 0x4(%a2), %d0
	ext.l %d0
	cmp.l %d4, %d0
	bne.s L28e48
	moveq #24,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	move.l -0x4(%a6), -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
	moveq #0,%d0
	bra.s L28e5c
L28e48:
	addq.l #0x1, %d6
	moveq #24,%d0
	add.l %d0, -0x4(%a6)
	bra.s L28e18
L28e52:
	addq.l #0x1, -0x8(%a6)
	bra.w L28d9e
L28e5a:
	moveq #-1,%d0
L28e5c:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CResource..GetResInfo:			| 0x28e6a
	link.w %a6, #0xfffc
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x10(%a6), %d3
	move.l 0x14(%a6), %d4
	movea.l %a3, %a2
	move.l 0x1ca(%a2), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L28e94
	tst.l 0x2ce(%a2)
	bne.s L28e98
L28e94:
	moveq #-1,%d0
	bra.s L28f0c
L28e98:
	movea.l %a3, %a2
	move.w 0x31a(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0xe, %d0
	swap %d1
	mulu.w #0xe, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	moveq #10,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, %d6
	movea.l %a3, %a0
	move.l 0x2ce(%a0), %d0
	move.l %d0, -0x4(%a6)
	moveq #0,%d0
	move.l %d0, %d5
L28ed0:
	move.l %d5, %d0
	cmp.l %d6, %d0
	bge.s L28f0a
	movea.l -0x4(%a6), %a2
	move.l (%a2), %d0
	cmp.l %d4, %d0
	bne.s L28f00
	move.w 0x4(%a2), %d0
	ext.l %d0
	cmp.l %d3, %d0
	bne.s L28f00
	moveq #24,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	move.l -0x4(%a6), -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
	moveq #0,%d0
	bra.s L28f0c
L28f00:
	addq.l #0x1, %d5
	moveq #24,%d0
	add.l %d0, -0x4(%a6)
	bra.s L28ed0
L28f0a:
	moveq #-1,%d0
L28f0c:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CResource..GetResource:			| 0x28f1a
	link.w %a6, #0xfffc
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	movea.l %a3, %a2
	move.l 0x1ca(%a2), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L28f40
	tst.l 0x2ce(%a2)
	bne.s L28f46
L28f40:
	moveq #0,%d0
	jmp L28fc8(%pc)
L28f46:
	movea.l %a3, %a2
	move.w 0x31a(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0xe, %d0
	swap %d1
	mulu.w #0xe, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	moveq #10,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, %d6
	movea.l %a3, %a0
	move.l 0x2ce(%a0), %d0
	movea.l %d0, %a4
	moveq #0,%d0
	move.l %d0, %d5
L28f7c:
	move.l %d5, %d0
	cmp.l %d6, %d0
	bge.s L28fc6
	movea.l %a4, %a2
	move.l (%a2), %d0
	cmp.l %d4, %d0
	bne.s L28fbe
	move.w 0x4(%a2), %d0
	ext.l %d0
	cmp.l %d3, %d0
	bne.s L28fbe
	move.w 0x6(%a2), %d0
	moveq #2,%d1
	cmp.w %d1, %d0
	bne.s L28fbe
	movea.l %a3, %a0
	move.l 0x2ce(%a0), %d0
	move.l %d0, -0x4(%a6)
	movea.l %a4, %a0
	move.l 0x8(%a0), %d0
	andi.l #0xffffff, %d0
	add.l %d0, -0x4(%a6)
	move.l -0x4(%a6), %d0
	bra.s L28fc8
L28fbe:
	addq.l #0x1, %d5
	moveq #24,%d0
	adda.l %d0, %a4
	bra.s L28f7c
L28fc6:
	moveq #0,%d0
L28fc8:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CResource..GetSResource:			| 0x28fd6
	link.w %a6, #0xfff8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	movea.l %a3, %a2
	move.l 0x1ca(%a2), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L28ffc
	tst.l 0x2ce(%a2)
	bne.s L29002
L28ffc:
	moveq #0,%d0
	jmp L290e0(%pc)
L29002:
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
L29008:
	cmpi.l #0x20, -0x8(%a6)
	bge.w L290de
	move.l -0x8(%a6), %d0
	asl.l #0x1, %d0
	movea.l %a3, %a0
	lea.l 0x2da(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.s L29030
	bra.w L290d6
L29030:
	move.l -0x8(%a6), %d3
	asl.l #0x1, %d3
	movea.l %a3, %a2
	lea.l 0x2da(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0xe, %d0
	swap %d1
	mulu.w #0xe, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	moveq #10,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, %d7
	move.l -0x8(%a6), %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	lea.l 0x1ce(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	movea.l %d0, %a4
	moveq #0,%d0
	move.l %d0, %d6
L29080:
	move.l %d6, %d0
	cmp.l %d7, %d0
	bge.s L290d6
	movea.l %a4, %a2
	move.l (%a2), %d0
	cmp.l %d5, %d0
	bne.s L290ce
	move.w 0x4(%a2), %d0
	ext.l %d0
	cmp.l %d4, %d0
	bne.s L290ce
	move.w 0x6(%a2), %d0
	moveq #2,%d1
	cmp.w %d1, %d0
	bne.s L290ce
	move.l -0x8(%a6), %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	lea.l 0x1ce(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	move.l %d0, -0x4(%a6)
	movea.l %a4, %a0
	move.l 0x8(%a0), %d0
	andi.l #0xffffff, %d0
	add.l %d0, -0x4(%a6)
	move.l -0x4(%a6), %d0
	bra.s L290e0
L290ce:
	addq.l #0x1, %d6
	moveq #24,%d0
	adda.l %d0, %a4
	bra.s L29080
L290d6:
	addq.l #0x1, -0x8(%a6)
	bra.w L29008
L290de:
	moveq #0,%d0
L290e0:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CResource..LoadResource:			| 0x290ee
	link.w %a6, #0xffec
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	movea.l 0x10(%a6), %a4
	move.l 0x14(%a6), %d5
	move.l 0x18(%a6), %d6
	movea.l %a3, %a2
	move.l 0x1ca(%a2), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L2911c
	tst.l 0x2ce(%a2)
	bne.s L29122
L2911c:
	moveq #0,%d0
	jmp L292ac(%pc)
L29122:
	movea.l %a3, %a2
	move.w 0x31a(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0xe, %d0
	swap %d1
	mulu.w #0xe, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	moveq #10,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, -0x14(%a6)
	movea.l %a3, %a0
	move.l 0x2ce(%a0), %d0
	move.l %d0, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, %d7
L2915c:
	move.l %d7, %d0
	cmp.l -0x14(%a6), %d0
	bge.w L292aa
	movea.l -0xc(%a6), %a2
	move.l (%a2), %d0
	cmp.l %d6, %d0
	bne.w L2929e
	move.w 0x4(%a2), %d0
	ext.l %d0
	cmp.l %d5, %d0
	bne.w L2929e
	move.w 0x6(%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.w L2929e
	move.l %d4, %d0
	beq.s L29192
	move.l %d4, %d0
	bra.s L2919a
L29192:
	movea.l -0xc(%a6), %a0
	move.l 0xc(%a0), %d0
L2919a:
	move.l %d0, -0x10(%a6)
	movea.l %a3, %a2
	tst.l 0x320(%a2)
	beq.w L29230
	move.w 0x31a(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x324(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	tst.l (%a0)
	beq.s L29230
	movea.l %a3, %a0
	move.w 0x31a(%a0), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x24e(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	tst.l (%a0)
	beq.s L29230
	movea.l %a3, %a2
	move.w 0x31a(%a2), %d3
	ext.l %d3
	move.l %d3, -0x4(%a6)
	asl.l #0x2, %d3
	lea.l 0x24e(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	move.l %d0, -0x8(%a6)
	movea.l -0xc(%a6), %a0
	move.l 0x8(%a0), %d0
	move.l -0x4(%a6), %d1
	move.l %d1, %d2
	mulu.w #0xe, %d1
	swap %d2
	mulu.w #0xe, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l %a3, %a0
	moveq #10,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	sub.l (%a0), %d0
	add.l %d0, -0x8(%a6)
	move.l -0x10(%a6), -(%a7)
	move.l %a4, -(%a7)
	move.l -0x8(%a6), -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
	bra.s L2929a
L29230:
	movea.l %a3, %a2
	lea.l 0x1ca(%a2), %a2
	move.l (%a2), -(%a7)
	clr.l -(%a7)
	movea.l -0xc(%a6), %a0
	move.l 0x8(%a0), %d0
	move.l #0x914, %d1
	jsr JT.LDIVT(%a5)
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..SetPos(%pc)
	move.l (%a2), -(%a7)
	move.l %a4, -(%a7)
	move.l -0x10(%a6), %d0
	move.l #0x914, %d1
	jsr JT.LDIVT(%a5)
	movea.l %d0, %a2
	move.l -0x10(%a6), %d0
	move.l #0x914, %d1
	jsr JT.LMODT(%a5)
	move.l %d0, %d1
	bgt.s L29280
	moveq #0,%d1
	bra.s L29282
L29280:
	moveq #1,%d1
L29282:
	move.l %d1, %d1
	move.l %a2, %d0
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..Read(%pc)
L2929a:
	move.l %a4, %d0
	bra.s L292ac
L2929e:
	addq.l #0x1, %d7
	moveq #24,%d0
	add.l %d0, -0xc(%a6)
	bra.w L2915c
L292aa:
	moveq #0,%d0
L292ac:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CResource..CreatePort:			| 0x292ba
	link.w %a6, #0xffe8
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l #0x49464620, -(%a7)	| 'IFF '
	move.l %d3, -(%a7)
	pea.l -0x18(%a6)
	move.l %a2, -(%a7)
	jsr CResource..GetResInfo(%pc)
	tst.l %d0
	beq.s L292e4
	moveq #-1,%d0
	bra.s L2931a
L292e4:
	move.l #0x49464620, -(%a7)	| 'IFF '
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr CResource..GetResource(%pc)
	movea.l %d0, %a3
	move.w -0x8(%a6), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.w -0x6(%a6), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #5,%d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	movea.l %a2, %a0
	move.l 0x31c(%a0), -(%a7)
	jsr JT.CGrafport..Create(%a5)
	moveq #0,%d0
L2931a:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CResource..CreateSPort:			| 0x29326
	link.w %a6, #0xffe8
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l #0x49464620, -(%a7)	| 'IFF '
	move.l %d3, -(%a7)
	pea.l -0x18(%a6)
	move.l %a2, -(%a7)
	jsr CResource..GetSResInfo(%pc)
	tst.l %d0
	beq.s L29350
	moveq #-1,%d0
	bra.s L29386
L29350:
	move.l #0x49464620, -(%a7)	| 'IFF '
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr CResource..GetSResource(%pc)
	movea.l %d0, %a3
	move.w -0x8(%a6), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.w -0x6(%a6), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #5,%d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	movea.l %a2, %a0
	move.l 0x31c(%a0), -(%a7)
	jsr JT.CGrafport..Create(%a5)
	moveq #0,%d0
L29386:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
