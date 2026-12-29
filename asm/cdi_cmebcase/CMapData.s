CMapData..IData:			| 0x1cdee
	link.w %a6, #0xfff8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.w 0xc(%a6), %d6
	move.w 0xe(%a6), %d7
	move.w %d7, %d3
	movea.l %a4, %a2
	move.w %d3, 0x18(%a2)
	move.w %d6, %d4
	move.w %d4, %d5
	ext.l %d5
	move.l %d5, -0x8(%a6)
	move.l %d5, %d0
	mulu.w #0x1c, %d5
	swap %d0
	mulu.w #0x1c, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d5
	movea.l 0x10(%a6), %a3
	addq.w #0x8, %a3
	add.l %a3, %d5
	movea.l %d5, %a0
	move.l 0x4(%a0), %d0
	move.l %d0, 0x14(%a2)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0x10(%a6), %a0
	addq.w #0x8, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0xc(%a0), %d0
	move.l %d0, 0xc(%a2)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0x10(%a6), %a0
	addq.w #0x8, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x14(%a0), %d0
	move.l %d0, 0x10(%a2)
	moveq #2,%d0
	cmp.w %d0, %d4
	ble.s L1cec0
	movea.l 0x10(%a6), %a0
	movea.l 0xd0(%a0), %a1
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	addq.w #0x8, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	adda.l 0x4(%a0), %a1
	movea.l 0x10(%a6), %a0
	suba.l 0xd8(%a0), %a1
	bra.s L1cef0
L1cec0:
	movea.l 0x10(%a6), %a0
	movea.l 0xd4(%a0), %a1
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	addq.w #0x8, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	adda.l 0x4(%a0), %a1
	movea.l 0x10(%a6), %a0
	suba.l 0xdc(%a0), %a1
