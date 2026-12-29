CList..IList:			| 0x28740
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l %a2, -(%a7)
	jsr JT.CCluster..ICluster(%a5)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CList..Remove:			| 0x2875a
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CCluster..Offset(%a5)
	move.l %d0, %d4
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L2877e
	jmp L28800(%pc)
L2877e:
	movea.l %a3, %a2
	subq.l #0x1, 0x4(%a2)
	move.l 0x4(%a2), %d0
	move.l %d4, %d3
	cmp.l %d3, %d0
	ble.s L287b6
	move.l 0x4(%a2), %d0
	sub.l %d3, %d0
	asl.l #0x2, %d0
	move.l %d0, -(%a7)
	asl.l #0x2, %d3
	add.l 0xc(%a2), %d3
	move.l %d3, -(%a7)
	move.l %d4, %d0
	asl.l #0x2, %d0
	add.l 0xc(%a2), %d0
	movea.l %d0, %a0
	addq.w #0x4, %a0
	move.l %a0, -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
L287b6:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l 0x4(%a2), %d1
	asl.l #0x2, %d1
	add.l 0xc(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	move.l 0x4(%a2), %d0
	move.w 0x8(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.w 0xa(%a2), %d1
	ext.l %d1
	cmp.l %d1, %d0
	bge.s L28800
	movea.l %a3, %a2
	move.w 0x8(%a2), %d0
	sub.w %d0, 0xa(%a2)
	move.w 0xa(%a2), %d0
	ext.l %d0
	asl.l #0x2, %d0
	move.l %d0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	jsr JT.realloc(%a5)
	addq.w #0x8, %a7
	move.l %d0, 0xc(%a2)
L28800:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
