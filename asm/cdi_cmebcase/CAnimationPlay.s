CAnimationPlay..Initialize:			| 0x050bc
	link.w %a6, #0xfff4
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	pea.l G.4068(%a5)	| "ANIMATIONS"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %a3, %a0
	move.l %d0, 0xc(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.s L05108
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a2, (%a0)
L05108:
	move.l -0xc(%a6), %d0
	movea.l %a3, %a2
	move.l %d0, 0x14(%a2)
	clr.l -(%a7)
	move.l 0xc(%a2), -(%a7)
	move.l 0x14(%a2), -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	moveq #16,%d0
	move.l %d0, 0xa2(%a2)
	move.b #0x1, 0xa0(%a2)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)
