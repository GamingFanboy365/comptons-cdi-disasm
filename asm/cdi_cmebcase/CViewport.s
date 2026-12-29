CViewport..IViewport:			| 0x29fdc
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	jsr CView..IView(%pc)
	clr.w %d0
	movea.l %a2, %a0
	move.w %d0, 0x20(%a0)
	move.w %d0, 0x22(%a0)
	moveq #0,%d0
	move.l %d0, 0xc(%a0)
	clr.w %d0
	move.w %d0, 0x1e(%a0)
	move.w %d0, 0x1c(%a0)
	move.w %d0, 0x1a(%a0)
	move.w %d0, 0x18(%a0)
	move.l #0x10000000, %d3
	move.l %d3, 0x48(%a0)
	moveq #8,%d0
	move.l %d0, 0x4c(%a0)
	moveq #0,%d0
	move.l %d0, 0x3c(%a0)
	moveq #0,%d0
	move.l %d0, 0x40(%a0)
	moveq #0,%d0
	move.l %d0, 0x50(%a0)
	move.l %d3, 0x38(%a0)
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CViewport..Dispose:			| 0x2a052
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	tst.l 0xc(%a2)
	beq.s L2a06e
	move.l 0xc(%a2), -(%a7)
	jsr JT.__dl(%a5)
L2a06e:
	movea.l %a3, %a2
	tst.l 0x3c(%a2)
	beq.s L2a080
	move.l 0x3c(%a2), -(%a7)
	jsr JT.free(%a5)
	addq.w #0x4, %a7
L2a080:
	movea.l %a3, %a2
	tst.l 0x40(%a2)
	beq.s L2a092
	move.l 0x40(%a2), -(%a7)
	jsr JT.free(%a5)
	addq.w #0x4, %a7
L2a092:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CViewport..Create:			| 0x2a09e
	link.w %a6, #0xfff8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x12(%a6), %d3
	move.l 0x16(%a6), %d4
	move.l 0x1e(%a6), %d5
	move.l 0x22(%a6), %d6
	move.l 0x26(%a6), %d7
	movea.l %a2, %a0
	move.b 0x10(%a6), 0x54(%a0)
	moveq #30,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	beq.s L2a0e6
	move.l %d0, -0x4(%a6)
	lea.l G.2f3c(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
L2a0e6:
	move.l -0x8(%a6), %d0
	movea.l %d0, %a4
	tst.l %d0
	bne.s L2a0f4
	moveq #-1,%d0
	bra.s L2a126
L2a0f4:
	move.l 0x2e(%a6), -(%a7)
	move.l 0x2a(%a6), -(%a7)
	move.l %d7, -(%a7)
	move.l %d6, -(%a7)
	move.l %d5, -(%a7)
	move.l %a3, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CGrafport..Create(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L2a114
	moveq #-1,%d0
	bra.s L2a126
L2a114:
	move.l %a4, -(%a7)
	move.l 0x1a(%a6), -(%a7)
	move.l %d4, -(%a7)
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr CViewport..AddPort(%pc)
	moveq #0,%d0
L2a126:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x2a(%a7), %a7
	jmp (%a0)

CViewport..AddPort:			| 0x2a134
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	movea.l 0x18(%a6), %a4
	movea.l %a3, %a2
	move.l %a4, 0xc(%a2)
	clr.w %d0
	move.w %d0, 0x18(%a2)
	move.w %d0, 0x1a(%a2)
	movea.l 0xc(%a2), %a0
	move.w 0xc(%a0), %d0
	move.w %d0, 0x1c(%a2)
	movea.l 0xc(%a2), %a0
	move.w 0xe(%a0), %d0
	move.w %d0, 0x1e(%a2)
	movea.l 0xc(%a2), %a0
	move.b 0x1c(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, %d6
	move.l 0x14(%a6), 0x20(%a2)
	move.l %d4, 0x50(%a2)
	moveq #8,%d1
	cmp.l %d1, %d0
	bne.s L2a1ae
	movea.l 0xc(%a2), %a0
	tst.b 0x1b(%a0)
	beq.s L2a1a4
	move.l #0xcb808080, %d0
	bra.s L2a1aa
L2a1a4:
	move.l #0xca808080, %d0
L2a1aa:
	move.l %d0, 0x38(%a2)
L2a1ae:
	move.l %d6, %d3
	lea.l G.2e48(%a5), %a0
	move.b (%a0, %d3.w), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x8, %d0
	addi.l #0x78000400, %d0
	lea.l G.2e54(%a5), %a0
	move.b (%a0, %d3.w), %d1
	ext.w %d1
	ext.l %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	move.l %d0, 0x44(%a0)
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CViewport..SetDyuv:			| 0x2a1e6
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l 0x14(%a6), %d6
	move.l #0xff, %d3
	and.l %d3, %d6
	and.l %d3, %d5
	and.l %d3, %d4
	movea.l %a3, %a2
	movea.l 0xc(%a2), %a0
	tst.b 0x1b(%a0)
	beq.s L2a240
	move.l %d5, %d0
	andi.l #0xff, %d0
	asl.l #0x8, %d0
	move.l %d6, %d1
	andi.l #0xff, %d1
	moveq #16,%d2
	asl.l %d2, %d1
	addi.l #0xcb000000, %d1
	add.l %d1, %d0
	move.l %d4, %d1
	andi.l #0xff, %d1
	add.l %d1, %d0
	bra.s L2a268
L2a240:
	move.l %d5, %d0
	andi.l #0xff, %d0
	asl.l #0x8, %d0
	move.l %d6, %d1
	andi.l #0xff, %d1
	moveq #16,%d2
	asl.l %d2, %d1
	addi.l #0xca000000, %d1
	add.l %d1, %d0
	move.l %d4, %d1
	andi.l #0xff, %d1
	add.l %d1, %d0
L2a268:
	move.l %d0, 0x38(%a2)
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)
