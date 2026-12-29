CCollection..ICollection:			| 0x24aec
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	moveq #0,%d0
	movea.l %a2, %a0
	move.l %d0, 0x4(%a0)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
