CMemory..IMemory:			| 0x281e4
	link.w %a6, #0xfffc
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	moveq #0,%d0
	move.l %d0, %d5
L281f8:
	cmpi.l #0x3, %d5
	bge.w L28310
	moveq #0,%d0
	move.l %d5, %d3
	move.l %d3, %d1
	mulu.w #0x112, %d3
	swap %d1
	mulu.w #0x112, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d3
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	move.l %d0, 0x10c(%a0)
	move.l %d5, %d0
	asl.l #0x2, %d0
	add.l %a4, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	bgt.s L28234
	bra.w L2830a
L28234:
	move.l %d5, %d3
	addi.l #0x80, %d3
	move.l %d3, -(%a7)
	move.l %d5, %d0
	asl.l #0x2, %d0
	add.l %a4, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.srqcmem(%a5)
	addq.w #0x8, %a7
	movea.l %d0, %a0
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x112, %d0
	swap %d1
	mulu.w #0x112, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a1
	addq.w #0x4, %a1
	add.l %a1, %d0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	moveq #-1,%d0
	cmpa.l %d0, %a0
	bne.s L2827a
	moveq #-1,%d0
	jmp L28312(%pc)
L2827a:
	move.l %d5, %d3
	asl.l #0x2, %d3
	add.l %a4, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	move.l %d5, %d3
	move.l %d3, %d4
	mulu.w #0x112, %d3
	swap %d4
	mulu.w #0x112, %d4
	swap %d4
	clr.w %d4
	add.l %d4, %d3
	movea.l %a3, %a2
	addq.w #0x4, %a2
	move.l %d3, -0x4(%a6)
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l %d0, 0x108(%a0)
	move.l -0x4(%a6), %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	move.l -0x4(%a6), %d1
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, 0x4(%a0)
	move.l -0x4(%a6), %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x108(%a0), %d0
	move.l -0x4(%a6), %d1
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, 0x10c(%a0)
	clr.w %d0
	move.l -0x4(%a6), %d1
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.w %d0, 0x110(%a0)
	moveq #0,%d0
	move.l %d5, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	lea.l 0x33a(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
L2830a:
	addq.l #0x1, %d5
	bra.w L281f8
L28310:
	moveq #0,%d0
L28312:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMemory..BankMalloc:			| 0x2831e
	link.w %a6, #0xfffc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d5
	move.l 0x10(%a6), %d6
	move.l %d6, %d0
	moveq #1,%d1
	and.l %d1, %d0
	beq.s L2833c
	addq.l #0x1, %d6
L2833c:
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x112, %d0
	swap %d1
	mulu.w #0x112, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x10c(%a0), %d0
	cmp.l %d6, %d0
	bge.s L28366
	moveq #0,%d0
	jmp L283f2(%pc)
L28366:
	move.l %d5, %d3
	move.l %d3, %d4
	mulu.w #0x112, %d3
	swap %d4
	mulu.w #0x112, %d4
	swap %d4
	clr.w %d4
	add.l %d4, %d3
	movea.l %a3, %a2
	addq.w #0x4, %a2
	move.l %d3, -0x4(%a6)
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l %d6, %d0
	sub.l %d0, 0x10c(%a0)
	move.l -0x4(%a6), %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x4(%a0), %d0
	movea.l %d0, %a4
	move.l -0x4(%a6), %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l %d6, %d0
	add.l %d0, 0x4(%a0)
	move.l -0x4(%a6), %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	movea.l 0x4(%a0), %a0
	move.l -0x4(%a6), %d0
	movea.l %a3, %a1
	addq.w #0x4, %a1
	add.l %a1, %d0
	movea.l %d0, %a1
	suba.l (%a1), %a0
	move.l %a0, %d0
	move.l %d0, %d7
	move.l %d5, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a2
	lea.l 0x33a(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	move.l (%a0), %d1
	cmp.l %d1, %d0
	ble.s L283f0
	move.l %d5, %d1
	asl.l #0x2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
L283f0:
	move.l %a4, %d0
L283f2:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CMemory..MarkMem:			| 0x28400
	link.w %a6, #0xfffc
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d5
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x112, %d0
	swap %d1
	mulu.w #0x112, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w 0x110(%a0), %d0
	moveq #64,%d1
	cmp.w %d1, %d0
	blt.s L2843a
	moveq #-1,%d0
	bra.s L2849a
L2843a:
	move.l %d5, %d3
	move.l %d3, %d4
	mulu.w #0x112, %d3
	swap %d4
	mulu.w #0x112, %d4
	swap %d4
	clr.w %d4
	add.l %d4, %d3
	movea.l %a3, %a2
	addq.w #0x4, %a2
	move.l %d3, -0x4(%a6)
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l 0x4(%a0), %d0
	move.l -0x4(%a6), %d1
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.w 0x110(%a0), %d1
	addq.w #0x1, 0x110(%a0)
	ext.l %d1
	asl.l #0x2, %d1
	move.l -0x4(%a6), %d2
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d2
	movea.l %d2, %a0
	addq.w #0x8, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	move.l -0x4(%a6), %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x4(%a0), %d0
L2849a:
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMemory..ReleaseMarkedMem:			| 0x284a6
	link.w %a6, #0xfffc
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d5
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x112, %d0
	swap %d1
	mulu.w #0x112, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w 0x110(%a0), %d0
	bgt.s L284de
	moveq #-1,%d0
	jmp L285a2(%pc)
L284de:
	move.l %d5, %d3
	move.l %d3, %d4
	mulu.w #0x112, %d3
	swap %d4
	mulu.w #0x112, %d4
	swap %d4
	clr.w %d4
	add.l %d4, %d3
	movea.l %a3, %a2
	addq.w #0x4, %a2
	move.l %d3, -0x4(%a6)
	add.l %a2, %d3
	movea.l %d3, %a0
	subq.w #0x1, 0x110(%a0)
	move.l -0x4(%a6), %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x108(%a0), %d0
	move.l -0x4(%a6), %d1
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.w 0x110(%a0), %d1
	ext.l %d1
	asl.l #0x2, %d1
	move.l -0x4(%a6), %d2
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d2
	movea.l %d2, %a0
	addq.w #0x8, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	move.l -0x4(%a6), %d1
	movea.l %a3, %a1
	addq.w #0x4, %a1
	add.l %a1, %d1
	movea.l %d1, %a1
	suba.l (%a1), %a0
	sub.l %a0, %d0
	move.l -0x4(%a6), %d1
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, 0x10c(%a0)
	move.l -0x4(%a6), %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w 0x110(%a0), %d0
	ext.l %d0
	asl.l #0x2, %d0
	move.l -0x4(%a6), %d1
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	addq.w #0x8, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	move.l -0x4(%a6), %d1
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, 0x4(%a0)
	move.l -0x4(%a6), %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x4(%a0), %d0
L285a2:
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
