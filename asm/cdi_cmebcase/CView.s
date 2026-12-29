CView..IView:			| 0x29cc4
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CBureaucrat..IBureaucrat(%a5)
	move.l %a4, %d0
	beq.s L29cec
	movea.l %a4, %a0
	move.l 0xc(%a0), %d0
	bra.s L29cee
L29cec:
	moveq #0,%d0
L29cee:
	movea.l %a2, %a0
	move.l %d0, 0xc(%a0)
	move.l %a4, 0x10(%a0)
	moveq #0,%d0
	move.l %d0, 0x14(%a0)
	moveq #0,%d0
	move.l %d0, 0x28(%a0)
	moveq #0,%d0
	move.l %d0, 0x24(%a0)
	moveq #0,%d0
	move.l %d0, 0x2c(%a0)
	moveq #0,%d0
	move.l %d0, 0x34(%a0)
	clr.w %d0
	move.w %d0, 0x22(%a0)
	clr.w %d0
	move.w %d0, 0x20(%a0)
	clr.w %d0
	move.w %d0, 0x18(%a0)
	move.w %d0, 0x1e(%a0)
	move.w %d0, 0x1c(%a0)
	move.w %d0, 0x1a(%a0)
	tst.l 0x10(%a0)
	beq.s L29d4c
	move.l %a0, -(%a7)
	move.l 0x10(%a0), -(%a7)
	movea.l 0x10(%a0), %a0
	movea.l (%a0), %a0
	movea.l 0x54(%a0), %a0
	jsr (%a0)
L29d4c:
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CView..Dispose:			| 0x29d5a
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	tst.l 0x14(%a2)
	beq.s L29d76
	move.l 0x14(%a2), -(%a7)
	jsr JT.__dl(%a5)
L29d76:
	movea.l %a3, %a2
	tst.l 0x10(%a2)
	beq.s L29d90
	move.l %a2, -(%a7)
	move.l 0x10(%a2), -(%a7)
	movea.l 0x10(%a2), %a0
	movea.l (%a0), %a0
	movea.l 0x58(%a0), %a0
	jsr (%a0)
L29d90:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CView..GlobalToLocal:			| 0x29d9c
	link.w %a6, #0xfffc
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l %a4, -0x4(%a6)
L29dac:
	movea.l -0x4(%a6), %a0
	move.l 0x10(%a0), %d0
	move.l %d0, -0x4(%a6)
	tst.l %d0
	bne.s L29dbe
	bra.s L29dd6
L29dbe:
	movea.l 0xc(%a6), %a2
	movea.l -0x4(%a6), %a3
	move.w 0x20(%a3), %d0
	sub.w %d0, (%a2)
	move.w 0x22(%a3), %d0
	sub.w %d0, 0x2(%a2)
	bra.s L29dac
L29dd6:
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CView..LocalToGlobal:			| 0x29de2
	link.w %a6, #0xfffc
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l %a4, -0x4(%a6)
L29df2:
	movea.l -0x4(%a6), %a0
	move.l 0x10(%a0), %d0
	move.l %d0, -0x4(%a6)
	tst.l %d0
	bne.s L29e04
	bra.s L29e1c
L29e04:
	movea.l 0xc(%a6), %a2
	movea.l -0x4(%a6), %a3
	move.w 0x20(%a3), %d0
	add.w %d0, (%a2)
	move.w 0x22(%a3), %d0
	add.w %d0, 0x2(%a2)
	bra.s L29df2
L29e1c:
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CView..AddSubview:			| 0x29e28
	link.w %a6, #0xffec
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	movea.l %a3, %a0
	tst.l 0x14(%a0)
	bne.s L29e90
	moveq #16,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x14(%a6)
	tst.l %d0
	beq.s L29e7e
	move.l %d0, -0x10(%a6)
	move.l %d0, -0xc(%a6)
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a2, (%a0)
	lea.l G.3024(%a5), %a2
	movea.l -0xc(%a6), %a0
	move.l %a2, (%a0)
	movea.l -0x10(%a6), %a0
	move.l %a2, (%a0)
L29e7e:
	move.l -0x14(%a6), %d0
	movea.l %a3, %a2
	move.l %d0, 0x14(%a2)
	move.l 0x14(%a2), -(%a7)
	jsr CList..IList(%pc)
L29e90:
	move.l %a4, -(%a7)
	movea.l %a3, %a0
	move.l 0x14(%a0), -(%a7)
	jsr JT.CCluster..Add(%a5)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CView..RemoveSubview:			| 0x29ea8
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l %a3, -(%a7)
	movea.l %a2, %a0
	move.l 0x14(%a0), -(%a7)
	jsr CList..Remove(%pc)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CView..GetOrigin:			| 0x29ed0
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	movea.l %a3, %a2
	move.w 0x20(%a2), %d0
	ext.l %d0
	movea.l 0x10(%a6), %a0
	move.l %d0, (%a0)
	move.w 0x22(%a2), %d0
	ext.l %d0
	movea.l %a4, %a0
	move.l %d0, (%a0)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CView..GetPort:			| 0x29f06
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	move.l 0xc(%a0), %d0
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CView..GetMask:			| 0x29f20
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	move.l 0x34(%a0), %d0
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CView..GetFrame:			| 0x29f3a
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CView..SetFrame:			| 0x29f56
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l 0xc(%a6), %a2
	move.w (%a2), %d0
	movea.l %a4, %a3
	move.w %d0, 0x20(%a3)
	move.w 0x2(%a2), %d0
	move.w %d0, 0x22(%a3)
	clr.w %d0
	move.w %d0, 0x18(%a3)
	clr.w %d0
	move.w %d0, 0x1a(%a3)
	move.w 0x4(%a2), %d0
	sub.w (%a2), %d0
	move.w %d0, 0x1c(%a3)
	move.w 0x6(%a2), %d0
	sub.w 0x2(%a2), %d0
	move.w %d0, 0x1e(%a3)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CView..DoMouseUp:			| 0x29fa4
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CView..Quit:			| 0x29fc6
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	moveq #1,%d0
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
