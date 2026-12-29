CApplication..IApplication:			| 0x24408
	link.w %a6, #0xffd0
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	movea.l 0x14(%a6), %a4
	move.l %a3, %d3
	move.l %d3, G.30b4(%a5)
	moveq #0,%d0
	movea.l %d3, %a0
	move.l %d0, 0x356(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	jsr JT.csd_devname(%a5)
	addq.w #0x8, %a7
	move.l %d0, -0x30(%a6)
	move.l %d0, -(%a7)
	movea.l %d3, %a2
	lea.l 0x36e(%a2), %a2
	move.l %a2, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	pea.l G.30f2(%a5)
	move.l %a2, -(%a7)
	jsr JT.strcat(%a5)
	addq.w #0x8, %a7
	move.l -0x30(%a6), -(%a7)
	jsr JT.free(%a5)
	addq.w #0x4, %a7
	moveq #44,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x20(%a6)
	tst.l %d0
	beq.s L2448c
	move.l %d0, -0x18(%a6)
	move.l %d0, -0x14(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x18(%a6), %a0
	move.l %a2, (%a0)
L2448c:
	move.l -0x20(%a6), %d0
	movea.l %d3, %a0
	move.l %d0, 0x35e(%a0)
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1c(%a6)
	tst.l %d0
	beq.s L244dc
	move.l %d0, -0x10(%a6)
	move.l %d0, -0xc(%a6)
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x8(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CView(%a5), %a0
	movea.l -0xc(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CView_(%a5), %a0
	movea.l -0x10(%a6), %a1
	move.l %a0, (%a1)
L244dc:
	move.l -0x1c(%a6), %d0
	movea.l %d3, %a0
	move.l %d0, 0x352(%a0)
	clr.l -(%a7)
	move.l %d3, -(%a7)
	moveq #1,%d1
	move.l %d1, -(%a7)
	clr.b -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CVideo..IVideo(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L24506
	moveq #5,%d0
	move.l %d0, -(%a7)
	jsr JT.exit(%a5)
	addq.w #0x4, %a7
L24506:
	movea.l %a3, %a2
	move.l 0x352(%a2), %d0
	move.l %d0, G.022a(%a5)
	move.l %d0, -(%a7)
	jsr JT.CVideo..ActiveVideo(%a5)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	move.l %d0, 0x362(%a2)
	move.l %d5, -0x2c(%a6)
	move.l %d4, -0x28(%a6)
	moveq #0,%d0
	move.l %d0, -0x24(%a6)
	pea.l -0x2c(%a6)
	move.l %a2, -(%a7)
	jsr CMemory..IMemory(%pc)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L2454c
	moveq #6,%d0
	move.l %d0, -(%a7)
	jsr JT.exit(%a5)
	addq.w #0x4, %a7
L2454c:
	pea.l JT.SignalHandler(%a5)
	jsr JT.intercept(%a5)
	addq.w #0x4, %a7
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x366(%a2)
	move.l %a4, -(%a7)
	lea.l 0x38e(%a2), %a2
	move.l %a2, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CApplication..Run:			| 0x2457a
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x20(%a0), %a0
	jsr (%a0)
L24592:
	movea.l %a3, %a2
	move.l 0x35e(%a2), -(%a7)
	jsr CDispatch..Dispatch(%pc)
	movea.l 0x356(%a2), %a2
	cmpa.w #0x0, %a2
	beq.s L245b0
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x20(%a0), %a0
	jsr (%a0)
L245b0:
	movea.l %a3, %a0
	tst.l 0x366(%a0)
	beq.s L245ba
	bra.s L24592
L245ba:
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x28(%a0), %a0
	jsr (%a0)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CApplication..Quit:			| 0x245d2
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CApplication..Exit:			| 0x245e6
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l #0xff, -(%a7)
	jsr JT.exit(%a5)
	addq.w #0x4, %a7
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CApplication..DiscError:			| 0x24606
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CApplication..DoKeyDown:			| 0x2461a
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.b 0x10(%a6), %d3
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xa(%a7), %a7
	jmp (%a0)

CApplication..DoKeyUp:			| 0x2463c
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.b 0x10(%a6), %d3
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xa(%a7), %a7
	jmp (%a0)

CApplication..DoCommand:			| 0x2465e
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CApplication..StartUpAction:			| 0x2467a
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CApplication..Idle:			| 0x2468e
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CApplication..SetGopher:			| 0x246a2
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l %a2, %a0
	move.l %a3, 0x356(%a0)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CApplication..GetGopher:			| 0x246c4
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	move.l 0x356(%a0), %d0
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CApplication..PreStartUpAction:			| 0x246de
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	moveq #0,%d0
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CApplication..PlayHelp:			| 0x246f4
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	movea.l 0x10(%a6), %a3
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)
