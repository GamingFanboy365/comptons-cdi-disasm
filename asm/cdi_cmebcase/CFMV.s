CFMV..Stop:			| 0x27f26
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	move.l 0x166(%a0), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L27f3e
	bra.s L27f70
L27f3e:
	move.l %a2, -(%a7)
	jsr CFMV..Continue(%pc)
	movea.l %a2, %a0
	move.l 0x1c(%a0), -(%a7)
	jsr JT.ss_abort(%a5)
	addq.w #0x4, %a7
	movea.l %a2, %a0
	move.l 0x10(%a0), -(%a7)
	jsr JT.ma_abort(%a5)
	addq.w #0x4, %a7
	movea.l %a2, %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.mv_abort(%a5)
	addq.w #0x4, %a7
	moveq #-1,%d0
	movea.l %a2, %a0
	move.l %d0, 0x166(%a0)
L27f70:
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CFMV..IsPlayFinished:			| 0x27f7a
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	move.l 0x166(%a0), %d0
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CFMV..Continue:			| 0x27f94
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	tst.l 0x16a(%a0)
	bne.s L27faa
	bra.s L27fc6
L27faa:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x16a(%a2)
	move.l 0x1c(%a2), -(%a7)
	jsr JT.ss_cont(%a5)
	addq.w #0x4, %a7
	move.l 0xc(%a2), -(%a7)
	jsr JT.mv_continue(%a5)
	addq.w #0x4, %a7
L27fc6:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
