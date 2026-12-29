CScrollList..IScrollList:			| 0x2155e
	link.w %a6, #0xfffc
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	movea.l 0x10(%a6), %a4
	move.l 0x20(%a6), -(%a7)
	move.l 0x18(%a6), -(%a7)
	move.l 0x1c(%a6), -(%a7)
	move.l %a4, -(%a7)
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr CText..IText(%pc)
	movea.l %a3, %a0
	move.l 0x14(%a6), 0x384(%a0)
	moveq #20,%d0
	adda.l %d0, %a0
	movea.l %a3, %a2
	lea.l 0x2c2(%a2), %a2
	move.l %a2, -0x4(%a6)
	move.l (%a0)+, (%a2)+
	move.l (%a0)+, (%a2)+
	movea.l -0x4(%a6), %a0
	subq.w #0x4, (%a0)
	movea.l %a3, %a2
	lea.l 0x2c6(%a2), %a2
	addq.w #0x2, (%a2)
	movea.l %a3, %a1
	subq.w #0x3, 0x2c4(%a1)
	addq.w #0x3, 0x2c8(%a1)
	move.w (%a0), %d0
	move.w %d0, 0x1c(%a1)
	move.w (%a2), %d0
	move.w %d0, 0x20(%a1)
	moveq #0,%d0
	move.l %d0, 0x2ca(%a1)
	clr.w %d0
	move.w %d0, 0x388(%a1)
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x1c(%a7), %a7
	jmp (%a0)

CScrollList..StartList:			| 0x215e0
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	lea.l 0x384(%a2), %a2
	move.l (%a2), -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	moveq #12,%d0
	move.l %d0, -(%a7)
	moveq #9,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #11,%d0
	move.l %d0, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l %a3, %a0
	move.w 0x2c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	lea.l 0x2c2(%a0), %a0
	move.l %a0, -(%a7)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	moveq #-1,%d0
	movea.l %a3, %a0
	move.l %d0, 0x260(%a0)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CScrollList..CloseList:			| 0x2165c
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.w 0x2c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	lea.l 0x2c2(%a2), %a2
	move.l %a2, -(%a7)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CText..ResetLCT(%pc)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CText..ResetLCT(%pc)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CScrollList..DoCommand:			| 0x216be
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	moveq #10,%d1
	cmp.l %d1, %d0
	beq.s L216fc
	moveq #11,%d1
	cmp.l %d1, %d0
	beq.s L2170c
	moveq #9,%d1
	cmp.l %d1, %d0
	beq.s L21716
	moveq #15,%d1
	cmp.l %d1, %d0
	beq.s L21726
	moveq #12,%d1
	cmp.l %d1, %d0
	beq.s L2174c
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L21756
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L21756
	bra.s L21772
L216fc:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x216(%a2)
	move.l %a2, -(%a7)
	jsr CText..PrevPage(%pc)
	bra.s L2177a
L2170c:
	moveq #-1,%d0
	movea.l %a3, %a0
	move.w %d0, 0x216(%a0)
	bra.s L2177a
L21716:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x216(%a2)
	move.l %a2, -(%a7)
	jsr CText..NextPage(%pc)
	bra.s L2177a
L21726:
	movea.l %a3, %a0
	tst.l 0x25c(%a0)
	beq.s L2177a
	movea.l %a3, %a2
	move.l 0x25c(%a2), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..GetControlInfo(%a5)
	movea.l %d0, %a4
	movea.l %d0, %a0
	move.l 0x10(%a0), -(%a7)
	move.l %a2, -(%a7)
	jsr CScrollList..ScrollToLine(%pc)
	bra.s L2177a
L2174c:
	moveq #1,%d0
	movea.l %a3, %a0
	move.w %d0, 0x216(%a0)
	bra.s L2177a
L21756:
	move.l %a3, -(%a7)
	jsr CScrollList..CloseList(%pc)
	move.l %d3, -(%a7)
	movea.l %a3, %a0
	move.l 0xc(%a0), -(%a7)
	movea.l 0xc(%a0), %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	bra.s L2177a
