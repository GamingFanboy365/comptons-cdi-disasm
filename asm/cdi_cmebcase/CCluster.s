CCluster..ICluster:			| 0x249ac
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l %a2, -(%a7)
	jsr CCollection..ICollection(%pc)
	moveq #4,%d0
	movea.l %a2, %a0
	move.w %d0, 0x8(%a0)
	clr.w %d0
	move.w %d0, 0xa(%a0)
	moveq #0,%d0
	move.l %d0, 0xc(%a0)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CCluster..Dispose:			| 0x249da
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	tst.l 0xc(%a2)
	beq.s L249f8
	move.l 0xc(%a2), -(%a7)
	jsr JT.free(%a5)
	addq.w #0x4, %a7
L249f8:
	move.l %a3, -(%a7)
	jsr JT.CObject..Dispose(%a5)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CCluster..Add:			| 0x24a0a
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	movea.l %a3, %a2
	move.l 0x4(%a2), %d0
	move.w 0xa(%a2), %d1
	ext.l %d1
	cmp.l %d1, %d0
	blt.s L24a30
	move.l %a3, -(%a7)
	jsr CCluster..MoreSlots(%pc)
L24a30:
	movea.l %a3, %a2
	move.l 0x4(%a2), %d0
	asl.l #0x2, %d0
	add.l 0xc(%a2), %d0
	movea.l %d0, %a0
	move.l %a4, (%a0)
	addq.l #0x1, 0x4(%a2)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CCluster..Offset:			| 0x24a50
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	moveq #0,%d0
	move.l %d0, %d4
L24a64:
	movea.l %a3, %a2
	move.l 0x4(%a2), %d0
	move.l %d4, %d3
	cmp.l %d3, %d0
	ble.s L24a86
	asl.l #0x2, %d3
	add.l 0xc(%a2), %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	cmpa.l %a4, %a0
	bne.s L24a82
	move.l %d4, %d0
	bra.s L24a88
L24a82:
	addq.l #0x1, %d4
	bra.s L24a64
L24a86:
	moveq #-1,%d0
L24a88:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CCluster..MoreSlots:			| 0x24a94
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.w 0x8(%a2), %d0
	add.w %d0, 0xa(%a2)
	tst.l 0xc(%a2)
	bne.s L24ac6
	move.w 0xa(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	move.l %d0, -(%a7)
	jsr JT.malloc(%a5)
	addq.w #0x4, %a7
	move.l %d0, 0xc(%a2)
	bra.s L24ae0
L24ac6:
	movea.l %a3, %a2
	move.w 0xa(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	move.l %d0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	jsr JT.realloc(%a5)
	addq.w #0x8, %a7
	move.l %d0, 0xc(%a2)
L24ae0:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