L1cef0:
	move.l %a1, 0x8(%a2)
	move.l 0x10(%a6), (%a2)
	tst.w %d3
	bne.s L1cf66
	movea.l 0x10(%a6), %a2
	movea.l 0xd0(%a2), %a0
	move.w %d6, %d3
	ext.l %d3
	move.l %d3, -0x4(%a6)
	move.l %d3, %d0
	mulu.w #0x1c, %d3
	swap %d0
	mulu.w #0x1c, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	addq.w #0x8, %a2
	add.l %a2, %d3
	movea.l %d3, %a1
	adda.l 0x14(%a1), %a0
	movea.l 0x10(%a6), %a1
	suba.l 0xd8(%a1), %a0
	movea.l %a4, %a2
	move.l %a0, 0x4(%a2)
	move.l -0x4(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	addq.w #0x8, %a1
	add.l %a1, %d0
	movea.l %d0, %a0
	move.l 0x8(%a0), %d0
	bpl.s L1cf5e
	addi.l #0xf, %d0
L1cf5e:
	asr.l #0x4, %d0
	move.w %d0, 0x1a(%a2)
	bra.s L1cf9c
L1cf66:
	moveq #0,%d0
	movea.l %a4, %a2
	move.l %d0, 0x4(%a2)
	move.w %d6, %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0x10(%a6), %a0
	addq.w #0x8, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x8(%a0), %d0
	moveq #14,%d1
	jsr JT.LDIVT(%a5)
	move.w %d0, 0x1a(%a2)
L1cf9c:
	moveq #1,%d0
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CMapData..Overlap:			| 0x1cfac
	link.w %a6, #0xfffc
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a0
	move.w 0x18(%a0), %d0
	ext.l %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L1cfca
	tst.l %d0
	beq.s L1cff8
	bra.s L1d014
L1cfca:
	movea.l 0x8(%a6), %a0
	move.l 0x8(%a0), %d0
	movea.l %d0, %a3
	move.w 0x14(%a6), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0xe, %d0
	swap %d1
	mulu.w #0xe, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	adda.l %d0, %a3
	movea.l %a3, %a0
	addq.w #0x6, %a0
	move.l %a0, -0x4(%a6)
	bra.s L1d014
L1cff8:
	movea.l 0x8(%a6), %a0
	move.l 0x8(%a0), %d0
	movea.l %d0, %a4
	move.w 0x14(%a6), %d0
	ext.l %d0
	asl.l #0x4, %d0
	adda.l %d0, %a4
	movea.l %a4, %a0
	addq.w #0x8, %a0
	move.l %a0, -0x4(%a6)
L1d014:
	movea.l -0x4(%a6), %a2
	move.w 0x2(%a2), %d0
	move.w 0x12(%a6), %d3
	cmp.w %d3, %d0
	bge.s L1d02c
	move.w 0x6(%a2), %d0
	cmp.w %d3, %d0
	blt.s L1d040
L1d02c:
	move.w 0x6(%a2), %d0
	move.w 0xe(%a6), %d3
	cmp.w %d3, %d0
	ble.s L1d048
	move.w 0x2(%a2), %d0
	cmp.w %d3, %d0
	ble.s L1d048
L1d040:
	moveq #0,%d0
	move.l %d0, %d6
	bra.w L1d0fa
L1d048:
	movea.l -0x4(%a6), %a2
	move.w (%a2), %d3
	move.w 0x4(%a2), %d0
	cmp.w %d0, %d3
	bgt.s L1d06a
	move.w 0xc(%a6), %d4
	cmp.w %d4, %d3
	bgt.s L1d068
	move.w 0x4(%a2), %d0
	cmp.w %d4, %d0
	bge.w L1d0f6
L1d068:
	bra.s L1d07c
L1d06a:
	move.w 0xc(%a6), %d4
	cmp.w %d4, %d3
	ble.w L1d0f6
	move.w 0x4(%a2), %d0
	cmp.w %d4, %d0
	bge.s L1d0f6
L1d07c:
	move.w 0x4(%a2), %d0
	cmp.w %d0, %d3
	bgt.s L1d096
	move.w 0x10(%a6), %d4
	cmp.w %d4, %d3
	bgt.s L1d094
	move.w 0x4(%a2), %d0
	cmp.w %d4, %d0
	bge.s L1d0f6
L1d094:
	bra.s L1d0a6
L1d096:
	move.w 0x10(%a6), %d4
	cmp.w %d4, %d3
	ble.s L1d0f6
	move.w 0x4(%a2), %d0
	cmp.w %d4, %d0
	bge.s L1d0f6
L1d0a6:
	move.w 0xc(%a6), %d4
	move.w 0x10(%a6), %d5
	cmp.w %d5, %d4
	bgt.s L1d0bc
	cmp.w %d4, %d3
	blt.s L1d0ba
	cmp.w %d5, %d3
	ble.s L1d0f6
L1d0ba:
	bra.s L1d0c4
L1d0bc:
	cmp.w %d4, %d3
	bge.s L1d0f6
	cmp.w %d5, %d3
	ble.s L1d0f6
L1d0c4:
	move.w 0xc(%a6), %d3
	move.w 0x10(%a6), %d4
	cmp.w %d4, %d3
	bgt.s L1d0e2
	move.w 0x4(%a2), %d0
	cmp.w %d3, %d0
	blt.s L1d0e0
	move.w 0x4(%a2), %d0
	cmp.w %d4, %d0
	ble.s L1d0f6
L1d0e0:
	bra.s L1d0f2
L1d0e2:
	move.w 0x4(%a2), %d0
	cmp.w %d3, %d0
	bge.s L1d0f6
	move.w 0x4(%a2), %d0
	cmp.w %d4, %d0
	ble.s L1d0f6
L1d0f2:
	moveq #0,%d0
	bra.s L1d0f8
L1d0f6:
	moveq #1,%d0
L1d0f8:
	move.l %d0, %d6
L1d0fa:
	move.l %d6, %d0
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xe(%a7), %a7
	jmp (%a0)