L21772:
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr CText..DoCommand(%pc)
L2177a:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CScrollList..DoLeave:			| 0x21786
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	clr.w %d0
	movea.l %a2, %a0
	move.w %d0, 0x216(%a0)
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CScrollList..DoIdle:			| 0x217aa
	link.w %a6, #0xfffc
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	pea.l -0x4(%a6)
	jsr JT.GetPtr(%a5)
	addq.w #0x4, %a7
	movea.l %a3, %a2
	move.w 0x216(%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L217d4
	move.l %a2, -(%a7)
	jsr CText..SmoothScrollDown(%pc)
	bra.s L217e6
L217d4:
	movea.l %a3, %a2
	move.w 0x216(%a2), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.s L217e6
	move.l %a2, -(%a7)
	jsr CText..SmoothScrollUp(%pc)
L217e6:
	movea.l %a3, %a2
	tst.l 0x2ca(%a2)
	bne.s L217f8
	move.l -0x4(%a6), -(%a7)
	move.l %a2, -(%a7)
	jsr CText..HiliteText(%pc)
L217f8:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CScrollList..DoClick:			| 0x21804
	link.w %a6, #0xfffc
	movem.l %d3-%d7/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0x254(%a2), %d0
	sub.w %d0, 0x16(%a6)
	moveq #20,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.l 0x14(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L21830
	jmp L21934(%pc)
L21830:
	move.w 0x16(%a6), %d0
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
	move.w %d0, 0x16(%a6)
	move.w 0x14(%a6), %d0
	sub.w 0x14(%a2), %d0
	move.w %d0, 0x14(%a6)
	move.w 0x220(%a2), %d0
	ext.l %d0
	move.w 0x16(%a6), %d3
	ext.l %d3
	add.l %d3, %d0
	move.l %d0, %d4
	move.l 0x24c(%a2), %d0
	add.l %d3, %d0
	move.l 0x250(%a2), %d1
	cmp.l %d1, %d0
	blt.s L2188e
	jmp L21934(%pc)
L2188e:
	movea.l 0x8(%a6), %a2
	move.w 0x222(%a2), %d3
	ext.l %d3
	move.l %d3, -0x4(%a6)
	asl.l #0x2, %d3
	lea.l 0x230(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	movea.l %d0, %a3
	move.l -0x4(%a6), %d0
	move.l %d0, %d6
	move.l %d4, %d7
L218b2:
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l 0x8(%a6), %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	cmp.l %d7, %d0
	bgt.s L218ec
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l 0x8(%a6), %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	sub.l %d0, %d7
	addq.l #0x1, %d6
	bra.s L218b2
L218ec:
	move.l %d6, %d3
	asl.l #0x2, %d3
	movea.l 0x8(%a6), %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	movea.l %d0, %a3
	move.l %d7, %d0
	asl.l #0x1, %d0
	move.l %d6, %d1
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
	adda.l %d0, %a3
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	move.l 0x14(%a6), -(%a7)
	move.l 0x8(%a6), -(%a7)
	movea.l 0x8(%a6), %a0
	movea.l (%a0), %a0
	movea.l 0x38(%a0), %a0
	jsr (%a0)
L21934:
	movem.l (%a7)+, %d3-%d7/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CScrollList..ListSelection:			| 0x21942
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0x10(%a6), %a3
	move.l 0x14(%a6), %d3
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CScrollList..ScrollToLine:			| 0x21964
	link.w %a6, #0xfff0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	move.l 0xc(%a6), %d4
	movea.l 0x8(%a6), %a0
	move.l 0x24c(%a0), %d0
	cmp.l %d4, %d0
	bne.s L21980
	jmp L21bd4(%pc)
L21980:
	moveq #0,%d0
	move.l %d0, %d5
L21984:
	move.l %d5, %d3
	moveq #4,%d0
	cmp.l %d0, %d3
	bge.s L219a4
	moveq #-1,%d0
	asl.l #0x2, %d3
	movea.l 0x8(%a6), %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.w %d0, (%a0)
	addq.l #0x1, %d5
	bra.s L21984
L219a4:
	movea.l 0x8(%a6), %a0
	tst.w 0x388(%a0)
	beq.w L21a88
	clr.w %d0
	movea.l 0x8(%a6), %a2
	move.w %d0, 0x222(%a2)
	move.l %d4, 0x24c(%a2)
	move.w 0x22a(%a2), %d0
	ext.l %d0
	move.l %d0, %d7
	move.l %d0, %d3
	move.w 0x4d2(%a2), %d0
	ext.l %d0
	sub.l %d0, %d3
	move.l %d3, -0x8(%a6)
	asl.l #0x1, %d3
	lea.l 0x38a(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	ext.l %d0
	movea.l 0x8(%a6), %a0
	move.w 0x228(%a0), %d3
	ext.l %d3
	sub.l %d3, %d0
	move.l %d0, %d6
	move.l %d3, -0x10(%a6)
	move.l -0x8(%a6), %d0
	move.l %d0, %d5
L219fa:
	movea.l 0x8(%a6), %a0
	move.w 0x388(%a0), %d0
	ext.l %d0
	cmp.l %d5, %d0
	ble.w L21bd4
	move.l %d4, %d0
	cmp.l %d6, %d0
	bge.s L21a5e
	move.w %d4, %d0
	add.w -0xe(%a6), %d0
	movea.l 0x8(%a6), %a2
	move.w %d0, 0x220(%a2)
	move.l %d7, -(%a7)
	move.w 0x222(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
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
	jmp L21bd4(%pc)
L21a5e:
	moveq #0,%d0
	move.l %d0, -0x10(%a6)
	move.l %d6, %d0
	sub.l %d0, %d4
	move.l %d5, %d0
	addq.l #0x1, %d0
	asl.l #0x1, %d0
	movea.l 0x8(%a6), %a0
	lea.l 0x38a(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, %d6
	addq.l #0x1, %d7
	addq.l #0x1, %d5
	bra.w L219fa
L21a88:
	moveq #0,%d0
	movea.l 0x8(%a6), %a2
	move.l %d0, 0x24c(%a2)
	clr.w %d0
	lea.l 0x222(%a2), %a2
	move.w %d0, (%a2)
	movea.l 0x8(%a6), %a0
	move.w 0x228(%a0), %d0
	move.w %d0, 0x220(%a0)
	move.w 0x22a(%a0), %d0
	ext.l %d0
	move.l %d0, %d7
	move.l %d0, -(%a7)
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	movea.l (%a0), %a0
	movea.l 0x34(%a0), %a0
	jsr (%a0)
L21ac0:
	move.l %d4, %d0
	beq.w L21bd4
	movea.l 0x8(%a6), %a2
	move.w 0x220(%a2), %d0
	ext.l %d0
	add.l %d4, %d0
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
	blt.w L21bc4
	movea.l 0x8(%a6), %a2
	lea.l 0x222(%a2), %a2
	move.w (%a2), %d3
	ext.l %d3
	move.l %d3, -0x4(%a6)
	asl.l #0x2, %d3
	movea.l 0x8(%a6), %a3
	lea.l 0x230(%a3), %a3
	add.l %a3, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	movea.l 0x8(%a6), %a4
	lea.l 0x220(%a4), %a4
	move.w (%a4), %d3
	ext.l %d3
	sub.l %d3, %d0
	sub.l %d0, %d4
	movea.l 0x8(%a6), %a0
	move.l -0x4(%a6), %d0
	asl.l #0x2, %d0
	add.l %a3, %d0
	movea.l %d0, %a1
	movea.l (%a1), %a1
	move.w 0x4(%a1), %d0
	ext.l %d0
	sub.l %d3, %d0
	add.l %d0, 0x24c(%a0)
	clr.w %d0
	move.w %d0, (%a4)
	move.w (%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L21b9c
	movea.l 0x8(%a6), %a0
	move.l 0x230(%a0), %d0
	move.l %d0, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, %d5
L21b5e:
	move.l %d5, %d3
	moveq #3,%d0
	cmp.l %d0, %d3
	bge.s L21b86
	addq.l #0x1, %d3
	asl.l #0x2, %d3
	movea.l 0x8(%a6), %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	move.l %d5, %d1
	asl.l #0x2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d5
	bra.s L21b5e
L21b86:
	move.l %d5, %d0
	asl.l #0x2, %d0
	movea.l 0x8(%a6), %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l -0xc(%a6), (%a0)
	bra.s L21ba4
L21b9c:
	movea.l 0x8(%a6), %a0
	addq.w #0x1, 0x222(%a0)
L21ba4:
	addq.l #0x1, %d7
	move.l %d7, %d0
	move.l %d0, -(%a7)
	movea.l 0x8(%a6), %a2
	move.w 0x222(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x34(%a0), %a0
	jsr (%a0)
	bra.w L21ac0
L21bc4:
	movea.l 0x8(%a6), %a2
	move.l %d4, %d0
	add.l %d0, 0x24c(%a2)
	move.w %d4, %d0
	add.w %d0, 0x220(%a2)
L21bd4:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
