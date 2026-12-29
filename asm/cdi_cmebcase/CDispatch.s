CDispatch..IDispatch:			| 0x26dbc
	link.w %a6, #0xfff8
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	moveq #22,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	movea.l %d0, %a4
	tst.l %d0
	beq.s L26df4
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a2, (%a0)
L26df4:
	move.l %a4, %d0
	movea.l %a3, %a2
	move.l %d0, 0x4(%a2)
	move.l %d4, -(%a7)
	move.l %d3, -(%a7)
	move.l 0x4(%a2), -(%a7)
	jsr JT.CStack..Initialize(%a5)
	jsr JT.GetTicks(%a5)
	move.l %d0, 0x8(%a2)
	move.l 0x8(%a2), %d0
	move.l %d0, 0xc(%a2)
	move.l #0xea60, 0x10(%a2)
	clr.w %d0
	move.w %d0, 0x14(%a2)
	move.w %d0, 0x16(%a2)
	move.l %a2, G.3018(%a5)
	moveq #0,%d0
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CDispatch..Dispatch:			| 0x26e3e
	link.w %a6, #0xfffc
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a0
	moveq #24,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	jsr JT.GetEvent(%a5)
	addq.w #0x8, %a7
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L26e6a
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L26ebe
	bra.s L26ee0
L26e6a:
	jsr JT.GetTicks(%a5)
	movea.l %a4, %a2
	move.l %d0, 0xc(%a2)
	move.l 0x1c(%a2), %d0
	move.l %d0, 0x14(%a2)
	moveq #24,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr CControl..DoPtrDown(%pc)
	tst.l %d0
	bne.w L26f42
	movea.l G.30b4(%a5), %a0
	movea.l 0x356(%a0), %a2
	cmpa.w #0x0, %a2
	beq.w L26f42
	movea.l %a4, %a3
	move.l 0x1c(%a3), -(%a7)
	move.l 0x22(%a3), -(%a7)
	moveq #24,%d0
	adda.l %d0, %a3
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x28(%a0), %a0
	jsr (%a0)
	bra.w L26f42
L26ebe:
	jsr JT.GetTicks(%a5)
	movea.l %a4, %a2
	move.l %d0, 0xc(%a2)
	move.l 0x1c(%a2), %d0
	move.l %d0, 0x14(%a2)
	moveq #24,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr CControl..DoPtrUp(%pc)
	bra.s L26f42
L26ee0:
	pea.l -0x4(%a6)
	jsr JT.GetPtr(%a5)
	addq.w #0x4, %a7
	movea.l %a4, %a2
	move.w 0x16(%a2), %d0
	cmp.w -0x2(%a6), %d0
	bne.s L26f26
	move.w 0x14(%a2), %d0
	cmp.w -0x4(%a6), %d0
	bne.s L26f26
	movea.l %a4, %a2
	move.l 0xc(%a2), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L26f36
	jsr JT.GetTicks(%a5)
	sub.l 0xc(%a2), %d0
	move.l 0x10(%a2), %d1
	cmp.l %d1, %d0
	ble.s L26f36
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DimScreen(%a5)
	bra.s L26f42
L26f26:
	jsr JT.GetTicks(%a5)
	movea.l %a4, %a2
	move.l %d0, 0xc(%a2)
	move.l -0x4(%a6), 0x14(%a2)
L26f36:
	move.l -0x4(%a6), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr CControl..DoIdle(%pc)
L26f42:
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CDispatch..DispatchCmd:			| 0x26f4e
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d3
	movea.l G.30b4(%a5), %a2
	movea.l 0x356(%a2), %a3
	cmpa.w #0x0, %a3
	beq.s L26f84
	move.l %d3, %d0
	beq.s L26f84
	tst.l 0x36a(%a2)
	bne.s L26f84
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	movea.l (%a3), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	bra.s L26f98
L26f84:
	movea.l G.30b4(%a5), %a2
	move.l 0x356(%a2), -(%a7)
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x38(%a0), %a0
	jsr (%a0)
L26f98:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CDispatch..GoBack:			| 0x26fa4
	link.w %a6, #0xfff4
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	pea.l -0xc(%a6)
	pea.l -0x8(%a6)
	pea.l -0x4(%a6)
	movea.l %a2, %a0
	move.l 0x4(%a0), -(%a7)
	jsr JT.CStack..Pop(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L26fd0
	moveq #0,%d0
	bra.s L27010
L26fd0:
	pea.l -0xc(%a6)
	pea.l -0x8(%a6)
	pea.l -0x4(%a6)
	movea.l %a2, %a0
	move.l 0x4(%a0), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L26ff0
	moveq #0,%d0
	bra.s L27010
L26ff0:
	move.l -0xc(%a6), %d0
	beq.s L2700e
	move.l -0x8(%a6), -(%a7)
	move.l -0xc(%a6), -(%a7)
	movea.l -0xc(%a6), %a0
	movea.l (%a0), %a0
	movea.l 0x8(%a0), %a0
	jsr (%a0)
	moveq #1,%d0
	bra.s L27010
L2700e:
	moveq #0,%d0
L27010:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
