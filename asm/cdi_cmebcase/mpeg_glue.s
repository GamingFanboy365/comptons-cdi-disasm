mv_abort:			| 0x00b28
	move.l %d1, -(%a7)
	move.l 0x8(%a7), %d0
	move.l #0x100, %d1
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00b40
	moveq #0,%d0
L00b3c:
	move.l (%a7)+, %d1
	rts
L00b40:
	moveq #-1,%d0
	andi.l #0xffff, %d1
	move.l %d1, G.49c8(%a5)
	bra.s L00b3c

mv_continue:			| 0x00b4e
	movem.l %d1-%d4/%a1, -(%a7)
	move.l 0x18(%a7), %d0
	move.l #0x105, %d1
	move.l 0x1c(%a7), %d2
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00b6e
	moveq #0,%d0
L00b68:
	movem.l (%a7)+, %d1-%d4/%a1
	rts
L00b6e:
	moveq #-1,%d0
	andi.l #0xffff, %d1
	move.l %d1, G.49c8(%a5)
	bra.s L00b68

mv_release:			| 0x00b7c
	movem.l %d1-%d4/%a0, -(%a7)
	move.l 0x18(%a7), %d0
	move.l #0x110, %d1
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00b98
	moveq #0,%d0
L00b92:
	movem.l (%a7)+, %d1-%d4/%a0
	rts
L00b98:
	moveq #-1,%d0
	andi.l #0xffff, %d1
	move.l %d1, G.49c8(%a5)
	bra.s L00b92

ma_release:			| 0x00ba6
	movem.l %d1-%d4/%a0, -(%a7)
	move.l 0x18(%a7), %d0
	move.l #0x125, %d1
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00bc2
	moveq #0,%d0
L00bbc:
	movem.l (%a7)+, %d1-%d4/%a0
	rts
L00bc2:
	moveq #-1,%d0
	andi.l #0xffff, %d1
	move.l %d1, G.49c8(%a5)
	bra.s L00bbc

ma_abort:			| 0x00bd0
	movem.l %d1-%d4/%a1, -(%a7)
	move.l 0x18(%a7), %d0
	move.l #0x11e, %d1
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00bec
	moveq #0,%d0
L00be6:
	movem.l (%a7)+, %d1-%d4/%a1
	rts
L00bec:
	moveq #-1,%d0
	andi.l #0xffff, %d1
	move.l %d1, G.49c8(%a5)
	bra.s L00be6
