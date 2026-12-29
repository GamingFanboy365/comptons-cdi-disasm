CCache..ICache:			| 0x285ae
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	movea.l 0x10(%a6), %a4
	move.l %d4, %d0
	move.l #0x800, %d1
	jsr JT.LDIVT(%a5)
	movea.l %a3, %a2
	lea.l 0x184(%a2), %a2
	move.w %d0, (%a2)
	moveq #48,%d1
	cmp.w %d1, %d0
	ble.s L285e0
	move.w %d1, %d0
	move.w %d0, (%a2)
L285e0:
	moveq #0,%d0
	move.l %d0, %d5
L285e4:
	cmpi.l #0x30, %d5
	bge.s L28612
	moveq #-1,%d0
	move.l %d5, %d3
	asl.l #0x2, %d3
	movea.l %a3, %a2
	addq.w #0x4, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l %d0, (%a0)
	moveq #-1,%d0
	move.l %d5, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	lea.l 0xc4(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d5
	bra.s L285e4
L28612:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x18a(%a2)
	move.l %a2, G.3028(%a5)
	move.l %a4, 0x186(%a2)
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CCache..ReadSector:			| 0x28630
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	moveq #0,%d0
	move.l %d0, %d6
L28648:
	movea.l %a3, %a2
	move.w 0x184(%a2), %d0
	ext.l %d0
	move.l %d6, %d3
	cmp.l %d3, %d0
	ble.s L2868c
	asl.l #0x2, %d3
	addq.w #0x4, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	cmp.l %d4, %d0
	bne.s L28688
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	lea.l 0xc4(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	cmp.l %d5, %d0
	bne.s L28688
	move.l %d6, %d0
	moveq #11,%d1
	asl.l %d1, %d0
	movea.l %a3, %a0
	add.l 0x186(%a0), %d0
	jmp L28732(%pc)
L28688:
	addq.l #0x1, %d6
	bra.s L28648
L2868c:
	moveq #0,%d0
	move.l %d0, %d6
L28690:
	movea.l %a3, %a2
	move.w 0x184(%a2), %d0
	ext.l %d0
	move.l %d6, %d3
	cmp.l %d3, %d0
	ble.s L286b4
	asl.l #0x2, %d3
	addq.w #0x4, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L286b0
	bra.s L286b4
L286b0:
	addq.l #0x1, %d6
	bra.s L28690
L286b4:
	movea.l %a3, %a0
	move.w 0x184(%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	bne.s L286de
	movea.l %a3, %a2
	lea.l 0x18a(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, %d6
	addq.w #0x1, (%a2)
	move.w (%a2), %d0
	movea.l %a3, %a0
	move.w 0x184(%a0), %d1
	cmp.w %d1, %d0
	bne.s L286de
	clr.w %d0
	move.w %d0, (%a2)
L286de:
	move.l %d6, %d3
	asl.l #0x2, %d3
	movea.l %a3, %a2
	addq.w #0x4, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l %d4, (%a0)
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	lea.l 0xc4(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l %d5, (%a0)
	move.l %d6, %d0
	moveq #11,%d1
	asl.l %d1, %d0
	movea.l %a3, %a0
	add.l 0x186(%a0), %d0
	movea.l %d0, %a4
	move.l %d5, -(%a7)
	move.l %d4, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l %d5, -(%a7)
	move.l %a4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l #0x800, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	move.l %a4, %d0
L28732:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)
