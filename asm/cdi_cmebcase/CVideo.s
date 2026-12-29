CVideo..SwitchOneLct:			| 0x2b0d6
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l %d4, %d3
	asl.l #0x2, %d3
	movea.l %a3, %a2
	moveq #106,%d0
	adda.l %d0, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.b 0x19(%a0), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	move.l %d4, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	moveq #106,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	move.b %d0, 0x19(%a0)
	move.l %d4, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.b 0x19(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	move.l %d4, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	moveq #106,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	move.l %d0, %d5
	clr.l -(%a7)
	move.l %d0, -(%a7)
	move.l %d4, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	moveq #98,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x4(%a0), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_flnk(%a5)
	lea.l 0x10(%a7), %a7
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVideo..IVideo:			| 0x2b17a
	link.w %a6, #0xffd4
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xe(%a6), %d4
	movea.l 0x12(%a6), %a4
	move.l 0x16(%a6), -(%a7)
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr CView..IView(%pc)
	movea.l %a3, %a0
	move.l G.022e(%a5), 0x5e(%a0)
	move.b 0xc(%a6), %d3
	move.b %d3, 0x4a(%a0)
	move.b %d3, 0x57(%a0)
	moveq #0,%d0
	move.l %d0, 0x40(%a0)
	move.l %a0, -(%a7)
	jsr CVideo..SetCompatMode(%pc)
	cmpi.b #0x1, 0xc(%a6)
	bne.s L2b1de
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	move.l 0x5e(%a2), -(%a7)
	jsr JT.dc_intl(%a5)
	addq.w #0x8, %a7
	move.w 0x5c(%a2), %d0
	asl.w #0x1, %d0
	move.w %d0, 0x5c(%a2)
	bra.s L2b1ea
L2b1de:
	clr.l -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_intl(%a5)
	addq.w #0x8, %a7
L2b1ea:
	movea.l %a3, %a2
	move.w #0x180, 0x5a(%a2)
	move.w 0x5c(%a2), %d0
	ext.l %d0
	asl.l #0x3, %d0
	move.l %d0, -(%a7)
	jsr JT.malloc(%a5)
	addq.w #0x4, %a7
	move.l %d0, 0x38(%a2)
	tst.l %d0
	beq.s L2b222
	move.w 0x5c(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	move.l %d0, -(%a7)
	jsr JT.malloc(%a5)
	addq.w #0x4, %a7
	move.l %d0, 0x3c(%a2)
	tst.l %d0
	bne.s L2b228
L2b222:
	moveq #-1,%d0
	jmp L2b3fa(%pc)
L2b228:
	moveq #16,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x2c(%a6)
	tst.l %d0
	beq.s L2b266
	move.l %d0, -0x20(%a6)
	move.l %d0, -0x1c(%a6)
	move.l %d0, -0x18(%a6)
	move.l %d0, -0x14(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x18(%a6), %a0
	move.l %a2, (%a0)
	lea.l G.3024(%a5), %a2
	movea.l -0x1c(%a6), %a0
	move.l %a2, (%a0)
	movea.l -0x20(%a6), %a0
	move.l %a2, (%a0)
L2b266:
	move.l -0x2c(%a6), %d0
	movea.l %a3, %a2
	move.l %d0, 0x14(%a2)
	move.l 0x14(%a2), -(%a7)
	jsr CList..IList(%pc)
	move.w 0x5c(%a2), %d0
	ext.l %d0
	asl.l #0x3, %d0
	move.l %d0, -(%a7)
	move.l 0x38(%a2), -(%a7)
	jsr JT.ClearBuff(%a5)
	addq.w #0x8, %a7
	move.w 0x5c(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	move.l %d0, -(%a7)
	move.l 0x3c(%a2), -(%a7)
	jsr JT.ClearBuff(%a5)
	addq.w #0x8, %a7
	moveq #0,%d0
	move.l %d0, %d5
L2b2a4:
	cmpi.l #0x2, %d5
	bge.w L2b3b0
	moveq #14,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x28(%a6)
	tst.l %d0
	beq.s L2b2d8
	move.l %d0, -0x10(%a6)
	move.l %d0, -0xc(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l G.29b6(%a5), %a0
	movea.l -0x10(%a6), %a1
	move.l %a0, (%a1)
L2b2d8:
	move.l -0x28(%a6), %d0
	move.l %d5, %d3
	asl.l #0x2, %d3
	movea.l %a3, %a2
	moveq #98,%d1
	adda.l %d1, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l %d0, (%a0)
	moveq #40,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x24(%a6)
	tst.l %d0
	beq.s L2b316
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l G.29a6(%a5), %a0
	movea.l -0x8(%a6), %a1
	move.l %a0, (%a1)
L2b316:
	move.l -0x24(%a6), %d0
	move.l %d5, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	moveq #106,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	move.l %d5, -(%a7)
	clr.l -(%a7)
	move.b 0xc(%a6), %d3
	ext.w %d3
	ext.l %d3
	move.l %d3, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %d5, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	moveq #98,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr FctObj..Create(%pc)
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L2b3a6
	move.l %d5, -(%a7)
	movea.l %a3, %a0
	move.w 0x5c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %d3, -(%a7)
	move.l %d5, %d0
	asl.l #0x2, %d0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr LctObj..Create(%pc)
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L2b3a6
	move.l %d5, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	move.l %d5, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	moveq #98,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr FctObj..LinkLct(%pc)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L2b3aa
L2b3a6:
	moveq #-1,%d0
	bra.s L2b3fa
L2b3aa:
	addq.l #0x1, %d5
	bra.w L2b2a4
L2b3b0:
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #72,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CVideo..SetClutEntry(%pc)
	move.l #0x80, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #72,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CVideo..SetClutEntry(%pc)
	movea.l %a3, %a0
	move.b #0x7, 0x54(%a0)
	move.b #0x7, 0x55(%a0)
	moveq #0,%d0
	move.l %d0, 0x46(%a0)
	move.b #0x1, 0x56(%a0)
	clr.b 0x44(%a0)
	move.l %a0, -(%a7)
	jsr CVideo..InizCursor(%pc)
	moveq #0,%d0
L2b3fa:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x12(%a7), %a7
	jmp (%a0)

CVideo..SetCompatMode:			| 0x2b408
	link.w %a6, #0xfff8
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	clr.w %d0
	move.w %d0, %d3
	clr.b -0x4(%a6)
	movea.l %a2, %a0
	move.w #0xf0, 0x5c(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	jsr JT.csd_devname(%a5)
	addq.w #0x8, %a7
	movea.l %d0, %a4
	tst.l %d0
	beq.w L2b558
	move.l %a4, -(%a7)
	jsr JT.csd_devparam(%a5)
	addq.w #0x4, %a7
	movea.l %d0, %a3
	move.l %d0, -0x8(%a6)
L2b448:
	movea.l -0x8(%a6), %a0
	tst.b (%a0)
	beq.w L2b548
	moveq #6,%d0
	move.l %d0, -(%a7)
	pea.l G.0220(%a5)	| "LI=625"
	move.l -0x8(%a6), -(%a7)
	jsr JT.strncmp(%a5)
	lea.l 0xc(%a7), %a7
	tst.l %d0
	bne.s L2b478
	movea.l %a2, %a0
	move.w #0x118, 0x5c(%a0)
	addq.l #0x6, -0x8(%a6)
	bra.s L2b448
L2b478:
	moveq #8,%d0
	move.l %d0, -(%a7)
	pea.l G.0218(%a5)	| "LI=\042625\042"
	move.l -0x8(%a6), -(%a7)
	jsr JT.strncmp(%a5)
	lea.l 0xc(%a7), %a7
	tst.l %d0
	bne.s L2b49e
	movea.l %a2, %a0
	move.w #0x118, 0x5c(%a0)
	addq.l #0x8, -0x8(%a6)
	bra.s L2b448
L2b49e:
	moveq #6,%d0
	move.l %d0, -(%a7)
	pea.l G.020e(%a5)	| "LI=525"
	move.l -0x8(%a6), -(%a7)
	jsr JT.strncmp(%a5)
	lea.l 0xc(%a7), %a7
	tst.l %d0
	bne.s L2b4c4
	movea.l %a2, %a0
	move.w #0xf0, 0x5c(%a0)
	addq.l #0x6, -0x8(%a6)
	bra.s L2b448
L2b4c4:
	moveq #8,%d0
	move.l %d0, -(%a7)
	pea.l G.0206(%a5)	| "LI=\042525\042"
	move.l -0x8(%a6), -(%a7)
	jsr JT.strncmp(%a5)
	lea.l 0xc(%a7), %a7
	tst.l %d0
	bne.s L2b4ec
	movea.l %a2, %a0
	move.w #0xf0, 0x5c(%a0)
	addq.l #0x8, -0x8(%a6)
	bra.w L2b448
L2b4ec:
	moveq #2,%d0
	move.l %d0, -(%a7)
	pea.l G.01fc(%a5)
	move.l -0x8(%a6), -(%a7)
	jsr JT.strncmp(%a5)
	lea.l 0xc(%a7), %a7
	tst.l %d0
	bne.s L2b516
	clr.w %d0
	move.w %d0, %d3
	move.b #0x1, -0x4(%a6)
	addq.l #0x2, -0x8(%a6)
	bra.w L2b448
L2b516:
	move.b -0x4(%a6), %d0
	bne.s L2b540
	moveq #3,%d0
	move.l %d0, -(%a7)
	pea.l G.01f8(%a5)	| "MON"
	move.l -0x8(%a6), -(%a7)
	jsr JT.strncmp(%a5)
	lea.l 0xc(%a7), %a7
	tst.l %d0
	bne.s L2b540
	moveq #1,%d0
	move.w %d0, %d3
	addq.l #0x2, -0x8(%a6)
	bra.w L2b448
L2b540:
	addq.l #0x1, -0x8(%a6)
	bra.w L2b448
L2b548:
	move.l %a3, -(%a7)
	jsr JT.free(%a5)
	addq.w #0x4, %a7
	move.l %a4, -(%a7)
	jsr JT.free(%a5)
	addq.w #0x4, %a7
L2b558:
	movea.l %a2, %a0
	move.w 0x5c(%a0), %d0
	cmpi.w #0xf0, %d0
	bne.s L2b578
	move.w %d3, %d0
	beq.s L2b578
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_setcmp(%a5)
	addq.w #0x8, %a7
	bra.s L2b584
L2b578:
	clr.l -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_setcmp(%a5)
	addq.w #0x8, %a7
L2b584:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideo..Dispose:			| 0x2b590
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	tst.l 0x40(%a2)
	beq.s L2b5aa
	move.l %a2, -(%a7)
	jsr CVideo..StopVideo(%pc)
L2b5aa:
	movea.l %a3, %a2
	move.l 0x62(%a2), -(%a7)
	jsr JT.__dl(%a5)
	move.l 0x66(%a2), -(%a7)
	jsr JT.__dl(%a5)
	move.l 0x6a(%a2), -(%a7)
	jsr JT.__dl(%a5)
	move.l 0x6e(%a2), -(%a7)
	jsr JT.__dl(%a5)
	clr.w %d0
	move.w %d0, %d3
L2b5d0:
	move.w %d3, %d0
	ext.l %d0
	movea.l %a3, %a0
	movea.l 0x14(%a0), %a0
	move.l 0x4(%a0), %d1
	cmp.l %d1, %d0
	bge.s L2b606
	move.w %d3, %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	movea.l 0x14(%a0), %a0
	add.l 0xc(%a0), %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	movea.l %d0, %a4
	move.l %d0, -(%a7)
	movea.l %d0, %a0
	movea.l (%a0), %a0
	movea.l (%a0), %a0
	jsr (%a0)
	addq.w #0x1, %d3
	bra.s L2b5d0
L2b606:
	movea.l %a3, %a2
	tst.l 0x38(%a2)
	beq.s L2b618
	move.l 0x38(%a2), -(%a7)
	jsr JT.free(%a5)
	addq.w #0x4, %a7
L2b618:
	movea.l %a3, %a2
	tst.l 0x3c(%a2)
	beq.s L2b62a
	move.l 0x3c(%a2), -(%a7)
	jsr JT.free(%a5)
	addq.w #0x4, %a7
L2b62a:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideo..ShowCursor:			| 0x2b636
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_show(%a5)
	addq.w #0x4, %a7
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideo..HideCursor:			| 0x2b654
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_hide(%a5)
	addq.w #0x4, %a7
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideo..InizCursor:			| 0x2b672
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	move.w 0x5c(%a0), %d0
	cmpi.w #0x118, %d0
	bne.s L2b6b0
	moveq #40,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_org(%a5)
	lea.l 0xc(%a7), %a7
	moveq #40,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.pt_org(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L2b6d0
L2b6b0:
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_org(%a5)
	lea.l 0xc(%a7), %a7
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_pos(%a5)
	lea.l 0xc(%a7), %a7
L2b6d0:
	movea.l %a3, %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.l %d0, -(%a7)
	move.w 0x5a(%a2), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.pt_pos(%a5)
	lea.l 0xc(%a7), %a7
	move.w 0x5c(%a2), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.l %d0, -(%a7)
	move.w 0x5a(%a2), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_pos(%a5)
	lea.l 0xc(%a7), %a7
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_hide(%a5)
	addq.w #0x4, %a7
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_col(%a5)
	addq.w #0x8, %a7
	moveq #112,%d0
	move.l %d0, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_blnk(%a5)
	addq.w #0x8, %a7
	move.l G.0226(%a5), -(%a7)
	clr.l -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	movea.l G.0226(%a5), %a0
	move.l 0x24(%a0), -(%a7)
	move.l 0x20(%a0), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideo..MoveCursor:			| 0x2b76a
	link.w %a6, #0x0
	move.w 0xe(%a6), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.l %d0, -(%a7)
	move.w 0xc(%a6), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_pos(%a5)
	lea.l 0xc(%a7), %a7
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVideo..StopVideo:			| 0x2b796
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	tst.l 0x40(%a0)
	bne.s L2b7aa
	bra.s L2b7c2
L2b7aa:
	moveq #0,%d0
	movea.l %a2, %a0
	move.l %d0, 0x40(%a0)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_exec(%a5)
	lea.l 0xc(%a7), %a7
L2b7c2:
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideo..ActiveVideo:			| 0x2b7cc
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	movea.l 0x62(%a2), %a0
	tst.l 0x4(%a0)
	beq.s L2b7ee
	movea.l 0x62(%a2), %a0
	move.l 0x4(%a0), %d0
	bra.s L2b7f0
L2b7ee:
	moveq #0,%d0
L2b7f0:
	move.l %d0, %d3
	movea.l 0x66(%a2), %a0
	tst.l 0x4(%a0)
	beq.s L2b806
	movea.l 0x66(%a2), %a0
	move.l 0x4(%a0), %d0
	bra.s L2b808
L2b806:
	moveq #0,%d0
L2b808:
	move.l %d0, %d4
	tst.l 0x40(%a2)
	beq.s L2b812
	bra.s L2b85a
L2b812:
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x40(%a2)
	move.l %d4, -(%a7)
	move.l %d3, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_exec(%a5)
	lea.l 0xc(%a7), %a7
	move.b 0x55(%a2), %d0
	moveq #4,%d1
	cmp.b %d1, %d0
	bne.s L2b85a
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CVideo..SetType(%pc)
	moveq #4,%d0
	move.l %d0, -(%a7)
	jsr JT.sleep(%a5)
	addq.w #0x4, %a7
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CVideo..SetType(%pc)
L2b85a:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideo..RefreshPlanes:			| 0x2b866
	link.w %a6, #0xfffc
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	tst.l 0x46(%a0)
	beq.s L2b87a
	bra.s L2b8e2
L2b87a:
	pea.l -0x4(%a6)
	move.l %a2, -(%a7)
	jsr CVideo..BuildLineTable(%pc)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr CVideo..BuildLctsFromLineTable(%pc)
	clr.l -(%a7)
	movea.l %a2, %a0
	move.l 0x6a(%a0), -(%a7)
	jsr LctObj..WriteBuff(%pc)
	clr.l -(%a7)
	movea.l %a2, %a0
	move.l 0x6e(%a0), -(%a7)
	jsr LctObj..WriteBuff(%pc)
	movea.l %a2, %a0
	move.l 0x6a(%a0), -(%a7)
	move.l 0x62(%a0), -(%a7)
	jsr FctObj..SwitchLct(%pc)
	movea.l %a2, %a0
	move.l 0x6e(%a0), -(%a7)
	move.l 0x66(%a0), -(%a7)
	jsr FctObj..SwitchLct(%pc)
	moveq #3,%d0
	move.l %d0, -(%a7)
	jsr WaitTicks(%pc)
	addq.w #0x4, %a7
	clr.l -(%a7)
	movea.l %a2, %a0
	move.l 0x6a(%a0), -(%a7)
	jsr LctObj..WriteBuff(%pc)
	clr.l -(%a7)
	movea.l %a2, %a0
	move.l 0x6e(%a0), -(%a7)
	jsr LctObj..WriteBuff(%pc)
L2b8e2:
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideo..LockScreen:			| 0x2b8ec
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	moveq #1,%d0
	movea.l %a2, %a0
	move.l %d0, 0x46(%a0)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideo..UnlockScreen:			| 0x2b908
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x46(%a2)
	move.l %a2, -(%a7)
	jsr CVideo..RefreshPlanes(%pc)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideo..BuildLineTable:			| 0x2b92e
	link.w %a6, #0xffe4
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	movea.l %a3, %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	asl.l #0x3, %d0
	move.l %d0, -(%a7)
	move.l 0x38(%a2), -(%a7)
	jsr JT.ClearBuff(%a5)
	addq.w #0x8, %a7
	movea.l 0x14(%a2), %a0
	move.l 0x4(%a0), %d0
	subq.l #0x1, %d0
	move.l %d0, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, -0x4(%a6)
	move.w 0x5c(%a2), %d1
	ext.l %d1
	move.l %d1, -0x8(%a6)
	movea.l %a4, %a0
	move.l %d0, (%a0)
	move.l -0xc(%a6), %d7
L2b97a:
	cmpi.l #0x0, %d7
	bmi.w L2bab2
	move.l %d7, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	movea.l 0x14(%a0), %a0
	add.l 0xc(%a0), %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	move.l %d0, -0x18(%a6)
	movea.l %d0, %a0
	tst.l 0x24(%a0)
	bne.s L2b9a6
	bra.w L2baac
L2b9a6:
	movea.l -0x18(%a6), %a2
	move.w 0x22(%a2), %d0
	move.w %d0, %d5
	move.w 0x1e(%a2), %d0
	sub.w 0x1a(%a2), %d0
	move.w %d0, %d6
	movea.l %a3, %a0
	move.b 0x4a(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.s L2b9dc
	move.w %d5, %d0
	asl.w #0x1, %d0
	move.w %d0, %d5
	movea.l -0x18(%a6), %a0
	tst.b 0x54(%a0)
	bne.s L2b9dc
	move.w %d6, %d0
	asl.w #0x1, %d0
	move.w %d0, %d6
L2b9dc:
	move.w %d5, %d0
	ext.l %d0
	asl.l #0x1, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	add.l 0x38(%a0), %d0
	move.l %d0, -0x14(%a6)
	movea.l -0x18(%a6), %a0
	tst.l 0x50(%a0)
	bne.s L2ba12
	movea.l -0x18(%a6), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	movea.l %a3, %a0
	move.b 0x44(%a0), %d1
	cmp.b %d1, %d0
	beq.s L2ba12
	addq.l #0x4, -0x14(%a6)
L2ba12:
	move.w %d5, %d0
	ext.l %d0
	move.w %d6, %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -0x10(%a6)
	moveq #0,%d0
	move.l %d0, -0x1c(%a6)
	movea.l -0x18(%a6), %a0
	tst.l 0x50(%a0)
	beq.s L2ba38
	move.l #0x40000000, -0x1c(%a6)
L2ba38:
	movea.l -0x18(%a6), %a0
	move.l 0x4c(%a0), %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.s L2ba4e
	ori.l #0x80000000, -0x1c(%a6)
L2ba4e:
	move.w %d5, %d4
L2ba50:
	move.w %d4, %d3
	ext.l %d3
	cmp.l -0x10(%a6), %d3
	bge.s L2ba7e
	cmp.l -0x8(%a6), %d3
	bge.s L2ba7e
	cmpi.w #0x0, %d4
	bpl.s L2ba68
	bra.s L2ba76
L2ba68:
	move.l -0x18(%a6), %d0
	or.l -0x1c(%a6), %d0
	movea.l -0x14(%a6), %a0
	move.l %d0, (%a0)
L2ba76:
	addq.w #0x1, %d4
	addq.l #0x8, -0x14(%a6)
	bra.s L2ba50
L2ba7e:
	movea.l -0x18(%a6), %a0
	tst.l 0x50(%a0)
	beq.s L2baac
	movea.l -0x14(%a6), %a0
	ori.l #0x20000000, (%a0)
	movea.l %a3, %a0
	move.b 0x4a(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.s L2baac
	addq.l #0x8, -0x14(%a6)
	movea.l -0x14(%a6), %a0
	ori.l #0x20000000, (%a0)
L2baac:
	subq.l #0x1, %d7
	bra.w L2b97a
L2bab2:
	movea.l %a3, %a2
	movea.l 0x38(%a2), %a0
	move.l #0x20000000, %d3
	or.l %d3, (%a0)
	move.b 0x4a(%a2), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.s L2bad2
	movea.l 0x38(%a2), %a0
	or.l %d3, 0x8(%a0)
L2bad2:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVideo..BuildLctsFromLineTable:			| 0x2bade
	link.w %a6, #0xffbc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d4
	movea.l %a4, %a2
	movea.l 0x6a(%a2), %a0
	move.l 0xc(%a0), %d0
	move.l %d0, -0x44(%a6)
	movea.l 0x6e(%a2), %a0
	move.l 0x10(%a0), %d0
	move.l %d0, -0x40(%a6)
	move.l 0x38(%a2), %d0
	move.l %d0, -0x34(%a6)
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -0x30(%a6)
	moveq #-1,%d0
	move.l %d0, -0x2c(%a6)
	moveq #-1,%d0
	move.l %d0, -0x28(%a6)
	moveq #0,%d0
	move.l %d0, -0x14(%a6)
	moveq #0,%d0
	move.l %d0, -0x10(%a6)
	move.l %d4, %d5
L2bb34:
	move.l %d5, %d0
	cmp.l -0x30(%a6), %d0
	bge.w L2c038
	movea.l -0x34(%a6), %a2
	move.l (%a2), %d0
	cmp.l -0x2c(%a6), %d0
	bne.s L2bb56
	move.l 0x4(%a2), %d0
	cmp.l -0x28(%a6), %d0
	beq.w L2bf54
L2bb56:
	movea.l -0x34(%a6), %a2
	move.l (%a2), %d0
	move.l %d0, -0x1c(%a6)
	move.l 0x4(%a2), %d0
	move.l %d0, -0x18(%a6)
	moveq #0,%d0
	move.l %d0, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
	movea.l %a4, %a3
	move.b 0x56(%a3), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, %d7
	move.l (%a2), %d0
	andi.l #0x20000000, %d0
	beq.s L2bb9c
	move.b 0x44(%a3), %d0
	ext.w %d0
	ext.l %d0
	addi.l #0xc2000000, %d0
	move.l %d0, %d6
	bra.s L2bba2
L2bb9c:
	move.l #0x10000000, %d6
L2bba2:
	move.l -0x18(%a6), %d0
	beq.s L2bbc2
	movea.l -0x18(%a6), %a2
	movea.l 0xc(%a2), %a0
	tst.b 0x1b(%a0)
	bne.s L2bbbc
	move.l %a2, -0xc(%a6)
	bra.s L2bbc2
L2bbbc:
	move.l -0x18(%a6), -0x8(%a6)
L2bbc2:
	move.l -0x1c(%a6), %d0
	beq.s L2bc08
	movea.l -0x1c(%a6), %a2
	movea.l 0xc(%a2), %a0
	tst.b 0x1b(%a0)
	bne.s L2bbdc
	move.l %a2, -0xc(%a6)
	bra.s L2bbe2
L2bbdc:
	move.l -0x1c(%a6), -0x8(%a6)
L2bbe2:
	movea.l -0x1c(%a6), %a0
	tst.l 0x50(%a0)
	beq.s L2bc08
	movea.l -0x1c(%a6), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	addi.l #0xc2000000, %d0
	move.l %d0, %d6
	moveq #1,%d0
	move.l %d0, %d7
L2bc08:
	movea.l -0xc(%a6), %a0
	cmpa.l -0x14(%a6), %a0
	beq.w L2bca2
	movea.l -0xc(%a6), %a0
	movea.l 0xc(%a0), %a0
	move.w 0x10(%a0), %d0
	ext.l %d0
	move.l %d0, -0x24(%a6)
	movea.l %a4, %a0
	move.b 0x4a(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.s L2bc5e
	movea.l -0xc(%a6), %a2
	tst.b 0x54(%a2)
	bne.s L2bc4a
	move.l %d5, %d0
	asr.l #0x1, %d0
	sub.w 0x22(%a2), %d0
	move.w %d0, -0x4(%a6)
	bra.s L2bc6c
L2bc4a:
	move.w %d5, %d0
	movea.l -0xc(%a6), %a0
	move.w 0x22(%a0), %d1
	asl.w #0x1, %d1
	sub.w %d1, %d0
	move.w %d0, -0x4(%a6)
	bra.s L2bc6c
L2bc5e:
	move.w %d5, %d0
	movea.l -0xc(%a6), %a0
	sub.w 0x22(%a0), %d0
	move.w %d0, -0x4(%a6)
L2bc6c:
	move.w -0x4(%a6), %d0
	ext.l %d0
	movea.l -0xc(%a6), %a2
	move.w 0x1a(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l -0x24(%a6), %d1
	jsr JT.ULMULT(%a5)
	move.w 0x18(%a2), %d1
	ext.l %d1
	move.w 0x20(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	add.l %d1, %d0
	movea.l 0xc(%a2), %a0
	add.l 0x4(%a0), %d0
	move.l %d0, -0x3c(%a6)
L2bca2:
	movea.l -0x8(%a6), %a0
	cmpa.l -0x10(%a6), %a0
	beq.w L2bd3c
	movea.l -0x8(%a6), %a0
	movea.l 0xc(%a0), %a0
	move.w 0x10(%a0), %d0
	ext.l %d0
	move.l %d0, -0x20(%a6)
	movea.l %a4, %a0
	move.b 0x4a(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.s L2bcf8
	movea.l -0x8(%a6), %a2
	tst.b 0x54(%a2)
	bne.s L2bce4
	move.l %d5, %d0
	asr.l #0x1, %d0
	sub.w 0x22(%a2), %d0
	move.w %d0, -0x4(%a6)
	bra.s L2bd06
L2bce4:
	move.w %d5, %d0
	movea.l -0x8(%a6), %a0
	move.w 0x22(%a0), %d1
	asl.w #0x1, %d1
	sub.w %d1, %d0
	move.w %d0, -0x4(%a6)
	bra.s L2bd06
L2bcf8:
	move.w %d5, %d0
	movea.l -0x8(%a6), %a0
	sub.w 0x22(%a0), %d0
	move.w %d0, -0x4(%a6)
L2bd06:
	move.w -0x4(%a6), %d0
	ext.l %d0
	movea.l -0x8(%a6), %a2
	move.w 0x1a(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l -0x20(%a6), %d1
	jsr JT.ULMULT(%a5)
	move.w 0x18(%a2), %d1
	ext.l %d1
	move.w 0x20(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	add.l %d1, %d0
	movea.l 0xc(%a2), %a0
	add.l 0x4(%a0), %d0
	move.l %d0, -0x38(%a6)
L2bd3c:
	move.l -0xc(%a6), %d0
	bne.w L2bdfa
	move.l -0x8(%a6), %d3
	beq.s L2bd52
	movea.l %d3, %a0
	move.l 0x4c(%a0), %d0
	bra.s L2bd54
L2bd52:
	moveq #0,%d0
L2bd54:
	asl.l #0x8, %d0
	move.l %d7, %d1
	moveq #23,%d2
	asl.l %d2, %d1
	addi.l #0xc1000000, %d1
	add.l %d1, %d0
	movea.l -0x44(%a6), %a0
	addq.l #0x4, -0x44(%a6)
	move.l %d0, (%a0)
	movea.l -0x44(%a6), %a0
	addq.l #0x4, -0x44(%a6)
	move.l %d6, (%a0)
	tst.l %d3
	beq.s L2bd98
	movea.l %d3, %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1c(%a0), %d0
	ext.w %d0
	ext.l %d0
	lea.l G.2e60(%a5), %a0
	move.b (%a0, %d0.w), %d0
	ext.w %d0
	ext.l %d0
	bra.s L2bd9a
L2bd98:
	moveq #0,%d0
L2bd9a:
	asl.l #0x8, %d0
	move.w G.0222(%a5), %d1
	ext.l %d1
	moveq #18,%d2
	asl.l %d2, %d1
	addi.l #0xc0002010, %d1
	add.l %d1, %d0
	moveq #16,%d1
	add.l %d1, %d0
	movea.l -0x44(%a6), %a0
	addq.l #0x4, -0x44(%a6)
	move.l %d0, (%a0)
	move.l #0x10000000, %d3
	movea.l -0x44(%a6), %a0
	addq.l #0x4, -0x44(%a6)
	move.l %d3, (%a0)
	movea.l -0x44(%a6), %a0
	addq.l #0x4, -0x44(%a6)
	move.l %d3, (%a0)
	movea.l %a4, %a0
	movea.l 0x6a(%a0), %a0
	move.l 0x14(%a0), %d0
	andi.l #0xffffff, %d0
	ori.l #0x40000000, %d0
	movea.l -0x44(%a6), %a0
	addq.l #0x4, -0x44(%a6)
	move.l %d0, (%a0)
	bra.w L2beca
L2bdfa:
	move.l -0x8(%a6), %d3
	beq.s L2be08
	movea.l %d3, %a0
	move.l 0x4c(%a0), %d0
	bra.s L2be0a
L2be08:
	moveq #0,%d0
L2be0a:
	asl.l #0x8, %d0
	move.l %d7, %d1
	moveq #23,%d2
	asl.l %d2, %d1
	addi.l #0xc1000000, %d1
	add.l %d1, %d0
	movea.l -0xc(%a6), %a2
	add.l 0x4c(%a2), %d0
	movea.l -0x44(%a6), %a0
	addq.l #0x4, -0x44(%a6)
	move.l %d0, (%a0)
	movea.l -0x44(%a6), %a0
	addq.l #0x4, -0x44(%a6)
	move.l %d6, (%a0)
	tst.l %d3
	beq.s L2be56
	movea.l %d3, %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1c(%a0), %d0
	ext.w %d0
	ext.l %d0
	lea.l G.2e60(%a5), %a0
	move.b (%a0, %d0.w), %d0
	ext.w %d0
	ext.l %d0
	bra.s L2be58
L2be56:
	moveq #0,%d0
L2be58:
	asl.l #0x8, %d0
	move.w G.0222(%a5), %d1
	ext.l %d1
	moveq #18,%d2
	asl.l %d2, %d1
	addi.l #0xc0002010, %d1
	add.l %d1, %d0
	moveq #16,%d1
	add.l %d1, %d0
	movea.l 0xc(%a2), %a0
	move.b 0x1c(%a0), %d1
	ext.w %d1
	ext.l %d1
	lea.l G.2e60(%a5), %a0
	move.b (%a0, %d1.w), %d1
	ext.w %d1
	ext.l %d1
	add.l %d1, %d0
	movea.l -0x44(%a6), %a0
	addq.l #0x4, -0x44(%a6)
	move.l %d0, (%a0)
	move.l 0x38(%a2), %d0
	movea.l -0x44(%a6), %a0
	addq.l #0x4, -0x44(%a6)
	move.l %d0, (%a0)
	move.l 0x44(%a2), %d0
	movea.l -0x44(%a6), %a0
	addq.l #0x4, -0x44(%a6)
	move.l %d0, (%a0)
	move.l -0x3c(%a6), %d0
	andi.l #0xffffff, %d0
	ori.l #0x40000000, %d0
	movea.l -0x44(%a6), %a0
	addq.l #0x4, -0x44(%a6)
	move.l %d0, (%a0)
L2beca:
	move.l -0x8(%a6), %d0
	bne.s L2bf0c
	move.l #0x10000000, %d3
	movea.l -0x40(%a6), %a0
	addq.l #0x4, -0x40(%a6)
	move.l %d3, (%a0)
	movea.l -0x40(%a6), %a0
	addq.l #0x4, -0x40(%a6)
	move.l %d3, (%a0)
	movea.l %a4, %a0
	movea.l 0x6e(%a0), %a0
	move.l 0x14(%a0), %d0
	andi.l #0xffffff, %d0
	ori.l #0x40000000, %d0
	movea.l -0x40(%a6), %a0
	addq.l #0x4, -0x40(%a6)
	move.l %d0, (%a0)
	bra.s L2bf46
L2bf0c:
	movea.l -0x8(%a6), %a2
	move.l 0x38(%a2), %d0
	movea.l -0x40(%a6), %a0
	addq.l #0x4, -0x40(%a6)
	move.l %d0, (%a0)
	move.l 0x44(%a2), %d0
	movea.l -0x40(%a6), %a0
	addq.l #0x4, -0x40(%a6)
	move.l %d0, (%a0)
	move.l -0x38(%a6), %d0
	andi.l #0xffffff, %d0
	ori.l #0x40000000, %d0
	movea.l -0x40(%a6), %a0
	addq.l #0x4, -0x40(%a6)
	move.l %d0, (%a0)
L2bf46:
	move.l -0xc(%a6), -0x14(%a6)
	move.l -0x8(%a6), -0x10(%a6)
	bra.s L2bfc4
L2bf54:
	move.l -0x44(%a6), -(%a7)
	movea.l -0x44(%a6), %a0
	moveq #-24,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	jsr JT.Move6Longs(%a5)
	addq.w #0x8, %a7
	move.l -0xc(%a6), %d0
	beq.s L2bf86
	move.l -0x3c(%a6), %d0
	andi.l #0xffffff, %d0
	ori.l #0x40000000, %d0
	movea.l -0x44(%a6), %a0
	move.l %d0, 0x14(%a0)
L2bf86:
	moveq #24,%d0
	add.l %d0, -0x44(%a6)
	move.l -0x40(%a6), -(%a7)
	movea.l -0x40(%a6), %a0
	moveq #-12,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	jsr JT.Move3Longs(%a5)
	addq.w #0x8, %a7
	move.l -0x8(%a6), %d0
	beq.s L2bfbe
	move.l -0x38(%a6), %d0
	andi.l #0xffffff, %d0
	ori.l #0x40000000, %d0
	movea.l -0x40(%a6), %a0
	move.l %d0, 0x8(%a0)
L2bfbe:
	moveq #12,%d0
	add.l %d0, -0x40(%a6)
L2bfc4:
	movea.l -0x34(%a6), %a0
	addq.l #0x4, -0x34(%a6)
	move.l (%a0), %d0
	move.l %d0, -0x2c(%a6)
	movea.l -0x34(%a6), %a0
	addq.l #0x4, -0x34(%a6)
	move.l (%a0), %d0
	move.l %d0, -0x28(%a6)
	movea.l %a4, %a0
	move.b 0x4a(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.s L2c022
	movea.l -0xc(%a6), %a0
	tst.b 0x54(%a0)
	bne.s L2bffe
	move.l %d5, %d0
	moveq #1,%d1
	and.l %d1, %d0
	beq.s L2c006
L2bffe:
	move.l -0x24(%a6), %d0
	add.l %d0, -0x3c(%a6)
L2c006:
	movea.l -0x8(%a6), %a0
	tst.b 0x54(%a0)
	bne.s L2c018
	move.l %d5, %d0
	moveq #1,%d1
	and.l %d1, %d0
	beq.s L2c032
L2c018:
	move.l -0x20(%a6), %d0
	add.l %d0, -0x38(%a6)
	bra.s L2c032
L2c022:
	move.l -0x24(%a6), %d0
	add.l %d0, -0x3c(%a6)
	move.l -0x20(%a6), %d0
	add.l %d0, -0x38(%a6)
L2c032:
	addq.l #0x1, %d5
	bra.w L2bb34
L2c038:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVideo..SetPlte:			| 0x2c044
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a2, %a0
	move.l 0x62(%a0), -(%a7)
	jsr FctObj..SetPlte(%pc)
	move.l %d0, %d4
	move.l %d3, %d0
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CVideo..SetClutEntry:			| 0x2c078
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	move.l 0x18(%a6), %d6
	move.l %d6, -(%a7)
	move.l %d5, -(%a7)
	move.l %d4, -(%a7)
	move.l %d3, -(%a7)
	movea.l %a2, %a0
	move.l 0x62(%a0), -(%a7)
	jsr FctObj..SetClutEntry(%pc)
	movem.l (%a7)+, %d3-%d6/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CVideo..SetTransCol:			| 0x2c0b4
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	move.l 0x18(%a6), %d6
	move.l %d5, -(%a7)
	move.l %d4, -(%a7)
	move.l %d3, -(%a7)
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l %a2, %a0
	moveq #98,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr FctObj..SetTransCol(%pc)
	movem.l (%a7)+, %d3-%d6/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CVideo..SetTransparency:			| 0x2c0f8
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %d4, -(%a7)
	move.l %d3, -(%a7)
	movea.l %a2, %a0
	move.l 0x62(%a0), -(%a7)
	jsr FctObj..SetTransparency(%pc)
	movem.l (%a7)+, %d3-%d4/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CVideo..SetPlaneOrder:			| 0x2c12c
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	move.b 0x44(%a0), %d0
	ext.w %d0
	ext.l %d0
	cmp.l 0xc(%a6), %d0
	bne.s L2c14a
	bra.s L2c158
L2c14a:
	movea.l %a3, %a2
	move.b 0xf(%a6), 0x44(%a2)
	move.l %a2, -(%a7)
	jsr CVideo..RefreshPlanes(%pc)
L2c158:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVideo..SetMixMode:			| 0x2c164
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	move.b 0x56(%a0), %d0
	ext.w %d0
	ext.l %d0
	cmp.l 0xc(%a6), %d0
	bne.s L2c182
	bra.s L2c190
L2c182:
	movea.l %a3, %a2
	move.b 0xf(%a6), 0x56(%a2)
	move.l %a2, -(%a7)
	jsr CVideo..RefreshPlanes(%pc)
L2c190:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVideo..SwapPlanes:			| 0x2c19c
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.b 0x44(%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CVideo..SetPlaneOrder(%pc)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideo..SetType:			| 0x2c1ca
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0x10(%a6), %d3
	movea.l %a4, %a2
	moveq #84,%d0
	adda.l %d0, %a2
	adda.l %d3, %a2
	move.b 0xf(%a6), (%a2)
	move.l 0xc(%a6), -(%a7)
	move.l %d3, %d0
	asl.l #0x2, %d0
	movea.l %a4, %a0
	moveq #98,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr FctObj..LoadDisplayParameters(%pc)
	cmpi.l #0x8, 0xc(%a6)
	bne.s L2c22e
	move.l #0x80, -(%a7)
	move.l #0x80, -(%a7)
	move.l #0x80, -(%a7)
	move.l %d3, %d0
	asl.l #0x2, %d0
	movea.l %a4, %a0
	moveq #98,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr FctObj..SetDYUVStartColor(%pc)
L2c22e:
	moveq #9,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a2
	move.b 0x55(%a2), %d0
	ext.w %d0
	ext.l %d0
	lea.l G.2e60(%a5), %a3
	move.b (%a3, %d0.w), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x8, %d0
	move.w G.0222(%a5), %d1
	ext.l %d1
	moveq #18,%d2
	asl.l %d2, %d1
	addi.l #0xc0002010, %d1
	add.l %d1, %d0
	moveq #16,%d1
	add.l %d1, %d0
	move.b 0x54(%a2), %d1
	ext.w %d1
	ext.l %d1
	move.b (%a3, %d1.w), %d1
	ext.w %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l 0x62(%a2), -(%a7)
	jsr FctObj..Write(%pc)
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CVideo..Dissolve:			| 0x2c28a
	link.w %a6, #0x0
	movem.l %d3-%d7/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	movea.l %a2, %a0
	move.b 0x56(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, %d5
	move.l %d3, %d0
	moveq #-3,%d1
	cmp.l %d1, %d0
	beq.s L2c2c2
	moveq #-2,%d1
	cmp.l %d1, %d0
	beq.s L2c2cc
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L2c2d6
	moveq #-4,%d1
	cmp.l %d1, %d0
	beq.s L2c2e0
	bra.s L2c2ea
L2c2c2:
	moveq #0,%d0
	move.l %d0, %d7
	moveq #8,%d0
	move.l %d0, %d6
	bra.s L2c2f0
L2c2cc:
	moveq #0,%d0
	move.l %d0, %d7
	moveq #2,%d0
	move.l %d0, %d6
	bra.s L2c2f0
L2c2d6:
	moveq #0,%d0
	move.l %d0, %d7
	moveq #1,%d0
	move.l %d0, %d6
	bra.s L2c2f0
L2c2e0:
	moveq #1,%d0
	move.l %d0, %d7
	moveq #1,%d0
	move.l %d0, %d6
	bra.s L2c2f0
L2c2ea:
	move.l %d3, %d7
	moveq #1,%d0
	move.l %d0, %d6
L2c2f0:
	moveq #63,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr CVideo..MatteMix(%pc)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr CVideo..SetMixMode(%pc)
	moveq #0,%d0
	move.l %d0, %d4
L2c30a:
	cmpi.l #0x40, %d4
	bge.s L2c336
	moveq #63,%d0
	sub.l %d4, %d0
	move.l %d0, -(%a7)
	move.l %d4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CVideo..MatteMix(%pc)
	move.l %d7, %d0
	beq.s L2c330
	move.l %d7, -(%a7)
	jsr WaitTicks(%pc)
	addq.w #0x4, %a7
L2c330:
	move.l %d6, %d0
	add.l %d0, %d4
	bra.s L2c30a
L2c336:
	clr.l -(%a7)
	moveq #63,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CVideo..MatteMix(%pc)
	move.l %a2, -(%a7)
	jsr CVideo..LockScreen(%pc)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CVideo..SetMixMode(%pc)
	move.l %a2, -(%a7)
	jsr CVideo..SwapPlanes(%pc)
	move.l %a2, -(%a7)
	jsr CVideo..UnlockScreen(%pc)
	move.l %a2, -(%a7)
	jsr CVideo..ClearMattes(%pc)
	movem.l (%a7)+, %d3-%d7/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVideo..MatteMix:			| 0x2c374
	link.w %a6, #0xfffc
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	movea.l %a3, %a2
	movea.l 0x6a(%a2), %a0
	move.l 0x10(%a0), %d0
	movea.l %d0, %a4
	move.l 0x38(%a2), %d0
	move.l %d0, -0x4(%a6)
	moveq #0,%d0
	move.l %d0, %d6
	move.l 0x38(%a2), %d0
	move.l %d0, -0x4(%a6)
L2c3ac:
	movea.l %a3, %a0
	move.w 0x5c(%a0), %d0
	ext.l %d0
	asl.l #0x1, %d0
	cmp.l %d6, %d0
	ble.w L2c464
	movea.l -0x4(%a6), %a0
	move.l (%a0), %d0
	andi.l #0x40000000, %d0
	move.l #0x40000000, %d1
	cmp.l %d1, %d0
	bne.s L2c40e
	movea.l -0x4(%a6), %a0
	movea.l (%a0), %a0
	movea.l 0xc(%a0), %a0
	tst.b 0x1b(%a0)
	bne.s L2c3f8
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l #0xd040fc00, (%a0)
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l #0xd1600001, (%a0)
	bra.s L2c45a
L2c3f8:
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l #0xd0400000, (%a0)
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l #0xd160fc01, (%a0)
	bra.s L2c45a
L2c40e:
	move.l %d5, %d0
	moveq #10,%d1
	asl.l %d1, %d0
	movea.l %a3, %a2
	tst.b 0x44(%a2)
	beq.s L2c420
	moveq #6,%d1
	bra.s L2c422
L2c420:
	moveq #4,%d1
L2c422:
	moveq #20,%d2
	asl.l %d2, %d1
	addi.l #0xd0000000, %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l %d0, (%a0)
	move.l %d4, %d0
	moveq #10,%d1
	asl.l %d1, %d0
	tst.b 0x44(%a2)
	beq.s L2c444
	moveq #4,%d1
	bra.s L2c446
L2c444:
	moveq #6,%d1
L2c446:
	moveq #20,%d2
	asl.l %d2, %d1
	addi.l #0xd1000000, %d1
	add.l %d1, %d0
	addq.l #0x1, %d0
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l %d0, (%a0)
L2c45a:
	addq.l #0x2, %d6
	addq.l #0x8, -0x4(%a6)
	bra.w L2c3ac
L2c464:
	movea.l %a3, %a0
	move.b 0x4a(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.s L2c48a
	moveq #16,%d0
	suba.l %d0, %a4
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l #0xd0000000, (%a0)
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l #0xd1000001, (%a0)
	bra.s L2c48c
L2c48a:
	subq.w #0x8, %a4
L2c48c:
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l #0xd0000000, (%a0)
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l #0xd1000000, (%a0)
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l %a3, %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	movea.l 0x6a(%a2), %a0
	move.l 0x10(%a0), -(%a7)
	move.l %d3, -(%a7)
	move.l 0x6a(%a2), -(%a7)
	jsr LctObj..WriteBlock(%pc)
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CVideo..ClearMattes:			| 0x2c4d2
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	movea.l 0x6a(%a0), %a0
	move.l 0xc(%a0), %d0
	movea.l %d0, %a4
	moveq #0,%d0
	move.l %d0, %d5
L2c4ee:
	movea.l %a3, %a0
	move.w 0x5c(%a0), %d0
	ext.l %d0
	asl.l #0x1, %d0
	cmp.l %d5, %d0
	ble.s L2c51c
	move.l #0x10000000, %d3
	move.l %d5, %d4
	asl.l #0x2, %d4
	add.l %a4, %d4
	movea.l %d4, %a0
	move.l %d3, (%a0)
	move.l %d5, %d0
	addq.l #0x1, %d0
	asl.l #0x2, %d0
	add.l %a4, %d0
	movea.l %d0, %a0
	move.l %d3, (%a0)
	addq.l #0x2, %d5
	bra.s L2c4ee
L2c51c:
	moveq #4,%d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l %a3, %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	clr.l -(%a7)
	move.l 0x6a(%a2), -(%a7)
	jsr LctObj..WriteBlock(%pc)
	clr.l -(%a7)
	clr.l -(%a7)
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l 0x6a(%a2), -(%a7)
	jsr LctObj..WriteBlock(%pc)
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
