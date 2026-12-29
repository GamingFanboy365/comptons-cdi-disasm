SignalHandler:			| 0x243da
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	move.l 0x8(%a6), %d3
	movea.l G.30b4(%a5), %a0
	movea.l 0x356(%a0), %a2
	cmpa.w #0x0, %a2
	beq.s L24400
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	jsr (%a0)
L24400:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	rts
