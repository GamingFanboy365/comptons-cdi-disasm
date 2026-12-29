CText..IText:			| 0x21be0
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d4
	movea.l %a4, %a2
	move.l 0x1c(%a6), 0xc(%a2)
	movea.l 0x14(%a6), %a3
	move.w (%a3), %d0
	move.w %d0, 0x14(%a2)
	move.w 0x2(%a3), %d0
	move.w %d0, 0x16(%a2)
	move.w 0x4(%a3), %d0
	move.w %d0, 0x18(%a2)
	move.w 0x6(%a3), %d0
	move.w %d0, 0x1a(%a2)
	moveq #0,%d0
	move.l %d0, %d5
L21c1e:
	move.l %d5, %d3
	moveq #4,%d0
	cmp.l %d0, %d3
	bge.s L21c42
	moveq #11,%d0
	asl.l %d0, %d3
	add.l 0x10(%a6), %d3
	move.l %d5, %d0
	asl.l #0x2, %d0
	movea.l %a4, %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l %d3, (%a0)
	addq.l #0x1, %d5
	bra.s L21c1e
L21c42:
	movea.l %a4, %a2
	move.l %d4, 0x25c(%a2)
	move.l 0x18(%a6), 0x10(%a2)
	clr.w %d0
	move.w %d0, 0x226(%a2)
	move.w %d0, 0x224(%a2)
	clr.w %d0
	move.w %d0, 0x220(%a2)
	clr.w %d0
	move.w %d0, 0x222(%a2)
	move.w 0x1a(%a2), %d0
	ext.l %d0
	move.w 0x16(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	movea.l G.3afc(%a5), %a3
	move.w 0x10(%a3), %d1
	ext.l %d1
	move.w 0x12(%a3), %d2
	ext.l %d2
	add.l %d2, %d1
	jsr JT.LDIVT(%a5)
	move.w %d0, 0x24(%a2)
	movea.l G.3afc(%a5), %a3
	move.w 0x10(%a3), %d0
	add.w 0x12(%a3), %d0
	muls.w 0x24(%a2), %d0
	add.w 0x16(%a2), %d0
	move.w %d0, 0x1a(%a2)
	move.w 0x24(%a2), %d0
	addq.w #0x1, %d0
	move.w %d0, 0x26(%a2)
	moveq #0,%d0
	move.l %d0, 0x24c(%a2)
	moveq #0,%d0
	move.l %d0, 0x250(%a2)
	movea.l G.3afc(%a5), %a3
	move.w 0x10(%a3), %d0
	add.w 0x12(%a3), %d0
	move.w %d0, 0x28(%a2)
	moveq #-1,%d0
	move.l %d0, 0x260(%a2)
	moveq #-1,%d0
	move.l %d0, 0x264(%a2)
	moveq #0,%d0
	move.l %d0, 0x248(%a2)
	movea.l 0x10(%a2), %a0
	move.w 0xe(%a0), %d0
	move.w 0x28(%a2), %d1
	addq.w #0x2, %d1
	sub.w %d1, %d0
	move.w %d0, 0x1e(%a2)
	movea.l 0x14(%a6), %a3
	move.w (%a3), %d0
	move.w %d0, 0x1c(%a2)
	move.w 0x4(%a3), %d0
	move.w %d0, 0x20(%a2)
	move.w 0x1e(%a2), %d0
	add.w 0x28(%a2), %d0
	move.w %d0, 0x22(%a2)
	move.w 0x28(%a2), %d0
	move.w %d0, 0x214(%a2)
	clr.w %d0
	move.w %d0, 0x216(%a2)
	moveq #0,%d0
	move.l %d0, 0x258(%a2)
	moveq #0,%d0
	move.l %d0, 0x240(%a2)
	moveq #0,%d0
	move.l %d0, 0x26c(%a2)
	moveq #1,%d0
	move.w %d0, 0x2a(%a2)
	moveq #1,%d0
	move.l %d0, 0x244(%a2)
	moveq #0,%d0
	move.l %d0, 0x254(%a2)
	moveq #4,%d0
	move.w %d0, 0x218(%a2)
	moveq #18,%d0
	move.w %d0, 0x21a(%a2)
	clr.w %d0
	move.w %d0, 0x21c(%a2)
	clr.w %d0
	move.w %d0, 0x2c(%a2)
	moveq #1,%d0
	move.w %d0, 0x30(%a2)
	moveq #9,%d0
	move.w %d0, 0x2e(%a2)
	moveq #17,%d0
	move.w %d0, 0x32(%a2)
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x18(%a7), %a7
	jmp (%a0)

CText..StartText:			| 0x21d78
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	move.l %d0, %d4
L21d88:
	move.l %d4, %d3
	moveq #4,%d0
	cmp.l %d0, %d3
	bge.s L21da6
	moveq #-1,%d0
	asl.l #0x2, %d3
	movea.l %a3, %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.w %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L21d88
L21da6:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x22a(%a2)
	move.w %d0, 0x228(%a2)
	move.w %d0, 0x224(%a2)
	move.w %d0, 0x220(%a2)
	move.w %d0, 0x226(%a2)
	move.w %d0, 0x222(%a2)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x34(%a0), %a0
	jsr (%a0)
	move.l %a2, -(%a7)
	jsr CText..ClearPage(%pc)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..ResetLCT(%pc)
	move.l %a2, -(%a7)
	jsr CText..ClearOffscreen(%pc)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.w 0x2e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..DrawPage(%pc)
	move.l 0x25c(%a2), %d3
	beq.s L21e1c
	move.l %d3, -(%a7)
	move.l 0x250(%a2), %d0
	move.w 0x24(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlMax(%a5)
L21e1c:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CText..DrawPage:			| 0x21e28
	link.w %a6, #0xffcc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d5
	move.l 0x10(%a6), %d6
	move.l 0x14(%a6), %d7
	movea.l %a3, %a2
	move.w 0x220(%a2), %d0
	ext.l %d0
	move.l %d0, -0x34(%a6)
	move.w 0x26(%a2), %d0
	ext.l %d0
	move.l %d0, -0x2c(%a6)
	move.l 0x24c(%a2), %d3
	move.l %d3, -0x1c(%a6)
	add.l %d0, %d3
	move.l 0x250(%a2), %d4
	cmp.l %d4, %d3
	ble.s L21e72
	move.l -0x1c(%a6), %d0
	sub.l %d0, %d4
	move.l %d4, -0x2c(%a6)
L21e72:
	movea.l %a3, %a2
	move.w 0x222(%a2), %d3
	move.w %d3, %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	movea.l %d0, %a4
	movea.l %a3, %a0
	move.w %d3, 0x226(%a0)
	move.w 0x220(%a0), %d0
	move.w %d0, 0x224(%a0)
	moveq #0,%d0
	move.l %d0, -0x34(%a6)
L21e9e:
	move.l -0x34(%a6), %d0
	cmp.l -0x2c(%a6), %d0
	bge.w L2217a
	move.l 0x18(%a6), %d0
	beq.w L21fd0
	movea.l %a3, %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l -0x34(%a6), %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d3
	ext.l %d3
	sub.l %d3, %d1
	sub.l %d1, %d0
	bpl.s L21efa
	move.w 0x26(%a2), %d0
	muls.w 0x28(%a2), %d0
	move.w 0x28(%a2), %d1
	ext.l %d1
	sub.l %d3, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0x24(%a6)
	bra.s L21f2c
L21efa:
	movea.l %a3, %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l -0x34(%a6), %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0x24(%a6)
L21f2c:
	movea.l %a3, %a2
	move.w 0x24(%a2), %d0
	ext.l %d0
	cmp.l -0x34(%a6), %d0
	ble.s L21f82
	move.w 0x224(%a2), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.w 0x226(%a2), %d1
	ext.l %d1
	asl.l #0x2, %d1
	lea.l 0x230(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	moveq #12,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	add.l %a4, %d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.w 0x14(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l -0x24(%a6), -(%a7)
	clr.l -(%a7)
	move.l %d6, -(%a7)
	move.l %d5, -(%a7)
	move.l %a0, -(%a7)
	jsr CText..DrawLine(%pc)
	bra.w L22080
L21f82:
	movea.l %a3, %a2
	move.w 0x224(%a2), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.w 0x226(%a2), %d1
	ext.l %d1
	asl.l #0x2, %d1
	lea.l 0x230(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	moveq #12,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	add.l %a4, %d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.w 0x14(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x1e(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %d6, -(%a7)
	move.l %d5, -(%a7)
	move.l %a0, -(%a7)
	jsr CText..DrawLine(%pc)
	bra.w L22080
L21fd0:
	move.l -0x34(%a6), %d0
	bne.s L22026
	move.l %d7, %d0
	beq.s L22026
	movea.l %a3, %a2
	move.w 0x224(%a2), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.w 0x226(%a2), %d1
	ext.l %d1
	asl.l #0x2, %d1
	lea.l 0x230(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	moveq #12,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	add.l %a4, %d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.w 0x14(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x1e(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %d6, -(%a7)
	move.l %d5, -(%a7)
	move.l %a0, -(%a7)
	jsr CText..DrawLine(%pc)
	bra.s L22080
L22026:
	move.l -0x2c(%a6), %d0
	subq.l #0x1, %d0
	cmp.l -0x34(%a6), %d0
	bne.s L22080
	move.l %d7, %d0
	bne.s L22080
	movea.l %a3, %a2
	move.w 0x224(%a2), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.w 0x226(%a2), %d1
	ext.l %d1
	asl.l #0x2, %d1
	lea.l 0x230(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	moveq #12,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	add.l %a4, %d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.w 0x14(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x1e(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %d6, -(%a7)
	move.l %d5, -(%a7)
	move.l %a0, -(%a7)
	jsr CText..DrawLine(%pc)
L22080:
	movea.l %a3, %a2
	addq.w #0x1, 0x224(%a2)
	move.w 0x224(%a2), %d0
	move.w 0x226(%a2), %d1
	ext.l %d1
	asl.l #0x2, %d1
	lea.l 0x230(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d1
	cmp.w %d1, %d0
	blt.w L22172
	movea.l %a3, %a2
	move.w 0x226(%a2), %d3
	ext.l %d3
	move.l %d3, -0x10(%a6)
	asl.l #0x2, %d3
	lea.l 0x230(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.w (%a0), %d0
	ext.l %d0
	addq.l #0x1, %d0
	move.l %d0, -0x20(%a6)
	move.l -0x10(%a6), %d1
	asl.l #0x2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	move.w 0x2(%a0), %d1
	ext.l %d1
	cmp.l %d0, %d1
	ble.w L22172
	movea.l %a3, %a2
	lea.l 0x226(%a2), %a2
	addq.w #0x1, (%a2)
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0x224(%a0)
	move.w (%a2), %d0
	moveq #4,%d1
	cmp.w %d1, %d0
	blt.s L220fc
	clr.w %d0
	move.w %d0, (%a2)
L220fc:
	movea.l %a3, %a2
	move.w 0x226(%a2), %d3
	ext.l %d3
	move.l %d3, -0x8(%a6)
	asl.l #0x2, %d3
	lea.l 0x230(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l -0x20(%a6), %d3
	cmp.l %d3, %d0
	beq.s L22134
	move.l %d3, -(%a7)
	move.l -0x8(%a6), %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x34(%a0), %a0
	jsr (%a0)
L22134:
	movea.l %a3, %a2
	move.w 0x226(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	movea.l %d0, %a4
	movea.l %a3, %a0
	move.w 0x26(%a0), %d0
	ext.l %d0
	move.l %d0, -0x2c(%a6)
	move.l 0x24c(%a0), %d3
	move.l %d3, -0x4(%a6)
	add.l %d0, %d3
	move.l 0x250(%a0), %d4
	cmp.l %d4, %d3
	ble.s L22172
	move.l -0x4(%a6), %d0
	sub.l %d0, %d4
	move.l %d4, -0x2c(%a6)
L22172:
	addq.l #0x1, -0x34(%a6)
	bra.w L21e9e
L2217a:
	movea.l %a3, %a2
	move.l 0x24c(%a2), %d0
	move.w 0x26(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l 0x250(%a2), %d1
	cmp.l %d1, %d0
	ble.s L221a2
	moveq #5,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	bra.s L221b2
L221a2:
	moveq #6,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
L221b2:
	movea.l %a3, %a0
	tst.l 0x24c(%a0)
	bne.s L221d0
	move.l %d7, %d0
	bne.s L221d0
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	bra.s L221e0
L221d0:
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
L221e0:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CText..ClearPage:			| 0x221ee
	link.w %a6, #0xfff8
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	moveq #20,%d0
	adda.l %d0, %a2
	lea.l -0x8(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.l (%a2)+, (%a0)+
	subq.w #0x2, -0x8(%a6)
	addq.w #0x2, -0x4(%a6)
	addq.w #0x1, -0x2(%a6)
	movea.l %a3, %a0
	move.w 0x2c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a3, %a0
	movea.l 0x10(%a0), %a1
	move.w 0xe(%a1), %d0
	move.w 0x28(%a0), %d1
	addq.w #0x2, %d1
	sub.w %d1, %d0
	move.w %d0, -0x6(%a6)
	move.w 0x28(%a0), %d1
	add.w %d0, %d1
	move.w %d1, -0x2(%a6)
	move.w 0x2c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.l %a3, -(%a7)
	jsr CText..ClearOffscreen(%pc)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CText..ClearOffscreen:			| 0x22278
	link.w %a6, #0xfff8
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	moveq #28,%d0
	adda.l %d0, %a2
	lea.l -0x8(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.l (%a2)+, (%a0)+
	movea.l %a3, %a0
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

CText..DrawLine:			| 0x222b8
	link.w %a6, #0xfdc0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	move.l 0x18(%a6), %d6
	move.l 0x1c(%a6), %d7
	movea.l 0x20(%a6), %a4
	move.l %a4, -0x40(%a6)
	movea.l %a3, %a2
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, -0x28(%a6)
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, -0x24(%a6)
	moveq #0,%d0
	move.l %d0, -0x4(%a6)
	move.l G.3afc(%a5), -0x2c(%a6)
	tst.l 0x244(%a2)
	bne.s L2230c
	jmp L2262e(%pc)
L2230c:
	moveq #0,%d0
	move.l %d0, -0x38(%a6)
L22312:
	movea.l %a4, %a0
	tst.b (%a0)
	beq.s L22330
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	move.l -0x38(%a6), %d1
	addq.l #0x1, -0x38(%a6)
	lea.l -0x240(%a6), %a0
	move.b %d0, (%a0, %d1.w)
	bra.s L22312
L22330:
	move.l -0x38(%a6), %d0
	addq.l #0x1, -0x38(%a6)
	lea.l -0x240(%a6), %a0
	clr.b (%a0, %d0.w)
	cmpi.l #0x1, -0x38(%a6)
	ble.s L223b8
	move.l %d4, %d0
	beq.s L223b8
	move.l -0x2c(%a6), %d0
	bne.s L2235a
	move.l G.3afc(%a5), -0x2c(%a6)
L2235a:
	movea.l -0x2c(%a6), %a2
	cmpa.l G.3aec(%a5), %a2
	bne.s L22386
	move.l -0x28(%a6), -(%a7)
	move.l %d6, %d0
	addq.l #0x2, %d0
	move.l %d0, -(%a7)
	move.l %d7, -(%a7)
	pea.l -0x240(%a6)
	move.l %a2, -(%a7)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	bra.s L223a8
L22386:
	move.l -0x28(%a6), -(%a7)
	move.l %d6, %d0
	addq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l %d7, -(%a7)
	pea.l -0x240(%a6)
	move.l -0x2c(%a6), -(%a7)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
L223a8:
	move.l -0x2c(%a6), -(%a7)
	pea.l -0x240(%a6)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	add.l %d0, %d7
L223b8:
	addq.w #0x1, %a4
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -0x34(%a6)
	andi.l #0xff, -0x34(%a6)
	move.l -0x34(%a6), %d0
	moveq #127,%d1
	cmp.l %d1, %d0
	beq.w L2245e
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L22462
	moveq #9,%d1
	cmp.l %d1, %d0
	beq.w L2246c
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L22484
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L2249c
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L224b4
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.w L224cc
	moveq #6,%d1
	cmp.l %d1, %d0
	beq.w L224e4
	moveq #23,%d1
	cmp.l %d1, %d0
	beq.w L224fc
	moveq #24,%d1
	cmp.l %d1, %d0
	beq.w L22514
	moveq #7,%d1
	cmp.l %d1, %d0
	beq.w L2252c
	moveq #8,%d1
	cmp.l %d1, %d0
	beq.w L22552
	moveq #10,%d1
	cmp.l %d1, %d0
	beq.w L22562
	cmpi.l #0x86, %d0
	beq.w L22578
	cmpi.l #0x88, %d0
	beq.w L2258a
	cmpi.l #0x87, %d0
	beq.w L225ba
	bra.w L22614
L2245e:
	jmp L2262e(%pc)
L22462:
	move.l G.3afc(%a5), -0x2c(%a6)
	bra.w L22614
L2246c:
	move.l G.3af8(%a5), %d0
	move.l %d0, -0x2c(%a6)
	tst.l %d0
	bne.w L22614
	move.l G.3afc(%a5), -0x2c(%a6)
	bra.w L22614
L22484:
	move.l G.3af4(%a5), %d0
	move.l %d0, -0x2c(%a6)
	tst.l %d0
	bne.w L22614
	move.l G.3afc(%a5), -0x2c(%a6)
	bra.w L22614
L2249c:
	move.l G.3af0(%a5), %d0
	move.l %d0, -0x2c(%a6)
	tst.l %d0
	bne.w L22614
	move.l G.3afc(%a5), -0x2c(%a6)
	bra.w L22614
L224b4:
	move.l G.3aec(%a5), %d0
	move.l %d0, -0x2c(%a6)
	tst.l %d0
	bne.w L22614
	move.l G.3afc(%a5), -0x2c(%a6)
	bra.w L22614
L224cc:
	move.l G.3ae8(%a5), %d0
	move.l %d0, -0x2c(%a6)
	tst.l %d0
	bne.w L22614
	move.l G.3afc(%a5), -0x2c(%a6)
	bra.w L22614
L224e4:
	move.l G.3ae4(%a5), %d0
	move.l %d0, -0x2c(%a6)
	tst.l %d0
	bne.w L22614
	move.l G.3afc(%a5), -0x2c(%a6)
	bra.w L22614
L224fc:
	move.l G.3ae0(%a5), %d0
	move.l %d0, -0x2c(%a6)
	tst.l %d0
	bne.w L22614
	move.l G.3afc(%a5), -0x2c(%a6)
	bra.w L22614
L22514:
	move.l G.3adc(%a5), %d0
	move.l %d0, -0x2c(%a6)
	tst.l %d0
	bne.w L22614
	move.l G.3afc(%a5), -0x2c(%a6)
	bra.w L22614
L2252c:
	movea.l %a3, %a2
	tst.l 0x248(%a2)
	bne.w L22614
	move.w 0x30(%a2), %d0
	ext.l %d0
	cmp.l -0x24(%a6), %d0
	bne.w L22614
	move.w 0x32(%a2), %d0
	ext.l %d0
	move.l %d0, -0x28(%a6)
	bra.w L22614
L22552:
	movea.l %a3, %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -0x28(%a6)
	bra.w L22614
L22562:
	move.l G.3afc(%a5), -0x2c(%a6)
	movea.l %a3, %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -0x28(%a6)
	bra.w L22614
L22578:
	movea.l %a4, %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	add.l %d0, %d7
	bra.w L22614
L2258a:
	move.l %d4, %d0
	beq.w L22614
	moveq #10,%d0
	move.l %d0, -(%a7)
	pea.l -0x20(%a6)
	movea.l %a4, %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	pea.l -0x20(%a6)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %d7, -(%a7)
	move.l %d6, -(%a7)
	move.l %a3, -(%a7)
	jsr CText..DrawIcon(%pc)
	bra.s L22614
L225ba:
	move.l %d4, %d0
	beq.s L22614
	moveq #12,%d0
	move.l %d0, -(%a7)
	pea.l -0x14(%a6)
	movea.l %a4, %a2
	addq.w #0x2, %a2
	move.l %a2, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.w -0x14(%a6), %d0
	ext.l %d0
	add.l %d6, %d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	move.w 0x14(%a2), %d0
	ext.l %d0
	move.w -0x12(%a6), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.w -0xe(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x10(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	moveq #14,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0x10(%a2), -(%a7)
	jsr JT.RL7_Blit(%a5)
	lea.l 0x18(%a7), %a7
L22614:
	cmpi.l #0x7f, -0x34(%a6)
	ble.w L2230c
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	bra.w L2230c
L2262e:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x1c(%a7), %a7
	jmp (%a0)

CText..GetWord:			| 0x2263c
	link.w %a6, #0xfcbc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0x14(%a6), %d5
	moveq #0,%d0
	move.l %d0, -0x30(%a6)
	moveq #-1,%d0
	move.l %d0, -0x28(%a6)
	move.l G.3afc(%a5), -0x20(%a6)
	movea.l %a4, %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -0x1c(%a6)
	moveq #0,%d0
	move.l %d0, -0x18(%a6)
	moveq #0,%d0
	move.l %d0, -0x14(%a6)
	moveq #0,%d0
	move.l %d0, -0x10(%a6)
	movea.l 0x10(%a6), %a2
	clr.b (%a2)
	move.b #0x7f, 0x1(%a2)
	clr.w %d0
	movea.l 0xc(%a6), %a0
	move.w %d0, (%a0)
	moveq #0,%d0
	move.l %d0, -0x40(%a6)
L22696:
	moveq #0,%d0
	move.l %d0, %d6
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	move.l -0x30(%a6), -0x2c(%a6)
L226a6:
	move.l 0x18(%a6), -0x44(%a6)
L226ac:
	movea.l 0x18(%a6), %a0
	tst.b (%a0)
	beq.w L227e8
	movea.l 0x18(%a6), %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -0x4(%a6)
	pea.l G.314c(%a5)
	move.l %d0, -(%a7)
	jsr JT.OS9CharInStr(%a5)
	addq.w #0x8, %a7
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.s L226dc
	moveq #65,%d0
	move.l %d0, -0x4(%a6)
L226dc:
	move.l -0x4(%a6), %d3
	moveq #32,%d0
	cmp.l %d0, %d3
	blt.s L226ec
	moveq #127,%d0
	cmp.l %d0, %d3
	ble.s L226fc
L226ec:
	andi.l #0xff, %d3
	move.l %d3, -(%a7)
	jsr JT.NearChar(%a5)
	move.l %d0, -0x4(%a6)
L226fc:
	movea.l -0x20(%a6), %a0
	cmpa.l G.3af0(%a5), %a0
	bne.s L2271a
	cmpi.l #0x73, -0x4(%a6)
	bne.s L2271a
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	bra.w L227e8
L2271a:
	move.l -0x4(%a6), %d3
	moveq #97,%d0
	cmp.l %d0, %d3
	blt.s L2272a
	moveq #122,%d0
	cmp.l %d0, %d3
	ble.s L22744
L2272a:
	moveq #65,%d0
	cmp.l %d0, %d3
	blt.s L22736
	moveq #90,%d0
	cmp.l %d0, %d3
	ble.s L22744
L22736:
	moveq #45,%d0
	cmp.l %d0, %d3
	bne.s L2277e
	cmpi.l #0x0, %d6
	ble.s L2277e
L22744:
	move.l -0x20(%a6), -(%a7)
	movea.l 0x18(%a6), %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr JT.GCharWidth(%a5)
	addq.w #0x8, %a7
	add.l %d0, -0x30(%a6)
	movea.l 0x18(%a6), %a0
	addq.l #0x1, 0x18(%a6)
	move.b (%a0), %d0
	move.l %d6, %d1
	addq.l #0x1, %d6
	lea.l -0x344(%a6), %a0
	move.b %d0, (%a0, %d1.w)
	moveq #0,%d0
	move.l %d0, -0x10(%a6)
	bra.w L226ac
L2277e:
	pea.l G.3144(%a5)
	move.l -0x4(%a6), -(%a7)
	jsr JT.OS9CharInStr(%a5)
	addq.w #0x8, %a7
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.s L2279a
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	bra.s L227e8
L2279a:
	cmpi.l #0x2d, -0x4(%a6)
	bne.s L227a8
	move.l %d6, %d0
	beq.s L227e2
L227a8:
	move.l -0x20(%a6), -(%a7)
	movea.l 0x18(%a6), %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr JT.GCharWidth(%a5)
	addq.w #0x8, %a7
	add.l %d0, -0x30(%a6)
	movea.l 0x18(%a6), %a0
	addq.l #0x1, 0x18(%a6)
	move.b (%a0), %d0
	move.l %d6, %d1
	addq.l #0x1, %d6
	lea.l -0x344(%a6), %a0
	move.b %d0, (%a0, %d1.w)
	moveq #0,%d0
	move.l %d0, -0x10(%a6)
	bra.w L226ac
L227e2:
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
L227e8:
	move.l -0x10(%a6), %d0
	beq.w L228d0
	move.l -0x30(%a6), %d0
	cmp.l %d5, %d0
	ble.w L22888
	move.l %d6, %d0
	addq.l #0x1, %d6
	lea.l -0x344(%a6), %a2
	clr.b (%a2, %d0.w)
	move.l %d6, %d0
	addq.l #0x1, %d6
	move.b #0x7f, (%a2, %d0.w)
	cmpi.l #0x2, %d6
	ble.s L22846
	move.l -0x40(%a6), -(%a7)
	move.l 0x10(%a6), -(%a7)
	pea.l -0x144(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l %d6, -(%a7)
	movea.l 0x10(%a6), %a0
	adda.l -0x40(%a6), %a0
	move.l %a0, -(%a7)
	pea.l -0x344(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L22858
L22846:
	move.l %d6, -(%a7)
	move.l 0x10(%a6), -(%a7)
	pea.l -0x344(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
L22858:
	movea.l 0xc(%a6), %a2
	move.l -0x20(%a6), 0x4(%a2)
	move.w -0x1a(%a6), 0xa(%a2)
	move.w -0x2a(%a6), 0x8(%a2)
	move.l -0x18(%a6), %d0
	beq.s L22880
	movea.l 0x10(%a6), %a2
	clr.b (%a2)
	move.b #0x7f, 0x1(%a2)
L22880:
	move.l -0x44(%a6), %d0
	jmp L22dd4(%pc)
L22888:
	moveq #0,%d0
	move.l %d0, %d7
L2288c:
	move.l %d7, %d0
	cmp.l %d6, %d0
	bge.s L228d0
	move.l %d7, %d0
	lea.l -0x344(%a6), %a0
	tst.b (%a0, %d0.w)
	bne.s L228cc
	move.l %d7, %d0
	addq.l #0x1, %d7
	lea.l -0x344(%a6), %a2
	move.b (%a2, %d0.w), %d0
	move.l -0x40(%a6), %d1
	addq.l #0x1, -0x40(%a6)
	lea.l -0x144(%a6), %a3
	move.b %d0, (%a3, %d1.w)
	move.l %d7, %d0
	move.b (%a2, %d0.w), %d0
	move.l -0x40(%a6), %d1
	addq.l #0x1, -0x40(%a6)
	move.b %d0, (%a3, %d1.w)
L228cc:
	addq.l #0x1, %d7
	bra.s L2288c
L228d0:
	movea.l 0x18(%a6), %a0
	tst.b (%a0)
	beq.s L22926
	move.l -0x20(%a6), -(%a7)
	movea.l 0x18(%a6), %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr JT.GCharWidth(%a5)
	addq.w #0x8, %a7
	add.l %d0, -0x30(%a6)
	move.l -0x14(%a6), %d0
	beq.s L22916
	movea.l 0x18(%a6), %a0
	addq.l #0x1, 0x18(%a6)
	move.b (%a0), %d0
	move.l %d6, %d1
	addq.l #0x1, %d6
	lea.l -0x344(%a6), %a0
	move.b %d0, (%a0, %d1.w)
	moveq #0,%d0
	move.l %d0, -0x10(%a6)
	bra.s L228d0
L22916:
	addq.l #0x1, 0x18(%a6)
	move.l -0x10(%a6), %d0
	beq.w L226a6
	bra.w L22696
L22926:
	addq.l #0x1, 0x18(%a6)
	movea.l 0x18(%a6), %a0
	addq.l #0x1, 0x18(%a6)
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -0x38(%a6)
	andi.l #0xff, -0x38(%a6)
	moveq #1,%d0
	move.l %d0, -0xc(%a6)
	move.l -0x38(%a6), %d0
	moveq #127,%d1
	cmp.l %d1, %d0
	beq.w L229f6
	moveq #19,%d1
	cmp.l %d1, %d0
	beq.w L22a4a
	moveq #20,%d1
	cmp.l %d1, %d0
	beq.w L22ab8
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L22b38
	moveq #9,%d1
	cmp.l %d1, %d0
	beq.w L22b4a
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L22b64
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L22b7e
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L22b98
	moveq #7,%d1
	cmp.l %d1, %d0
	beq.w L22bb2
	moveq #11,%d1
	cmp.l %d1, %d0
	beq.w L22bc2
	moveq #8,%d1
	cmp.l %d1, %d0
	beq.w L22bd2
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.w L22be2
	moveq #6,%d1
	cmp.l %d1, %d0
	beq.w L22bfc
	moveq #10,%d1
	cmp.l %d1, %d0
	beq.w L22c16
	moveq #23,%d1
	cmp.l %d1, %d0
	beq.w L22c2c
	moveq #24,%d1
	cmp.l %d1, %d0
	beq.w L22c4a
	cmpi.l #0x86, %d0
	beq.w L22c68
	moveq #17,%d1
	cmp.l %d1, %d0
	beq.w L22c8e
	moveq #18,%d1
	cmp.l %d1, %d0
	beq.w L22caa
	cmpi.l #0x88, %d0
	beq.w L22cc4
	bra.w L22d2c
L229f6:
	move.l -0x14(%a6), %d0
	beq.s L22a12
	move.l %d6, %d0
	addq.l #0x1, %d6
	lea.l -0x344(%a6), %a2
	clr.b (%a2, %d0.w)
	move.l %d6, %d0
	addq.l #0x1, %d6
	move.b #0x7f, (%a2, %d0.w)
L22a12:
	move.l -0x10(%a6), %d0
	bne.s L22a2a
	move.l -0x30(%a6), %d0
	cmp.l %d5, %d0
	ble.s L22a2a
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	bra.w L227e8
L22a2a:
	moveq #-1,%d0
	movea.l 0xc(%a6), %a0
	move.w %d0, (%a0)
	movea.l 0x10(%a6), %a0
	addq.l #0x1, 0x10(%a6)
	clr.b (%a0)
	movea.l 0x10(%a6), %a0
	move.b #0x7f, (%a0)
	moveq #0,%d0
	jmp L22dd4(%pc)
L22a4a:
	addq.l #0x1, 0x18(%a6)
	movea.l 0x18(%a6), %a0
	addq.l #0x1, 0x18(%a6)
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -0x38(%a6)
	andi.l #0xff, -0x38(%a6)
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	move.l -0x14(%a6), %d0
	bne.w L228d0
	moveq #2,%d0
	movea.l 0xc(%a6), %a2
	move.w %d0, (%a2)
	move.l -0x30(%a6), -0x2c(%a6)
	move.w -0x36(%a6), 0x2(%a2)
	move.l 0x18(%a6), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	subq.l #0x2, %d0
	move.l %d0, -0x24(%a6)
	addq.l #0x2, 0x18(%a6)
	move.l 0x18(%a6), -0x44(%a6)
	move.l 0x18(%a6), 0x16(%a2)
	add.l %d0, 0x18(%a6)
	moveq #1,%d0
	move.l %d0, -0x14(%a6)
	bra.w L228d0
L22ab8:
	moveq #0,%d0
	move.l %d0, -0x14(%a6)
	move.l -0x30(%a6), %d0
	cmp.l %d5, %d0
	bgt.s L22b2e
	moveq #0,%d0
	move.l %d0, -0x3c(%a6)
L22acc:
	move.l -0x3c(%a6), %d0
	cmp.l %d6, %d0
	bge.s L22b1c
	move.l -0x3c(%a6), %d0
	lea.l -0x344(%a6), %a0
	tst.b (%a0, %d0.w)
	bne.s L22b16
	move.l -0x3c(%a6), %d0
	addq.l #0x1, -0x3c(%a6)
	lea.l -0x344(%a6), %a2
	move.b (%a2, %d0.w), %d0
	move.l -0x40(%a6), %d1
	addq.l #0x1, -0x40(%a6)
	lea.l -0x144(%a6), %a3
	move.b %d0, (%a3, %d1.w)
	move.l -0x3c(%a6), %d0
	move.b (%a2, %d0.w), %d0
	move.l -0x40(%a6), %d1
	addq.l #0x1, -0x40(%a6)
	move.b %d0, (%a3, %d1.w)
L22b16:
	addq.l #0x1, -0x3c(%a6)
	bra.s L22acc
L22b1c:
	clr.w %d0
	movea.l 0xc(%a6), %a0
	move.w %d0, (%a0)
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	bra.w L22696
L22b2e:
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	bra.w L227e8
L22b38:
	move.l G.3afc(%a5), %d0
	beq.w L22d2c
	move.l G.3afc(%a5), -0x20(%a6)
	bra.w L22d2c
L22b4a:
	move.l G.3af8(%a5), %d0
	beq.s L22b5a
	move.l G.3af8(%a5), -0x20(%a6)
	bra.w L22d2c
L22b5a:
	move.l G.3afc(%a5), -0x20(%a6)
	bra.w L22d2c
L22b64:
	move.l G.3af4(%a5), %d0
	beq.s L22b74
	move.l G.3af4(%a5), -0x20(%a6)
	bra.w L22d2c
L22b74:
	move.l G.3afc(%a5), -0x20(%a6)
	bra.w L22d2c
L22b7e:
	move.l G.3af0(%a5), %d0
	beq.s L22b8e
	move.l G.3af0(%a5), -0x20(%a6)
	bra.w L22d2c
L22b8e:
	move.l G.3afc(%a5), -0x20(%a6)
	bra.w L22d2c
L22b98:
	move.l G.3aec(%a5), %d0
	beq.s L22ba8
	move.l G.3aec(%a5), -0x20(%a6)
	bra.w L22d2c
L22ba8:
	move.l G.3afc(%a5), -0x20(%a6)
	bra.w L22d2c
L22bb2:
	movea.l %a4, %a0
	move.w 0x32(%a0), %d0
	ext.l %d0
	move.l %d0, -0x1c(%a6)
	bra.w L22d2c
L22bc2:
	movea.l %a4, %a0
	move.w 0x2e(%a0), %d0
	ext.l %d0
	move.l %d0, -0x1c(%a6)
	bra.w L22d2c
L22bd2:
	movea.l %a4, %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -0x1c(%a6)
	bra.w L22d2c
L22be2:
	move.l G.3ae8(%a5), %d0
	beq.s L22bf2
	move.l G.3ae8(%a5), -0x20(%a6)
	bra.w L22d2c
L22bf2:
	move.l G.3afc(%a5), -0x20(%a6)
	bra.w L22d2c
L22bfc:
	move.l G.3ae4(%a5), %d0
	beq.s L22c0c
	move.l G.3ae4(%a5), -0x20(%a6)
	bra.w L22d2c
L22c0c:
	move.l G.3afc(%a5), -0x20(%a6)
	bra.w L22d2c
L22c16:
	move.l G.3afc(%a5), -0x20(%a6)
	movea.l %a4, %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -0x1c(%a6)
	bra.w L22d2c
L22c2c:
	move.l G.3ae0(%a5), %d3
	move.l %d3, -0x20(%a6)
	tst.l %d3
	beq.s L22c40
	move.l %d3, -0x20(%a6)
	bra.w L22d2c
L22c40:
	move.l G.3afc(%a5), -0x20(%a6)
	bra.w L22d2c
L22c4a:
	move.l G.3adc(%a5), %d3
	move.l %d3, -0x20(%a6)
	tst.l %d3
	beq.s L22c5e
	move.l %d3, -0x20(%a6)
	bra.w L22d2c
L22c5e:
	move.l G.3afc(%a5), -0x20(%a6)
	bra.w L22d2c
L22c68:
	movea.l 0x18(%a6), %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	add.l %d0, -0x30(%a6)
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	move.l -0x30(%a6), %d0
	cmp.l %d5, %d0
	ble.w L22d2c
	bra.w L227e8
L22c8e:
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	move.l -0x30(%a6), %d0
	cmp.l %d5, %d0
	ble.s L22ca0
	bra.w L227e8
L22ca0:
	moveq #1,%d0
	move.l %d0, -0x18(%a6)
	bra.w L22d2c
L22caa:
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	move.l -0x30(%a6), %d0
	cmp.l %d5, %d0
	ble.s L22cbc
	bra.w L227e8
L22cbc:
	moveq #0,%d0
	move.l %d0, -0x18(%a6)
	bra.s L22d2c
L22cc4:
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	move.l -0x14(%a6), %d0
	beq.s L22cd2
	bra.s L22d2c
L22cd2:
	move.l %d5, %d3
	move.l -0x30(%a6), %d4
	cmp.l %d4, %d3
	blt.s L22d2c
	moveq #28,%d0
	add.l %d0, %d4
	cmp.l %d3, %d4
	blt.s L22d2c
	moveq #1,%d0
	movea.l 0xc(%a6), %a2
	move.w %d0, (%a2)
	move.w -0x2e(%a6), 0x8(%a2)
	movea.l 0x18(%a6), %a3
	moveq #12,%d0
	adda.l %d0, %a3
	move.l %a3, 0x16(%a2)
	moveq #10,%d0
	move.l %d0, -(%a7)
	moveq #12,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	movea.l 0x18(%a6), %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l 0x10(%a6), %a2
	clr.b (%a2)
	move.b #0x7f, 0x1(%a2)
	move.l -0x44(%a6), %d0
	jmp L22dd4(%pc)
L22d2c:
	andi.l #0xff, -0x38(%a6)
	cmpi.l #0x7f, -0x38(%a6)
	ble.s L22d54
	move.l 0x18(%a6), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	add.l %d0, 0x18(%a6)
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	bra.s L22dbe
L22d54:
	move.l -0xc(%a6), %d0
	beq.s L22dbe
	cmpi.l #0x7f, -0x38(%a6)
	bgt.s L22dbe
	move.l -0x14(%a6), %d0
	beq.s L22d82
	move.l %d6, %d0
	addq.l #0x1, %d6
	lea.l -0x344(%a6), %a2
	clr.b (%a2, %d0.w)
	move.l %d6, %d0
	addq.l #0x1, %d6
	move.b -0x35(%a6), (%a2, %d0.w)
	bra.s L22dbe
L22d82:
	move.l -0x10(%a6), %d0
	beq.s L22da8
	move.l -0x40(%a6), %d0
	addq.l #0x1, -0x40(%a6)
	lea.l -0x144(%a6), %a2
	clr.b (%a2, %d0.w)
	move.l -0x40(%a6), %d0
	addq.l #0x1, -0x40(%a6)
	move.b -0x35(%a6), (%a2, %d0.w)
	bra.s L22dbe
L22da8:
	move.l %d6, %d0
	addq.l #0x1, %d6
	lea.l -0x344(%a6), %a2
	clr.b (%a2, %d0.w)
	move.l %d6, %d0
	addq.l #0x1, %d6
	move.b -0x35(%a6), (%a2, %d0.w)
L22dbe:
	move.l -0x14(%a6), %d0
	beq.s L22dc8
	bra.w L228d0
L22dc8:
	move.l -0x10(%a6), %d0
	bne.w L22696
	bra.w L226a6
L22dd4:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CText..NextPage:			| 0x22de2
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.w 0x24(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..SkipNextPage(%pc)
	move.l 0x25c(%a2), %d3
	beq.s L22e26
	move.l %d3, -(%a7)
	move.l %d3, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..GetCtlValue(%a5)
	move.w 0x26(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
L22e26:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CText..SkipNextPage:			| 0x22e32
	link.w %a6, #0xfff8
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l %d5, %d0
	asl.l #0x1, %d0
	movea.l %a4, %a2
	add.l 0x24c(%a2), %d0
	move.l 0x250(%a2), %d1
	cmp.l %d1, %d0
	ble.s L22e8a
	movea.l %a4, %a2
	movea.l %a2, %a0
	lea.l 0x250(%a2), %a2
	move.l (%a2), %d0
	move.w %d5, %d1
	asl.w #0x1, %d1
	movea.l %a4, %a3
	lea.l 0x24c(%a3), %a3
	move.l (%a3), %d2
	add.w %d2, %d1
	sub.w %d1, %d0
	move.l %a2, -0x4(%a6)
	movea.l %a0, %a2
	add.w %d0, 0x220(%a2)
	movea.l -0x4(%a6), %a0
	move.l (%a0), %d0
	move.l %d5, %d1
	asl.l #0x1, %d1
	sub.l %d1, %d0
	move.l %d0, (%a3)
L22e8a:
	movea.l %a4, %a2
	move.w 0x220(%a2), %d0
	ext.l %d0
	add.l %d5, %d0
	move.w 0x222(%a2), %d1
	ext.l %d1
	asl.l #0x2, %d1
	lea.l 0x230(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d1
	ext.l %d1
	cmp.l %d1, %d0
	blt.w L22f9e
	movea.l %a4, %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w (%a0), %d0
	ext.l %d0
	addq.l #0x1, %d0
	movea.l (%a2), %a0
	move.w 0x2(%a0), %d1
	ext.l %d1
	cmp.l %d1, %d0
	bne.s L22edc
	jmp L22fec(%pc)
L22edc:
	move.w %d5, %d0
	movea.l %a4, %a2
	move.w 0x222(%a2), %d1
	ext.l %d1
	asl.l #0x2, %d1
	lea.l 0x230(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d1
	movea.l %a4, %a2
	lea.l 0x220(%a2), %a2
	sub.w (%a2), %d1
	sub.w %d1, %d0
	move.w %d0, (%a2)
L22f02:
	movea.l %a4, %a2
	lea.l 0x222(%a2), %a2
	move.w (%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bge.s L22f14
	addq.w #0x1, (%a2)
	bra.s L22f5a
L22f14:
	movea.l %a4, %a0
	move.l 0x230(%a0), %d0
	move.l %d0, -0x8(%a6)
	moveq #0,%d0
	move.l %d0, %d6
L22f22:
	move.l %d6, %d3
	moveq #3,%d0
	cmp.l %d0, %d3
	bge.s L22f48
	addq.l #0x1, %d3
	asl.l #0x2, %d3
	movea.l %a4, %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	move.l %d6, %d1
	asl.l #0x2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d6
	bra.s L22f22
L22f48:
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l %a4, %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l -0x8(%a6), (%a0)
L22f5a:
	movea.l %a4, %a2
	move.w 0x220(%a2), %d0
	move.w 0x222(%a2), %d1
	ext.l %d1
	asl.l #0x2, %d1
	lea.l 0x230(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d1
	cmp.w %d1, %d0
	blt.s L22fa6
	movea.l %a4, %a2
	movea.l %a2, %a1
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d0
	movea.l %a1, %a2
	sub.w %d0, 0x220(%a2)
	bra.w L22f02
L22f9e:
	movea.l %a4, %a0
	move.w %d5, %d0
	add.w %d0, 0x220(%a0)
L22fa6:
	movea.l %a4, %a0
	move.l %d5, %d0
	add.l %d0, 0x24c(%a0)
	cmpi.l #0x1, %d4
	bne.s L22fc6
	move.l %a4, -(%a7)
	jsr CText..ClearPage(%pc)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr CText..ResetLCT(%pc)
L22fc6:
	cmpi.l #0xffffffff, %d4
	beq.s L22fd4
	move.l %a4, -(%a7)
	jsr CText..ClearOffscreen(%pc)
L22fd4:
	move.l %d4, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a2
	move.w 0x2e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..DrawPage(%pc)
L22fec:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CText..PrevPage:			| 0x22ffa
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.w 0x24(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..SkipPrevPage(%pc)
	move.l 0x25c(%a2), %d3
	beq.s L2303e
	move.l %d3, -(%a7)
	move.l %d3, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..GetCtlValue(%a5)
	move.w 0x26(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
L2303e:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CText..SkipPrevPage:			| 0x2304a
	link.w %a6, #0xfffc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	moveq #0,%d0
	move.l %d0, %d7
	movea.l %a3, %a0
	move.l 0x24c(%a0), %d3
	move.l %d3, -0x4(%a6)
	sub.l %d5, %d3
	bpl.s L23076
	move.l -0x4(%a6), %d0
	move.l %d0, %d5
L23076:
	movea.l %a3, %a0
	move.w 0x220(%a0), %d0
	ext.l %d0
	sub.l %d5, %d0
	bpl.w L23176
L23084:
	movea.l %a3, %a2
	movea.l 0x230(%a2), %a0
	move.w (%a0), %d0
	move.w 0x22a(%a2), %d1
	cmp.w %d1, %d0
	bne.s L230be
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x222(%a2)
	lea.l 0x220(%a2), %a2
	move.w (%a2), %d0
	sub.w %d5, %d0
	movea.l %a3, %a0
	movea.l 0x230(%a0), %a0
	add.w 0x4(%a0), %d0
	move.w %d0, (%a2)
	tst.w %d0
	bpl.w L2317e
	clr.w %d0
	move.w %d0, (%a2)
	bra.w L2317e
L230be:
	movea.l %a3, %a0
	tst.w 0x222(%a0)
	bne.s L23114
	movea.l %a3, %a0
	move.l 0x23c(%a0), %d0
	movea.l %d0, %a4
	moveq #3,%d0
	move.l %d0, %d6
L230d2:
	move.l %d6, %d3
	ble.s L230f4
	subq.l #0x1, %d3
	asl.l #0x2, %d3
	movea.l %a3, %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	move.l %d6, %d1
	asl.l #0x2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	subq.l #0x1, %d6
	bra.s L230d2
L230f4:
	movea.l %a3, %a2
	move.l %a4, 0x230(%a2)
	movea.l 0x234(%a2), %a0
	move.w (%a0), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x34(%a0), %a0
	jsr (%a0)
	bra.s L2311a
L23114:
	movea.l %a3, %a0
	subq.w #0x1, 0x222(%a0)
L2311a:
	move.l %d7, %d0
	bne.s L23144
	movea.l %a3, %a2
	lea.l 0x220(%a2), %a2
	move.w (%a2), %d0
	sub.w %d5, %d0
	movea.l %a3, %a0
	move.w 0x222(%a0), %d1
	ext.l %d1
	asl.l #0x2, %d1
	lea.l 0x230(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	add.w 0x4(%a0), %d0
	move.w %d0, (%a2)
	bra.s L23166
L23144:
	movea.l %a3, %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d0
	movea.l %a3, %a2
	lea.l 0x220(%a2), %a2
	add.w (%a2), %d0
	move.w %d0, (%a2)
L23166:
	movea.l %a3, %a0
	move.w 0x220(%a0), %d0
	bpl.s L2317e
	moveq #1,%d0
	move.l %d0, %d7
	bra.w L23084
L23176:
	movea.l %a3, %a0
	move.w %d5, %d0
	sub.w %d0, 0x220(%a0)
L2317e:
	movea.l %a3, %a0
	move.l %d5, %d0
	sub.l %d0, 0x24c(%a0)
	move.l %d4, %d0
	beq.s L231ba
	move.l %a3, -(%a7)
	jsr CText..ClearPage(%pc)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CText..ResetLCT(%pc)
	move.l %a3, -(%a7)
	jsr CText..ClearOffscreen(%pc)
	move.l %d4, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.w 0x2e(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr CText..DrawPage(%pc)
	bra.s L231da
L231ba:
	move.l %a3, -(%a7)
	jsr CText..ClearOffscreen(%pc)
	move.l %d4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.w 0x2e(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr CText..DrawPage(%pc)
L231da:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CText..ReadBlock:			| 0x231e8
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	movem.l (%a7)+, %d3-%d4/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CText..SetHiliteMode:			| 0x2320a
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	movea.l %a3, %a2
	move.l %d3, 0x240(%a2)
	moveq #-1,%d0
	move.l %d0, 0x260(%a2)
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CText..HiliteText:			| 0x23232
	link.w %a6, #0xff4c
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	moveq #20,%d0
	adda.l %d0, %a2
	lea.l -0x30(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.l (%a2)+, (%a0)+
	movea.l 0x8(%a6), %a0
	move.l 0x254(%a0), %d0
	sub.w %d0, 0xe(%a6)
	subq.w #0x2, -0x2a(%a6)
	pea.l -0x30(%a6)
	move.l 0xc(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L23270
	bra.w L2375a
L23270:
	move.w 0xe(%a6), %d0
	ext.l %d0
	movea.l 0x8(%a6), %a2
	move.w 0x16(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	add.l %d1, %d0
	move.w 0x28(%a2), %d1
	ext.l %d1
	jsr JT.LDIVT(%a5)
	move.w %d0, 0xe(%a6)
	move.w 0xc(%a6), %d0
	sub.w 0x14(%a2), %d0
	move.w %d0, 0xc(%a6)
	move.w 0x220(%a2), %d0
	ext.l %d0
	move.w 0xe(%a6), %d3
	ext.l %d3
	add.l %d3, %d0
	move.l %d0, %d5
	add.l 0x24c(%a2), %d3
	move.l 0x250(%a2), %d0
	cmp.l %d0, %d3
	blt.s L232cc
	bra.w L2375a
L232cc:
	movea.l 0x8(%a6), %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	cmp.l %d5, %d0
	bgt.w L2337c
	movea.l 0x8(%a6), %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	move.l %d0, -0xc(%a6)
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, -0x8(%a6)
	move.l %d5, %d6
L23314:
	move.l %d6, %d0
	cmp.l -0x8(%a6), %d0
	blt.s L23346
	move.l -0x8(%a6), %d0
	sub.l %d0, %d6
	addq.l #0x1, -0xc(%a6)
	move.l -0xc(%a6), %d0
	asl.l #0x2, %d0
	movea.l 0x8(%a6), %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, -0x8(%a6)
	bra.s L23314
L23346:
	move.l -0xc(%a6), %d3
	asl.l #0x2, %d3
	movea.l 0x8(%a6), %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	movea.l %d0, %a4
	move.l %d6, %d0
	asl.l #0x1, %d0
	move.l -0xc(%a6), %d1
	asl.l #0x2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	moveq #12,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	adda.l %d0, %a4
	bra.s L233b6
L2337c:
	movea.l 0x8(%a6), %a2
	move.w 0x222(%a2), %d3
	ext.l %d3
	move.l %d3, -0x4(%a6)
	asl.l #0x2, %d3
	lea.l 0x230(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	movea.l %d0, %a4
	move.l %d5, %d0
	asl.l #0x1, %d0
	move.l -0x4(%a6), %d1
	asl.l #0x2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	moveq #12,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	adda.l %d0, %a4
L233b6:
	movea.l 0x8(%a6), %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x6(%a0), %d0
	add.l %d0, %d5
	move.l %a4, -(%a7)
	move.w 0xc(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0xb0(%a6)
	pea.l -0x28(%a6)
	move.l 0x8(%a6), -(%a7)
	jsr CText..GetWord(%pc)
	movea.l 0x8(%a6), %a0
	tst.l 0x240(%a0)
	beq.s L2346a
	movea.l 0x8(%a6), %a0
	move.l 0x260(%a0), %d0
	cmp.l %d5, %d0
	bne.s L23406
	jmp L238ba(%pc)
L23406:
	movea.l 0x8(%a6), %a2
	move.l 0x260(%a2), %d3
	moveq #-1,%d0
	cmp.l %d0, %d3
	beq.s L23428
	move.l 0x274(%a2), -(%a7)
	move.l %d3, -(%a7)
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..DrawOneLine(%pc)
L23428:
	movea.l 0x8(%a6), %a0
	move.l %d5, 0x260(%a0)
	movea.l 0x8(%a6), %a0
	move.l %a4, 0x274(%a0)
	moveq #1,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x248(%a0)
	movea.l 0x8(%a6), %a2
	move.l 0x274(%a2), -(%a7)
	move.l 0x260(%a2), -(%a7)
	move.w 0x2e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..DrawOneLine(%pc)
	moveq #0,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x248(%a0)
	jmp L238ba(%pc)
L2346a:
	move.b -0xb0(%a6), %d0
	bne.s L2347c
	cmpi.b #0x7f, -0xaf(%a6)
	bne.s L2347c
	bra.w L2375a
L2347c:
	movea.l 0x8(%a6), %a2
	move.l 0x260(%a2), %d0
	cmp.l %d5, %d0
	bne.s L234a2
	move.w -0x20(%a6), %d0
	ext.l %d0
	move.w 0x14(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l 0x264(%a2), %d1
	cmp.l %d1, %d0
	bne.s L234a2
	jmp L238ba(%pc)
L234a2:
	movea.l 0x8(%a6), %a0
	move.l 0x260(%a0), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.w L2359a
	movea.l 0x8(%a6), %a2
	move.l 0x260(%a2), %d0
	move.l %d0, %d6
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x6(%a0), %d0
	movea.l 0x8(%a6), %a0
	move.w 0x220(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	sub.l %d0, %d6
	move.w 0x24(%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	bgt.s L234f6
	move.w 0x1e(%a0), %d0
	ext.l %d0
	move.l %d0, -0xb4(%a6)
	bra.s L23570
L234f6:
	movea.l 0x8(%a6), %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l %d6, %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d3
	ext.l %d3
	sub.l %d3, %d1
	sub.l %d1, %d0
	bpl.s L2353e
	move.w 0x26(%a2), %d0
	muls.w 0x28(%a2), %d0
	move.w 0x28(%a2), %d1
	ext.l %d1
	sub.l %d3, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0xb4(%a6)
	bra.s L23570
L2353e:
	movea.l 0x8(%a6), %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l %d6, %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0xb4(%a6)
L23570:
	movea.l 0x8(%a6), %a2
	lea.l 0x278(%a2), %a2
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0x264(%a0), -(%a7)
	move.l -0xb4(%a6), -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr CText..DrawLine(%pc)
L2359a:
	moveq #1,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x248(%a0)
	move.l %d5, %d6
	movea.l 0x8(%a6), %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x6(%a0), %d0
	movea.l 0x8(%a6), %a0
	move.w 0x220(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	sub.l %d0, %d6
	move.w 0x24(%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	bgt.s L235e4
	move.w 0x1e(%a0), %d0
	ext.l %d0
	move.l %d0, -0xb4(%a6)
	bra.s L2365e
L235e4:
	movea.l 0x8(%a6), %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l %d6, %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d3
	ext.l %d3
	sub.l %d3, %d1
	sub.l %d1, %d0
	bpl.s L2362c
	move.w 0x26(%a2), %d0
	muls.w 0x28(%a2), %d0
	move.w 0x28(%a2), %d1
	ext.l %d1
	sub.l %d3, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0xb4(%a6)
	bra.s L2365e
L2362c:
	movea.l 0x8(%a6), %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l %d6, %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0xb4(%a6)
L2365e:
	movea.l 0x8(%a6), %a2
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, %d7
	move.w 0x2e(%a2), %d0
	move.w %d0, 0x30(%a2)
	pea.l -0xb0(%a6)
	move.w -0x20(%a6), %d0
	ext.l %d0
	movea.l 0x8(%a6), %a2
	move.w 0x14(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l -0xb4(%a6), -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.w 0x2e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..DrawLine(%pc)
	movea.l 0x8(%a6), %a0
	move.w %d7, 0x30(%a0)
	moveq #0,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x248(%a0)
	movea.l 0x8(%a6), %a0
	move.l -0x24(%a6), 0x270(%a0)
	movea.l 0x8(%a6), %a0
	move.l %d5, 0x260(%a0)
	move.w -0x20(%a6), %d0
	ext.l %d0
	movea.l 0x8(%a6), %a2
	move.w 0x14(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, 0x264(%a2)
	move.w -0x1e(%a6), %d0
	ext.l %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x268(%a0)
	moveq #10,%d0
	move.l %d0, -(%a7)
	movea.l 0x8(%a6), %a0
	lea.l 0x2b8(%a0), %a0
	move.l %a0, -(%a7)
	pea.l -0x1c(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #0,%d0
	move.l %d0, %d4
	moveq #0,%d0
	move.l %d0, %d4
L2370c:
	move.l %d4, %d3
	lea.l -0xb0(%a6), %a2
	lea.l (%a2, %d3.w), %a3
	tst.b (%a3)
	bne.s L23726
	addq.l #0x1, %d3
	move.b (%a2, %d3.w), %d0
	moveq #127,%d1
	cmp.b %d1, %d0
	beq.s L23738
L23726:
	move.b (%a3), %d0
	movea.l 0x8(%a6), %a0
	lea.l 0x278(%a0), %a0
	adda.l %d4, %a0
	move.b %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L2370c
L23738:
	movea.l 0x8(%a6), %a0
	lea.l 0x278(%a0), %a0
	adda.l %d4, %a0
	clr.b (%a0)
	movea.l 0x8(%a6), %a0
	lea.l 0x278(%a0), %a0
	move.l %d4, %d0
	addq.l #0x1, %d0
	adda.l %d0, %a0
	move.b #0x7f, (%a0)
	jmp L238ba(%pc)
L2375a:
	movea.l 0x8(%a6), %a2
	tst.l 0x240(%a2)
	beq.s L2379c
	move.l 0x260(%a2), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L2379c
	tst.l 0x274(%a2)
	beq.s L2379c
	movea.l 0x8(%a6), %a2
	move.l 0x274(%a2), -(%a7)
	move.l 0x260(%a2), -(%a7)
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..DrawOneLine(%pc)
	moveq #-1,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x260(%a0)
	jmp L238ba(%pc)
L2379c:
	movea.l 0x8(%a6), %a2
	move.l 0x260(%a2), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.w L238a6
	tst.b 0x278(%a2)
	bne.s L237be
	move.b 0x279(%a2), %d0
	moveq #127,%d1
	cmp.b %d1, %d0
	beq.w L238a6
L237be:
	movea.l 0x8(%a6), %a2
	move.l 0x260(%a2), %d0
	move.l %d0, %d6
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x6(%a0), %d0
	movea.l 0x8(%a6), %a0
	move.w 0x220(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	sub.l %d0, %d6
	move.w 0x24(%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	bgt.s L23802
	move.w 0x1e(%a0), %d0
	ext.l %d0
	move.l %d0, -0xb4(%a6)
	bra.s L2387c
L23802:
	movea.l 0x8(%a6), %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l %d6, %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d3
	ext.l %d3
	sub.l %d3, %d1
	sub.l %d1, %d0
	bpl.s L2384a
	move.w 0x26(%a2), %d0
	muls.w 0x28(%a2), %d0
	move.w 0x28(%a2), %d1
	ext.l %d1
	sub.l %d3, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0xb4(%a6)
	bra.s L2387c
L2384a:
	movea.l 0x8(%a6), %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l %d6, %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0xb4(%a6)
L2387c:
	movea.l 0x8(%a6), %a2
	lea.l 0x278(%a2), %a2
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0x264(%a0), -(%a7)
	move.l -0xb4(%a6), -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr CText..DrawLine(%pc)
L238a6:
	moveq #-1,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x260(%a0)
	moveq #-1,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x264(%a0)
L238ba:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CText..DrawOneLine:			| 0x238c6
	link.w %a6, #0x0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	movea.l 0x14(%a6), %a4
	movea.l %a3, %a2
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, %d7
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x6(%a0), %d0
	movea.l %a3, %a0
	move.w 0x220(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d5, %d3
	cmp.l %d3, %d0
	bgt.s L2392c
	move.w 0x226(%a0), %d0
	ext.l %d0
	asl.l #0x2, %d0
	add.l %a2, %d0
	movea.l %d0, %a1
	movea.l (%a1), %a1
	move.l 0x6(%a1), %d0
	move.w 0x224(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	cmp.l %d3, %d0
	bgt.s L23930
L2392c:
	jmp L23a04(%pc)
L23930:
	movea.l %a3, %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x6(%a0), %d0
	movea.l %a3, %a0
	move.w 0x220(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	sub.l %d0, %d5
	move.w 0x24(%a0), %d0
	ext.l %d0
	cmp.l %d5, %d0
	bgt.s L23968
	move.w 0x1e(%a0), %d0
	ext.l %d0
	move.l %d0, %d6
	bra.s L239da
L23968:
	movea.l %a3, %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l %d5, %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d3
	ext.l %d3
	sub.l %d3, %d1
	sub.l %d1, %d0
	bpl.s L239ac
	move.w 0x26(%a2), %d0
	muls.w 0x28(%a2), %d0
	move.w 0x28(%a2), %d1
	ext.l %d1
	sub.l %d3, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, %d6
	bra.s L239da
L239ac:
	movea.l %a3, %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l %d5, %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, %d6
L239da:
	movea.l %a3, %a2
	move.w %d4, 0x30(%a2)
	move.l %a4, -(%a7)
	move.w 0x14(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %d6, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.w 0x2e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..DrawLine(%pc)
	move.w %d7, 0x30(%a2)
L23a04:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CText..SmoothScrollDown:			| 0x23a12
	link.w %a6, #0xfffc
	movem.l %d3-%d7/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	jsr JT.GetTicks(%a5)
	move.l %d0, -0x4(%a6)
	movea.l %a3, %a2
	sub.l 0x26c(%a2), %d0
	move.l 0x258(%a2), %d1
	cmp.l %d1, %d0
	bge.s L23a38
	jmp L23b7a(%pc)
L23a38:
	move.l -0x4(%a6), %d3
	movea.l %a3, %a2
	move.l %d3, 0x26c(%a2)
	movea.l G.3018(%a5), %a0
	move.l %d3, 0xc(%a0)
	tst.w 0x214(%a2)
	beq.w L23b1e
	movea.l %a3, %a2
	move.l 0x24c(%a2), %d0
	move.w 0x24(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l 0x250(%a2), %d1
	cmp.l %d1, %d0
	blt.s L23a84
	moveq #5,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a1
	movea.l 0x1c(%a1), %a1
	jsr (%a1)
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0x216(%a0)
	jmp L23b7a(%pc)
L23a84:
	movea.l %a3, %a2
	move.w 0x26(%a2), %d0
	muls.w 0x28(%a2), %d0
	subq.l #0x1, %d0
	move.l %d0, %d5
	move.w 0x34(%a2), %d0
	ext.l %d0
	move.l %d0, %d6
	moveq #0,%d0
	move.l %d0, %d4
L23a9e:
	move.l %d4, %d3
	cmp.l %d5, %d3
	bge.s L23ac8
	addq.l #0x1, %d3
	asl.l #0x1, %d3
	movea.l %a3, %a2
	moveq #52,%d0
	adda.l %d0, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	move.l %d4, %d1
	asl.l #0x1, %d1
	movea.l %a3, %a0
	moveq #52,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.w %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L23a9e
L23ac8:
	move.l %d4, %d0
	asl.l #0x1, %d0
	movea.l %a3, %a2
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w %d6, (%a0)
	movea.l %a3, %a2
	lea.l 0x214(%a2), %a2
	subq.w #0x1, (%a2)
	move.l %a3, -(%a7)
	jsr CText..BuildLCT(%pc)
	movea.l %a3, %a0
	move.w 0x24(%a0), %d0
	muls.w 0x28(%a0), %d0
	move.w 0x28(%a0), %d1
	ext.l %d1
	move.w (%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	movea.l %a3, %a0
	move.w %d0, 0x1e(%a0)
	move.w 0x1e(%a0), %d0
	add.w 0x28(%a0), %d0
	move.w %d0, 0x22(%a0)
	bra.s L23b7a
L23b1e:
	movea.l %a3, %a2
	move.w 0x24(%a2), %d0
	muls.w 0x28(%a2), %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	movea.l %a3, %a0
	move.w %d0, 0x1e(%a0)
	move.w 0x1e(%a0), %d0
	add.w 0x28(%a0), %d0
	move.w %d0, 0x22(%a0)
	move.w 0x28(%a0), %d0
	move.w %d0, 0x214(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a0, -(%a7)
	jsr CText..SkipNextPage(%pc)
	movea.l %a3, %a0
	move.l 0x25c(%a0), %d3
	beq.s L23b7a
	move.l %d3, -(%a7)
	move.l %d3, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..GetCtlValue(%a5)
	addq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
L23b7a:
	movem.l (%a7)+, %d3-%d7/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CText..SmoothScrollUp:			| 0x23b86
	link.w %a6, #0xfffc
	movem.l %d3-%d7/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	jsr JT.GetTicks(%a5)
	move.l %d0, -0x4(%a6)
	movea.l %a3, %a2
	sub.l 0x26c(%a2), %d0
	move.l 0x258(%a2), %d1
	cmp.l %d1, %d0
	bge.s L23bac
	jmp L23ce2(%pc)
L23bac:
	move.l -0x4(%a6), %d3
	movea.l %a3, %a2
	move.l %d3, 0x26c(%a2)
	movea.l G.3018(%a5), %a0
	move.l %d3, 0xc(%a0)
	move.w 0x214(%a2), %d0
	move.w 0x28(%a2), %d1
	cmp.w %d1, %d0
	bne.w L23c50
	movea.l %a3, %a0
	tst.l 0x24c(%a0)
	bne.s L23bf0
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a1
	movea.l 0x1c(%a1), %a1
	jsr (%a1)
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0x216(%a0)
	jmp L23ce2(%pc)
L23bf0:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x214(%a2)
	move.w 0x24(%a2), %d0
	muls.w 0x28(%a2), %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	movea.l %a3, %a0
	move.w %d0, 0x1e(%a0)
	move.w 0x1e(%a0), %d0
	add.w 0x28(%a0), %d0
	move.w %d0, 0x22(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a0, -(%a7)
	jsr CText..SkipPrevPage(%pc)
	movea.l %a3, %a0
	move.l 0x25c(%a0), %d3
	beq.w L23ce2
	move.l %d3, -(%a7)
	move.l %d3, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..GetCtlValue(%a5)
	subq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	bra.w L23ce2
L23c50:
	movea.l %a3, %a2
	addq.w #0x1, 0x214(%a2)
	move.w 0x26(%a2), %d0
	muls.w 0x28(%a2), %d0
	subq.l #0x1, %d0
	move.l %d0, %d5
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, %d6
	move.l %d5, %d4
L23c74:
	move.l %d4, %d3
	moveq #1,%d0
	cmp.l %d0, %d3
	blt.s L23ca0
	subq.l #0x1, %d3
	asl.l #0x1, %d3
	movea.l %a3, %a2
	moveq #52,%d0
	adda.l %d0, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	move.l %d4, %d1
	asl.l #0x1, %d1
	movea.l %a3, %a0
	moveq #52,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.w %d0, (%a0)
	subq.l #0x1, %d4
	bra.s L23c74
L23ca0:
	movea.l %a3, %a2
	move.w %d6, 0x34(%a2)
	move.l %a2, -(%a7)
	jsr CText..BuildLCT(%pc)
	move.w 0x24(%a2), %d0
	muls.w 0x28(%a2), %d0
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	movea.l %a3, %a0
	move.w %d0, 0x1e(%a0)
	move.w 0x1e(%a0), %d0
	add.w 0x28(%a0), %d0
	move.w %d0, 0x22(%a0)
L23ce2:
	movem.l (%a7)+, %d3-%d7/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CText..ResetLCT:			| 0x23cee
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	moveq #0,%d0
	move.l %d0, %d5
L23d02:
	movea.l %a3, %a2
	move.w 0x24(%a2), %d0
	muls.w 0x28(%a2), %d0
	move.l %d5, %d3
	cmp.l %d3, %d0
	ble.s L23d28
	move.w 0x16(%a2), %d0
	add.w %d5, %d0
	asl.l #0x1, %d3
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w %d0, (%a0)
	addq.l #0x1, %d5
	bra.s L23d02
L23d28:
	moveq #0,%d0
	move.l %d0, %d6
L23d2c:
	movea.l %a3, %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	cmp.l %d6, %d0
	ble.s L23d5e
	movea.l 0x10(%a2), %a0
	move.w 0xe(%a0), %d0
	move.w 0x28(%a2), %d1
	addq.w #0x2, %d1
	sub.w %d1, %d0
	add.w %d6, %d0
	move.l %d5, %d1
	asl.l #0x1, %d1
	moveq #52,%d2
	adda.l %d2, %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w %d0, (%a0)
	addq.l #0x1, %d6
	addq.l #0x1, %d5
	bra.s L23d2c
L23d5e:
	movea.l %a3, %a2
	move.w 0x28(%a2), %d0
	move.w %d0, 0x214(%a2)
	move.l %d4, %d0
	beq.s L23d72
	move.l %a2, -(%a7)
	jsr CText..BuildLCT(%pc)
L23d72:
	movea.l %a3, %a2
	movea.l 0x10(%a2), %a0
	move.w 0xe(%a0), %d0
	move.w 0x28(%a2), %d1
	addq.w #0x2, %d1
	sub.w %d1, %d0
	move.w %d0, 0x1e(%a2)
	move.w 0x1e(%a2), %d0
	add.w 0x28(%a2), %d0
	move.w %d0, 0x22(%a2)
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CText..BuildLCT:			| 0x23da0
	link.w %a6, #0xfc40
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	movea.l 0x10(%a2), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	movea.l %d0, %a4
	movea.l 0x10(%a2), %a0
	move.w 0x10(%a0), %d0
	ext.l %d0
	move.l %d0, %d6
	movea.l 0x10(%a2), %a0
	move.l 0x4(%a0), %d0
	andi.l #0xffffff, %d0
	move.l %d0, %d7
	move.w 0x24(%a2), %d0
	muls.w 0x28(%a2), %d0
	move.l %d0, %d5
	moveq #0,%d0
	move.l %d0, %d4
L23df6:
	move.l %d4, %d3
	cmp.l %d5, %d3
	bge.s L23e2a
	asl.l #0x1, %d3
	movea.l %a3, %a0
	moveq #52,%d0
	adda.l %d0, %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d6, %d1
	jsr JT.ULMULT(%a5)
	add.l %d7, %d0
	ori.l #0x40000000, %d0
	move.l %d4, %d1
	asl.l #0x2, %d1
	lea.l -0x3c0(%a6), %a0
	move.l %d0, (%a0, %d1.w)
	addq.l #0x1, %d4
	bra.s L23df6
L23e2a:
	movea.l %a3, %a2
	move.w 0x16(%a2), %d0
	ext.l %d0
	add.l 0x254(%a2), %d0
	move.l %d0, -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l %d5, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l -0x3c0(%a6)
	clr.l -(%a7)
	move.l %a4, -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	movea.l 0x10(%a2), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SwitchOneLct(%a5)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CText..DrawIcon:			| 0x23e70
	link.w %a6, #0xfff8
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	movea.l %a4, %a0
	move.w 0x21e(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..UseSegment(%a5)
	movea.l 0x18(%a6), %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	addi.l #0x12c, %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreatePort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L23ebc
	bra.s L23f1a
L23ebc:
	clr.w %d0
	move.w %d0, -0x8(%a6)
	movea.l 0x18(%a6), %a2
	move.w 0x6(%a2), %d0
	move.w %d0, -0x4(%a6)
	move.b 0x2(%a2), %d0
	ext.w %d0
	move.w %d0, -0x6(%a6)
	move.b 0x3(%a2), %d1
	ext.w %d1
	add.w %d0, %d1
	move.w %d1, -0x2(%a6)
	move.b 0x1(%a2), %d0
	ext.w %d0
	ext.l %d0
	add.l %d3, %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a3
	move.w 0x14(%a3), %d0
	ext.l %d0
	move.w 0x4(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	move.l 0x10(%a3), -(%a7)
	movea.l G.2f38(%a5), %a0
	move.l 0x31c(%a0), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
L23f1a:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CText..LineSize:			| 0x23f28
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	movea.l 0x10(%a6), %a3
	moveq #0,%d0
	move.l %d0, %d5
	movea.l G.3afc(%a5), %a4
L23f44:
	movea.l %a3, %a0
	tst.b (%a0)
	bne.w L23fee
	addq.w #0x1, %a3
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, %d4
	moveq #127,%d1
	cmp.l %d1, %d0
	beq.s L23f9e
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L23fa2
	moveq #9,%d1
	cmp.l %d1, %d0
	beq.s L23fa8
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L23fae
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L23fb4
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L23fba
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.s L23fc0
	moveq #6,%d1
	cmp.l %d1, %d0
	beq.s L23fc6
	moveq #23,%d1
	cmp.l %d1, %d0
	beq.s L23fcc
	moveq #24,%d1
	cmp.l %d1, %d0
	beq.s L23fd2
	bra.s L23fd6
L23f9e:
	move.l %d5, %d0
	bra.s L24018
L23fa2:
	movea.l G.3afc(%a5), %a4
	bra.s L23fd6
L23fa8:
	movea.l G.3af8(%a5), %a4
	bra.s L23fd6
L23fae:
	movea.l G.3af4(%a5), %a4
	bra.s L23fd6
L23fb4:
	movea.l G.3af0(%a5), %a4
	bra.s L23fd6
L23fba:
	movea.l G.3aec(%a5), %a4
	bra.s L23fd6
L23fc0:
	movea.l G.3ae8(%a5), %a4
	bra.s L23fd6
L23fc6:
	movea.l G.3ae4(%a5), %a4
	bra.s L23fd6
L23fcc:
	movea.l G.3ae0(%a5), %a4
	bra.s L23fd6
L23fd2:
	movea.l G.3adc(%a5), %a4
L23fd6:
	cmpi.l #0x7f, %d4
	ble.w L23f44
	move.l %a3, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a3
	bra.w L23f44
L23fee:
	movea.l %a3, %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	cmp.l %d3, %d0
	bne.s L23ffe
	move.l %d5, %d0
	bra.s L24018
L23ffe:
	move.l %a4, -(%a7)
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr JT.GCharWidth(%a5)
	addq.w #0x8, %a7
	add.l %d0, %d5
	bra.w L23f44
L24018:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CText..BlinkText:			| 0x24026
	link.w %a6, #0xfedc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	cmpi.l #0x0, %d5
	bmi.s L2404a
	cmpi.l #0x0, %d4
	bpl.s L2404e
L2404a:
	jmp L2435e(%pc)
L2404e:
	movea.l %a3, %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	move.l %d0, %d6
	move.l 0x24c(%a2), %d0
	sub.l %d0, %d4
	move.w 0x220(%a2), %d0
	ext.l %d0
	add.l %d0, %d4
L24066:
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	cmp.l %d4, %d0
	bgt.s L2409c
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	sub.l %d0, %d4
	addq.l #0x1, %d6
	bra.s L24066
L2409c:
	move.l %d6, %d3
	asl.l #0x2, %d3
	movea.l %a3, %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.l %d4, %d0
	asl.l #0x1, %d0
	move.l %d6, %d1
	asl.l #0x2, %d1
	add.l %a2, %d1
	movea.l %d1, %a1
	movea.l (%a1), %a1
	moveq #12,%d1
	adda.l %d1, %a1
	add.l %a1, %d0
	movea.l %d0, %a1
	move.w (%a1), %d0
	ext.l %d0
	adda.l %d0, %a0
	movea.l %a0, %a4
	move.l %a0, -(%a7)
	move.l %d5, -(%a7)
	pea.l -0x124(%a6)
	pea.l -0x24(%a6)
	move.l %a3, -(%a7)
	jsr CText..GetWord(%pc)
	move.b -0x124(%a6), %d0
	bne.s L240ee
	cmpi.b #0x7f, -0x123(%a6)
	bne.s L240ee
	jmp L2435e(%pc)
L240ee:
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x6(%a0), %d0
	add.l %d0, %d4
	moveq #0,%d0
	move.l %d0, %d6
L24108:
	movea.l %a3, %a0
	move.w 0x218(%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	ble.w L2435e
	movea.l %a3, %a2
	tst.l 0x240(%a2)
	beq.s L2413c
	cmpi.b #0xff, -0x124(%a6)
	beq.s L2413c
	move.l %a4, -(%a7)
	move.l %d4, -(%a7)
	move.w 0x2e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..DrawOneLine(%pc)
	bra.w L24234
L2413c:
	move.l %d4, %d7
	movea.l %a3, %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x6(%a0), %d0
	movea.l %a3, %a0
	move.w 0x220(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	sub.l %d0, %d7
	move.w 0x24(%a0), %d0
	ext.l %d0
	cmp.l %d7, %d0
	bgt.s L24178
	move.w 0x1e(%a0), %d0
	ext.l %d0
	move.l %d0, -0x4(%a6)
	bra.s L241ee
L24178:
	movea.l %a3, %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l %d7, %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d3
	ext.l %d3
	sub.l %d3, %d1
	sub.l %d1, %d0
	bpl.s L241be
	move.w 0x26(%a2), %d0
	muls.w 0x28(%a2), %d0
	move.w 0x28(%a2), %d1
	ext.l %d1
	sub.l %d3, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0x4(%a6)
	bra.s L241ee
L241be:
	movea.l %a3, %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l %d7, %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0x4(%a6)
L241ee:
	movea.l %a3, %a2
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, -0x8(%a6)
	move.w 0x2e(%a2), %d0
	move.w %d0, 0x30(%a2)
	pea.l -0x124(%a6)
	move.w -0x1c(%a6), %d0
	ext.l %d0
	move.w 0x14(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.w 0x2e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..DrawLine(%pc)
	move.w -0x6(%a6), 0x30(%a2)
L24234:
	movea.l %a3, %a2
	move.w 0x21a(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	tst.l 0x240(%a2)
	beq.s L24268
	cmpi.b #0xff, -0x124(%a6)
	beq.s L24268
	move.l %a4, -(%a7)
	move.l %d4, -(%a7)
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..DrawOneLine(%pc)
	bra.w L24348
L24268:
	move.l %d4, %d7
	movea.l %a3, %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x6(%a0), %d0
	movea.l %a3, %a0
	move.w 0x220(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	sub.l %d0, %d7
	move.w 0x24(%a0), %d0
	ext.l %d0
	cmp.l %d7, %d0
	bgt.s L242a4
	move.w 0x1e(%a0), %d0
	ext.l %d0
	move.l %d0, -0x4(%a6)
	bra.s L2431a
L242a4:
	movea.l %a3, %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l %d7, %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d3
	ext.l %d3
	sub.l %d3, %d1
	sub.l %d1, %d0
	bpl.s L242ea
	move.w 0x26(%a2), %d0
	muls.w 0x28(%a2), %d0
	move.w 0x28(%a2), %d1
	ext.l %d1
	sub.l %d3, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0x4(%a6)
	bra.s L2431a
L242ea:
	movea.l %a3, %a2
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.l %d7, %d1
	jsr JT.ULMULT(%a5)
	move.w 0x28(%a2), %d1
	ext.l %d1
	move.w 0x214(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	sub.l %d1, %d0
	asl.l #0x1, %d0
	moveq #52,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0x4(%a6)
L2431a:
	pea.l -0x124(%a6)
	move.w -0x1c(%a6), %d0
	ext.l %d0
	movea.l %a3, %a2
	move.w 0x14(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.w 0x30(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CText..DrawLine(%pc)
L24348:
	movea.l %a3, %a0
	move.w 0x21a(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	addq.l #0x1, %d6
	bra.w L24108
L2435e:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CText..DoCommand:			| 0x2436c
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.s L24398
	moveq #7,%d1
	cmp.l %d1, %d0
	beq.s L243a6
	moveq #6,%d1
	cmp.l %d1, %d0
	beq.s L243b4
	moveq #8,%d1
	cmp.l %d1, %d0
	beq.s L243c2
	bra.s L243ce
L24398:
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L243ce
L243a6:
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L243ce
L243b4:
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L243ce
L243c2:
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L243ce:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
