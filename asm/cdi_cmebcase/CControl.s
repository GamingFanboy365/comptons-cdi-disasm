CControl..IControls:			| 0x24b08
	link.w %a6, #0xfffc
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l %a3, %d3
	move.l %d3, G.301c(%a5)
	movea.l %d3, %a0
	move.w %d5, 0xc(%a0)
	moveq #30,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	movea.l %d0, %a4
	tst.l %d0
	beq.s L24b42
	move.l %d0, -0x4(%a6)
	lea.l G.2f3c(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
L24b42:
	move.l %a4, %d0
	movea.l %d3, %a0
	move.l %d0, 0x10(%a0)
	move.w 0xc(%a0), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %d4, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr CMemory..BankMalloc(%pc)
	movea.l %d3, %a0
	move.l %d0, 0x4(%a0)
	tst.l %d0
	bne.s L24b7c
	moveq #-1,%d0
	bra.s L24bbe
L24b7c:
	moveq #0,%d0
	move.l %d0, %d6
L24b80:
	movea.l %a3, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d6, %d3
	cmp.l %d3, %d0
	ble.s L24bae
	moveq #-1,%d0
	move.l %d3, %d1
	mulu.w #0x42, %d3
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d3
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.w %d0, (%a0)
	addq.l #0x1, %d6
	bra.s L24b80
L24bae:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x8(%a2)
	moveq #0,%d0
	move.l %d0, 0x14(%a2)
	moveq #0,%d0
L24bbe:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CControl..DisposeControls:			| 0x24bcc
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	move.l %d0, %d4
L24bdc:
	movea.l %a3, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d4, %d3
	cmp.l %d3, %d0
	ble.s L24c0a
	moveq #-1,%d0
	move.l %d3, %d1
	mulu.w #0x42, %d3
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d3
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.w %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L24bdc
L24c0a:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x26(%a2)
	moveq #0,%d0
	move.l %d0, 0x8(%a2)
	moveq #0,%d0
	move.l %d0, 0x14(%a2)
	moveq #0,%d0
	move.l %d0, G.3020(%a5)
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CControl..CreateButton:			| 0x24c30
	link.w %a6, #0xfffc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0x14(%a6), %d4
	move.l 0x18(%a6), %d5
	move.l 0x1c(%a6), %d6
	moveq #0,%d0
	move.l %d0, %d7
L24c4c:
	movea.l %a4, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d7, %d3
	cmp.l %d3, %d0
	ble.s L24c80
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.s L24c7c
	bra.s L24c80
L24c7c:
	addq.l #0x1, %d7
	bra.s L24c4c
L24c80:
	movea.l %a4, %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	cmp.l %d7, %d0
	bne.s L24c92
	moveq #-1,%d0
	jmp L25278(%pc)
L24c92:
	move.l #0x42746e20, -(%a7)	| 'Btn '
	move.l %d6, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetSResource(%a5)
	move.l %d0, -0x4(%a6)
	tst.l %d0
	bne.s L24cb0
	moveq #-1,%d0
	jmp L25278(%pc)
L24cb0:
	move.l %d7, %d3
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.b #0x1, 0x2a(%a0)
	movea.l -0x4(%a6), %a0
	move.b 0x8(%a0), %d0
	ext.w %d0
	ext.l %d0
	moveq #2,%d1
	and.l %d1, %d0
	bne.s L24d04
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	ori.b #0x80, 0x2a(%a0)
L24d04:
	movea.l -0x4(%a6), %a2
	move.w (%a2), %d0
	move.l %d7, %d3
	move.l %d3, %d1
	mulu.w #0x42, %d3
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d3
	movea.l %a4, %a3
	add.l 0x4(%a3), %d3
	movea.l %d3, %a0
	move.w %d0, 0x2(%a0)
	move.w 0x2(%a2), %d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a3), %d1
	movea.l %d1, %a0
	move.w %d0, 0x6(%a0)
	move.w 0x4(%a2), %d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a3), %d1
	movea.l %d1, %a0
	move.w %d0, 0x18(%a0)
	move.w 0x6(%a2), %d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a3), %d1
	movea.l %d1, %a0
	move.w %d0, 0x1a(%a0)
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a3), %d0
	movea.l %d0, %a0
	move.l 0x20(%a6), 0x20(%a0)
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a3), %d0
	movea.l %d0, %a0
	move.l 0xc(%a6), 0x24(%a0)
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a3), %d0
	movea.l %d0, %a0
	move.b 0x13(%a6), 0x29(%a0)
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a3), %d0
	movea.l %d0, %a0
	move.w %d5, 0x2e(%a0)
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a3), %d0
	movea.l %d0, %a0
	move.w %d4, 0x30(%a0)
	moveq #0,%d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a3), %d1
	movea.l %d1, %a0
	move.l %d0, 0xc(%a0)
	moveq #1,%d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a3), %d1
	movea.l %d1, %a0
	move.l %d0, 0x8(%a0)
	moveq #0,%d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a3), %d1
	movea.l %d1, %a0
	move.l %d0, 0x10(%a0)
	move.b 0x8(%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	beq.s L24ebc
	moveq #1,%d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a3), %d1
	movea.l %d1, %a0
	move.l %d0, 0x3e(%a0)
	bra.s L24ede
L24ebc:
	moveq #0,%d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	movea.l %a4, %a0
	add.l 0x4(%a0), %d1
	movea.l %d1, %a0
	move.l %d0, 0x3e(%a0)
L24ede:
	movea.l -0x4(%a6), %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreateSPort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L24efc
	moveq #-1,%d0
	jmp L25278(%pc)
L24efc:
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	move.l %d7, %d3
	move.l %d3, %d1
	mulu.w #0x42, %d3
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d3
	movea.l %a4, %a2
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.b 0x2a(%a0), %d1
	ext.w %d1
	ext.l %d1
	andi.l #0x80, %d1
	beq.s L24f3a
	moveq #4,%d1
	bra.s L24f3c
L24f3a:
	moveq #3,%d1
L24f3c:
	jsr JT.LDIVT(%a5)
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	add.w 0x18(%a0), %d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x1c(%a0)
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.w 0x1a(%a0), %d0
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a0
	add.w 0xe(%a0), %d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x1e(%a0)
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.w %d6, (%a0)
	move.l 0xc(%a6), %d0
	beq.w L250f8
	cmpi.l #0xffffffff, 0xc(%a6)
	beq.w L250f8
	cmpi.l #0xfffffffe, 0xc(%a6)
	beq.w L250f8
	cmpi.l #0xfffffffd, 0xc(%a6)
	beq.w L250f8
	move.l %d7, %d3
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.w 0x1c(%a0), %d0
	ext.l %d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w 0x18(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.w 0x1e(%a0), %d0
	ext.l %d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w 0x1a(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.l 0x24(%a0), -(%a7)
	move.l 0x10(%a2), -(%a7)
	jsr CGrafport..Create(%pc)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	moveq #24,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0x10(%a2), -(%a7)
	move.l 0x20(%a6), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
L250f8:
	move.l 0x10(%a6), %d0
	beq.s L25148
	move.l %d7, %d3
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	add.l 0x4(%a2), %d3
	move.l %d3, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..DrawControl(%pc)
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.b #0x1, 0x28(%a0)
	bra.w L25270
L25148:
	cmpi.l #0xffffffff, 0xc(%a6)
	bne.s L25198
	move.l %d7, %d3
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	add.l 0x4(%a2), %d3
	move.l %d3, -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..DrawControl(%pc)
	move.l %d7, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	clr.b 0x28(%a0)
	bra.w L25270
L25198:
	cmpi.l #0xfffffffe, 0xc(%a6)
	bne.s L25204
	move.l %d7, %d3
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	clr.b 0x28(%a0)
	moveq #-1,%d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, 0x24(%a0)
	clr.w %d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x32(%a0)
	bra.s L25270
L25204:
	cmpi.l #0xfffffffd, 0xc(%a6)
	bne.s L25270
	move.l %d7, %d3
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.b #0x1, 0x28(%a0)
	moveq #-1,%d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, 0x24(%a0)
	moveq #1,%d0
	move.l %d7, %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x32(%a0)
L25270:
	moveq #0,%d0
	move.l %d0, G.3020(%a5)
	moveq #0,%d0
L25278:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x1c(%a7), %a7
	jmp (%a0)

CControl..CreateScrollBar:			| 0x25286
	link.w %a6, #0xfff8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l 0x14(%a6), %d6
	move.l 0x20(%a6), %d7
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
L252a8:
	movea.l %a4, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l -0x8(%a6), %d3
	cmp.l %d3, %d0
	ble.s L252e0
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.s L252da
	bra.s L252e0
L252da:
	addq.l #0x1, -0x8(%a6)
	bra.s L252a8
L252e0:
	movea.l %a4, %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	cmp.l -0x8(%a6), %d0
	bne.s L252f4
	moveq #-1,%d0
	jmp L25840(%pc)
L252f4:
	move.l #0x53636272, -(%a7)	| 'Scbr'
	move.l 0x2c(%a6), -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetSResource(%a5)
	move.l %d0, -0x4(%a6)
	tst.l %d0
	bne.s L25314
	moveq #-1,%d0
	jmp L25840(%pc)
L25314:
	move.l -0x8(%a6), %d3
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.b #0x2, 0x2a(%a0)
	movea.l -0x4(%a6), %a3
	move.w (%a3), %d0
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x2(%a0)
	move.w 0x2(%a3), %d0
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x4(%a0)
	move.w 0x4(%a3), %d0
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x6(%a0)
	move.w 0x6(%a3), %d0
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x18(%a0)
	move.w 0x8(%a3), %d0
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x1a(%a0)
	move.w 0xc(%a3), %d0
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x2c(%a0)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.l 0x30(%a6), 0x20(%a0)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.b #0x1, 0x28(%a0)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.b 0x1f(%a6), 0x29(%a0)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.w 0x2a(%a6), 0x2e(%a0)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.w 0x26(%a6), 0x30(%a0)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.w %d7, 0x34(%a0)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.l 0x18(%a6), 0x24(%a0)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.l %d6, 0xc(%a0)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.l %d5, 0x8(%a0)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.l %d4, 0x10(%a0)
	move.w 0xa(%a3), %d0
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.b %d0, 0x2b(%a0)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	moveq #54,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	jsr JT.SetRect(%a5)
	lea.l 0x14(%a7), %a7
	move.w (%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreateSPort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L255ce
	moveq #-1,%d0
	jmp L25840(%pc)
L255ce:
	move.l -0x8(%a6), %d3
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.w 0x18(%a0), %d0
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a0
	add.w 0xc(%a0), %d0
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x1c(%a0)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.w 0x1a(%a0), %d0
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a0
	add.w 0xe(%a0), %d0
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x1e(%a0)
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a3
	move.w 0xc(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0xe(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l 0x4(%a3), -(%a7)
	move.l 0x10(%a2), -(%a7)
	jsr CGrafport..Create(%pc)
	movea.l -0x4(%a6), %a0
	move.w 0x2(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreateSPort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L256b4
	moveq #-1,%d0
	jmp L25840(%pc)
L256b4:
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l %a4, %a2
	movea.l 0x10(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	movea.l G.2f38(%a5), %a0
	move.l 0x31c(%a0), -(%a7)
	move.l 0x10(%a2), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.w 0x2e(%a6), (%a0)
	move.l 0x18(%a6), %d0
	beq.w L25810
	cmpi.l #0xffffffff, 0x18(%a6)
	beq.w L25810
	cmpi.l #0xfffffffe, 0x18(%a6)
	beq.w L25810
	move.l -0x8(%a6), %d3
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a4, %a2
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.w 0x1c(%a0), %d0
	ext.l %d0
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w 0x18(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, -(%a7)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.w 0x1e(%a0), %d0
	ext.l %d0
	move.l -0x8(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x42, %d1
	swap %d2
	mulu.w #0x42, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x4(%a2), %d1
	movea.l %d1, %a0
	move.w 0x1a(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.l 0x24(%a0), -(%a7)
	move.l 0x10(%a2), -(%a7)
	jsr CGrafport..Create(%pc)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	moveq #24,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0x10(%a2), -(%a7)
	move.l 0x30(%a6), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
L25810:
	move.l 0x1c(%a6), %d0
	beq.s L2583e
	move.l -0x8(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a2
	add.l 0x4(%a2), %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..DrawControl(%pc)
L2583e:
	moveq #0,%d0
L25840:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x2c(%a7), %a7
	jmp (%a0)

CControl..DrawControl:			| 0x2584e
	link.w %a6, #0xfff8
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	move.l 0xc(%a6), %d3
	movea.l 0x10(%a6), %a2
	move.w 0x2(%a2), %d0
	ext.l %d0
	move.l %d0, %d6
	cmpi.l #0x1, %d3
	bne.s L2588a
	move.b 0x2a(%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.s L2588a
	tst.l 0x10(%a2)
	beq.s L2588a
	moveq #2,%d0
	move.l %d0, %d3
L2588a:
	move.l %d3, %d0
	bne.w L2595e
	movea.l 0x10(%a6), %a0
	tst.l 0x24(%a0)
	bne.s L258ba
	clr.l -(%a7)
	movea.l 0x10(%a6), %a2
	moveq #24,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	movea.l 0x10(%a6), %a0
	move.l 0x20(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	jmp L25ac2(%pc)
L258ba:
	movea.l 0x10(%a6), %a0
	movea.l 0x24(%a0), %a0
	moveq #-1,%d0
	cmpa.l %d0, %a0
	bne.s L258f4
	movea.l 0x10(%a6), %a0
	move.b 0x2a(%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0x80, %d0
	move.l #0x80, %d1
	cmp.l %d1, %d0
	bne.s L258ea
	moveq #3,%d0
	move.l %d0, %d3
	bra.s L2595e
L258ea:
	moveq #1,%d0
	move.l %d0, %d3
	moveq #0,%d0
	move.l %d0, %d6
	bra.s L2595e
L258f4:
	movea.l 0x10(%a6), %a2
	move.w 0x1c(%a2), %d0
	ext.l %d0
	move.w 0x18(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, -(%a7)
	move.w 0x1e(%a2), %d0
	ext.l %d0
	move.w 0x1a(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l 0x24(%a2), -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0x10(%a3), -(%a7)
	jsr CGrafport..Create(%pc)
	move.w 0x1a(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x18(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l 0x10(%a3), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0x20(%a2), -(%a7)
	move.l 0x10(%a3), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	jmp L25ac2(%pc)
L2595e:
	move.l %d6, %d0
	bne.s L2596e
	clr.w %d0
	movea.l 0x10(%a6), %a0
	move.w %d0, 0x32(%a0)
	bra.s L25976
L2596e:
	movea.l 0x10(%a6), %a0
	move.w %d3, 0x32(%a0)
L25976:
	move.l %d6, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreateSPort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L2598a
	jmp L25ac2(%pc)
L2598a:
	movea.l G.2f38(%a5), %a2
	lea.l 0x31c(%a2), %a2
	movea.l (%a2), %a3
	move.w 0xc(%a3), %d0
	ext.l %d0
	movea.l 0x10(%a6), %a4
	move.b 0x2a(%a4), %d1
	ext.w %d1
	ext.l %d1
	andi.l #0x80, %d1
	move.l #0x80, %d2
	cmp.l %d2, %d1
	bne.s L259ba
	moveq #4,%d1
	bra.s L259bc
L259ba:
	moveq #3,%d1
L259bc:
	jsr JT.LDIVT(%a5)
	move.l %d0, %d5
	move.w 0xe(%a3), %d0
	ext.l %d0
	move.l %d0, %d4
	clr.w %d0
	move.w %d0, -0x6(%a6)
	move.w %d4, -0x2(%a6)
	move.b 0x2a(%a4), %d0
	ext.w %d0
	ext.l %d0
	moveq #2,%d1
	and.l %d1, %d0
	moveq #2,%d1
	cmp.l %d1, %d0
	bne.s L259f0
	movea.l (%a2), %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	move.l %d0, %d5
L259f0:
	move.l %d3, %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L25a0c
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L25a14
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L25a1a
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L25a24
	bra.s L25a2e
L25a0c:
	clr.w %d0
	move.w %d0, -0x8(%a6)
	bra.s L25a2e
L25a14:
	move.w %d5, -0x8(%a6)
	bra.s L25a2e
L25a1a:
	move.w %d5, %d0
	asl.w #0x1, %d0
	move.w %d0, -0x8(%a6)
	bra.s L25a2e
L25a24:
	move.w %d5, %d0
	muls.w #0x3, %d0
	move.w %d0, -0x8(%a6)
L25a2e:
	move.w -0x8(%a6), %d0
	add.w %d5, %d0
	move.w %d0, -0x4(%a6)
	movea.l 0x10(%a6), %a2
	tst.l 0x3e(%a2)
	beq.s L25a6e
	clr.l -(%a7)
	move.w 0x1a(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x18(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	move.l 0x20(%a2), -(%a7)
	movea.l G.2f38(%a5), %a0
	move.l 0x31c(%a0), -(%a7)
	jsr JT.GpCopyTr(%a5)
	lea.l 0x18(%a7), %a7
	bra.s L25a9a
L25a6e:
	movea.l 0x10(%a6), %a2
	move.w 0x1a(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x18(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	move.l 0x20(%a2), -(%a7)
	movea.l G.2f38(%a5), %a0
	move.l 0x31c(%a0), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
L25a9a:
	movea.l 0x10(%a6), %a2
	move.b 0x2a(%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #2,%d1
	and.l %d1, %d0
	moveq #2,%d1
	cmp.l %d1, %d0
	bne.s L25ac2
	cmpi.l #0x1, %d3
	bne.s L25ac2
	move.l %a2, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr CControl..UpdateBox(%pc)
L25ac2:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CControl..UpdateBox:			| 0x25ad0
	link.w %a6, #0xffe4
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l 0xc(%a6), %a2
	move.l 0x8(%a2), %d0
	move.l 0xc(%a2), %d1
	cmp.l %d1, %d0
	bne.s L25af0
	jmp L25bfe(%pc)
L25af0:
	movea.l 0xc(%a6), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreateSPort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L25b0e
	jmp L25bfe(%pc)
L25b0e:
	movea.l G.2f38(%a5), %a2
	movea.l 0x31c(%a2), %a3
	move.w 0xc(%a3), %d0
	ext.l %d0
	move.l %d0, %d6
	move.w 0xe(%a3), %d0
	ext.l %d0
	move.l %d0, %d7
	movea.l 0xc(%a6), %a0
	move.w 0x6(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CResource..CreateSPort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L25b42
	jmp L25bfe(%pc)
L25b42:
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d0, -0x18(%a6)
	move.w 0xe(%a2), %d1
	ext.l %d1
	move.l %d1, -0x14(%a6)
	movea.l 0xc(%a6), %a2
	tst.b 0x2b(%a2)
	beq.s L25b6c
	move.l %d7, %d2
	bra.s L25b6e
L25b6c:
	move.l %d6, %d2
L25b6e:
	move.l %d2, -0x1c(%a6)
	move.w 0x2c(%a2), %d2
	ext.l %d2
	asl.l #0x1, %d2
	tst.b 0x2b(%a2)
	beq.s L25b84
	move.l %d1, %d3
	bra.s L25b86
L25b84:
	move.l %d0, %d3
L25b86:
	add.l %d3, %d2
	sub.l %d2, -0x1c(%a6)
	move.l 0x10(%a2), %d0
	sub.l 0xc(%a2), %d0
	move.l -0x1c(%a6), %d1
	jsr JT.ULMULT(%a5)
	move.l 0x8(%a2), %d1
	sub.l 0xc(%a2), %d1
	jsr JT.LDIVT(%a5)
	move.l %d0, -0x1c(%a6)
	tst.b 0x2b(%a2)
	beq.s L25bd2
	move.l %d6, %d0
	asr.l #0x1, %d0
	move.l -0x18(%a6), %d1
	asr.l #0x1, %d1
	sub.l %d1, %d0
	move.l %d0, %d4
	movea.l 0xc(%a6), %a0
	move.w 0x2c(%a0), %d0
	ext.l %d0
	add.l -0x1c(%a6), %d0
	move.l %d0, %d5
	bra.s L25bf0
L25bd2:
	move.l %d7, %d0
	asr.l #0x1, %d0
	move.l -0x14(%a6), %d1
	asr.l #0x1, %d1
	sub.l %d1, %d0
	move.l %d0, %d5
	movea.l 0xc(%a6), %a0
	move.w 0x2c(%a0), %d0
	ext.l %d0
	add.l -0x1c(%a6), %d0
	move.l %d0, %d4
L25bf0:
	move.l 0xc(%a6), -(%a7)
	move.l %d4, -(%a7)
	move.l %d5, -(%a7)
	move.l %a4, -(%a7)
	jsr CControl..MoveBox(%pc)
L25bfe:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CControl..MoveBox:			| 0x25c0a
	link.w %a6, #0xffd8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d5
	move.l 0x10(%a6), %d6
	movea.l 0x14(%a6), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreateSPort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L25c3c
	jmp L25da6(%pc)
L25c3c:
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0xe(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l 0x4(%a2), -(%a7)
	movea.l %a4, %a0
	move.l 0x10(%a0), -(%a7)
	jsr CGrafport..Create(%pc)
	movea.l 0x14(%a6), %a0
	move.w 0x2(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreateSPort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L25c88
	jmp L25da6(%pc)
L25c88:
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a2
	moveq #18,%d0
	move.l %a2, -0x8(%a6)
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	movea.l %a4, %a0
	move.l 0x10(%a0), -(%a7)
	movea.l -0x8(%a6), %a0
	move.l %a0, -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	movea.l G.2f38(%a5), %a2
	movea.l 0x31c(%a2), %a3
	move.w 0xc(%a3), %d0
	ext.l %d0
	move.l %d0, %d7
	move.w 0xe(%a3), %d0
	ext.l %d0
	move.l %d0, -0x28(%a6)
	movea.l 0x14(%a6), %a0
	move.w 0x6(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CResource..CreateSPort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L25ce8
	jmp L25da6(%pc)
L25ce8:
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d0, -0x20(%a6)
	move.w 0xe(%a2), %d0
	ext.l %d0
	move.l %d0, -0x1c(%a6)
	clr.l -(%a7)
	move.l %d5, -(%a7)
	move.l %d6, -(%a7)
	moveq #18,%d0
	move.l %a2, -0x4(%a6)
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	movea.l %a4, %a2
	move.l 0x10(%a2), -(%a7)
	movea.l -0x4(%a6), %a0
	move.l %a0, -(%a7)
	jsr JT.GpCopyTr(%a5)
	lea.l 0x18(%a7), %a7
	move.w %d6, %d3
	move.w %d3, -0x18(%a6)
	move.w %d5, %d4
	move.w %d4, -0x16(%a6)
	add.w -0x1e(%a6), %d3
	move.w %d3, -0x14(%a6)
	add.w -0x1a(%a6), %d4
	move.w %d4, -0x12(%a6)
	pea.l -0x10(%a6)
	movea.l 0x14(%a6), %a3
	moveq #54,%d0
	adda.l %d0, %a3
	move.l %a3, -(%a7)
	pea.l -0x18(%a6)
	jsr JT.AddRect(%a5)
	lea.l 0xc(%a7), %a7
	move.w -0xe(%a6), %d0
	ext.l %d0
	movea.l 0x14(%a6), %a0
	move.w 0x1a(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.w -0x10(%a6), %d0
	ext.l %d0
	move.w 0x18(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	pea.l -0x10(%a6)
	move.l 0x20(%a0), -(%a7)
	move.l 0x10(%a2), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	lea.l -0x18(%a6), %a0
	movea.l 0x14(%a6), %a1
	moveq #54,%d0
	adda.l %d0, %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
L25da6:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CControl..ShowControl:			| 0x25db4
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..GetControlInfo(%pc)
	movea.l %d0, %a4
	tst.l %d0
	bne.s L25dd4
	bra.s L25df6
L25dd4:
	movea.l %a4, %a0
	tst.b 0x29(%a0)
	beq.s L25dde
	bra.s L25df6
L25dde:
	movea.l %a4, %a2
	move.b #0x1, 0x29(%a2)
	move.l %a2, -(%a7)
	move.w 0x32(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..DrawControl(%pc)
L25df6:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CControl..ShowControls:			| 0x25e02
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	move.l %d0, %d4
L25e12:
	movea.l %a3, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d4, %d3
	cmp.l %d3, %d0
	ble.s L25e6a
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	beq.s L25e66
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..ShowControl(%pc)
L25e66:
	addq.l #0x1, %d4
	bra.s L25e12
L25e6a:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CControl..HideControl:			| 0x25e76
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..GetControlInfo(%pc)
	movea.l %d0, %a4
	tst.l %d0
	bne.s L25e96
	bra.s L25ece
L25e96:
	movea.l %a4, %a0
	tst.b 0x29(%a0)
	bne.s L25ea0
	bra.s L25ece
L25ea0:
	movea.l %a4, %a2
	clr.b 0x29(%a2)
	move.w 0x32(%a2), %d0
	moveq #2,%d1
	cmp.w %d1, %d0
	bne.s L25eb6
	moveq #1,%d0
	move.w %d0, 0x32(%a2)
L25eb6:
	clr.l -(%a7)
	movea.l %a4, %a2
	moveq #24,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	movea.l %a4, %a0
	move.l 0x20(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
L25ece:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CControl..HideControls:			| 0x25eda
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	move.l %d0, %d4
L25eea:
	movea.l %a3, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d4, %d3
	cmp.l %d3, %d0
	ble.s L25f42
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	beq.s L25f3e
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..HideControl(%pc)
L25f3e:
	addq.l #0x1, %d4
	bra.s L25eea
L25f42:
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x8(%a0)
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CControl..DeleteControl:			| 0x25f56
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..GetControlInfo(%pc)
	movea.l %d0, %a4
	tst.l %d0
	bne.s L25f76
	bra.s L25f94
L25f76:
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..DisableControl(%pc)
	moveq #-1,%d0
	movea.l %a4, %a2
	move.w %d0, (%a2)
	movea.l %a3, %a0
	movea.l 0x26(%a0), %a1
	cmpa.l %a2, %a1
	bne.s L25f94
	moveq #0,%d0
	move.l %d0, 0x26(%a0)
L25f94:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CControl..DisableControl:			| 0x25fa0
	link.w %a6, #0xfff8
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d3
	move.l %d3, -(%a7)
	move.l %a4, -(%a7)
	jsr CControl..GetControlInfo(%pc)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	bne.s L25fc4
	jmp L26060(%pc)
L25fc4:
	movea.l -0x8(%a6), %a0
	tst.b 0x28(%a0)
	bne.s L25fd2
	jmp L26060(%pc)
L25fd2:
	movea.l -0x8(%a6), %a2
	clr.b 0x28(%a2)
	move.b 0x2a(%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #2,%d1
	and.l %d1, %d0
	moveq #2,%d1
	cmp.l %d1, %d0
	bne.s L26042
	movea.l -0x8(%a6), %a0
	move.w 0x2(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreateSPort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L26008
	bra.s L26060
L26008:
	movea.l -0x8(%a6), %a2
	move.w 0x1a(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x18(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a3
	moveq #18,%d0
	move.l %a3, -0x4(%a6)
	adda.l %d0, %a3
	move.l %a3, -(%a7)
	move.l 0x20(%a2), -(%a7)
	movea.l -0x4(%a6), %a0
	move.l %a0, -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	bra.s L2604e
L26042:
	move.l -0x8(%a6), -(%a7)
	clr.l -(%a7)
	move.l %a4, -(%a7)
	jsr CControl..DrawControl(%pc)
L2604e:
	movea.l %a4, %a2
	movea.l 0x8(%a2), %a0
	cmpa.l -0x8(%a6), %a0
	bne.s L26060
	moveq #0,%d0
	move.l %d0, 0x8(%a2)
L26060:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CControl..EnableControl:			| 0x2606c
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..GetControlInfo(%pc)
	movea.l %d0, %a4
	tst.l %d0
	bne.s L2608c
	bra.s L260cc
L2608c:
	movea.l %a4, %a0
	tst.b 0x28(%a0)
	beq.s L26096
	bra.s L260cc
L26096:
	movea.l %a4, %a2
	move.b #0x1, 0x28(%a2)
	move.b #0x1, 0x29(%a2)
	move.b 0x2a(%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #2,%d1
	and.l %d1, %d0
	moveq #2,%d1
	cmp.l %d1, %d0
	bne.s L260c0
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..UpdateBox(%pc)
	bra.s L260cc
L260c0:
	move.l %a4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..DrawControl(%pc)
L260cc:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CControl..RefreshControl:			| 0x260d8
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..GetControlInfo(%pc)
	movea.l %d0, %a3
	tst.l %d0
	bne.s L260f8
	bra.s L26114
L260f8:
	movea.l %a3, %a0
	tst.b 0x29(%a0)
	bne.s L26102
	bra.s L26114
L26102:
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	move.w 0x32(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..DrawControl(%pc)
L26114:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CControl..RefreshControls:			| 0x26120
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	move.l %d0, %d4
L26130:
	movea.l %a3, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d4, %d3
	cmp.l %d3, %d0
	ble.s L26188
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	beq.s L26184
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..RefreshControl(%pc)
L26184:
	addq.l #0x1, %d4
	bra.s L26130
L26188:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CControl..GetControlInfo:			| 0x26194
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	moveq #0,%d0
	move.l %d0, %d5
L261a8:
	movea.l %a3, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d5, %d3
	cmp.l %d3, %d0
	ble.s L261f4
	move.l %d3, %d0
	mulu.w #0x42, %d3
	swap %d0
	mulu.w #0x42, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	add.l 0x4(%a2), %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	ext.l %d0
	cmp.l %d4, %d0
	bne.s L261f0
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	bra.s L261f6
L261f0:
	addq.l #0x1, %d5
	bra.s L261a8
L261f4:
	moveq #0,%d0
L261f6:
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CControl..DoPtrDown:			| 0x26202
	link.w %a6, #0xffe8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	moveq #0,%d0
	move.l %d0, -0x10(%a6)
	moveq #0,%d0
	move.l %d0, %d4
	movea.l %a4, %a0
	move.l 0x4(%a0), %d0
	move.l %d0, -0x14(%a6)
L26222:
	movea.l %a4, %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	cmp.l %d4, %d0
	ble.w L265f8
	movea.l -0x14(%a6), %a0
	move.w (%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.s L26240
	bra.w L265ec
L26240:
	movea.l -0x14(%a6), %a0
	moveq #24,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	movea.l 0xc(%a6), %a0
	move.l 0x4(%a0), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.w L265ec
	movea.l -0x14(%a6), %a0
	tst.b 0x29(%a0)
	bne.s L26276
	movea.l G.30b4(%a5), %a0
	tst.l 0x36a(%a0)
	bne.s L26276
	bra.w L265ec
L26276:
	movea.l -0x14(%a6), %a0
	move.b 0x28(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	beq.s L26298
	movea.l G.30b4(%a5), %a0
	tst.l 0x36a(%a0)
	bne.s L26298
	moveq #-1,%d0
	move.l %d0, -0x10(%a6)
	bra.w L265f8
L26298:
	movea.l -0x14(%a6), %a2
	move.b 0x2a(%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.s L262be
	move.l %a2, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr CControl..DrawControl(%pc)
	bra.w L2656e
L262be:
	movea.l -0x14(%a6), %a0
	move.b 0x2a(%a0), %d0
	ext.w %d0
	ext.l %d0
	moveq #2,%d1
	and.l %d1, %d0
	moveq #2,%d1
	cmp.l %d1, %d0
	bne.w L2656e
	movea.l G.30b4(%a5), %a0
	tst.l 0x36a(%a0)
	bne.w L2656e
	movea.l %a4, %a0
	move.l 0x14(%a0), %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.w L26418
	moveq #0,%d0
	movea.l %a4, %a2
	move.l %d0, 0x14(%a2)
	jsr JT.StopCursorLess(%a5)
	movea.l 0x26(%a2), %a0
	tst.b 0x2b(%a0)
	beq.s L26362
	movea.l %a4, %a2
	movea.l 0x26(%a2), %a0
	move.w 0x1e(%a0), %d0
	ext.l %d0
	movea.l 0x26(%a2), %a0
	move.w 0x1a(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	movea.l 0x26(%a2), %a0
	move.w 0x2c(%a0), %d1
	ext.l %d1
	asl.l #0x1, %d1
	sub.l %d1, %d0
	move.l %d0, %d7
	movea.l 0x26(%a2), %a0
	move.w 0x3c(%a0), %d0
	ext.l %d0
	movea.l 0x26(%a2), %a0
	move.w 0x38(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	sub.l %d0, %d7
	movea.l 0x26(%a2), %a0
	move.w 0x38(%a0), %d0
	ext.l %d0
	movea.l 0x26(%a2), %a0
	move.w 0x2c(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, -0x18(%a6)
	bra.s L263bc
L26362:
	movea.l %a4, %a2
	movea.l 0x26(%a2), %a0
	move.w 0x1c(%a0), %d0
	ext.l %d0
	movea.l 0x26(%a2), %a0
	move.w 0x18(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	movea.l 0x26(%a2), %a0
	move.w 0x2c(%a0), %d1
	ext.l %d1
	asl.l #0x1, %d1
	sub.l %d1, %d0
	move.l %d0, %d7
	movea.l 0x26(%a2), %a0
	move.w 0x3a(%a0), %d0
	ext.l %d0
	movea.l 0x26(%a2), %a0
	move.w 0x36(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	sub.l %d0, %d7
	movea.l 0x26(%a2), %a0
	move.w 0x36(%a0), %d0
	ext.l %d0
	movea.l 0x26(%a2), %a0
	move.w 0x2c(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, -0x18(%a6)
L263bc:
	movea.l %a4, %a2
	movea.l 0x26(%a2), %a0
	move.l 0x10(%a0), %d0
	movea.l 0x26(%a2), %a0
	move.l %d0, 0x14(%a0)
	movea.l 0x26(%a2), %a0
	move.l 0x8(%a0), %d0
	movea.l 0x26(%a2), %a0
	sub.l 0xc(%a0), %d0
	move.l -0x18(%a6), %d1
	jsr JT.ULMULT(%a5)
	move.l %d7, %d1
	jsr JT.LDIVT(%a5)
	movea.l 0x26(%a2), %a0
	add.l 0xc(%a0), %d0
	movea.l 0x26(%a2), %a0
	move.l %d0, 0x10(%a0)
	movea.l 0x26(%a2), %a0
	move.w 0x34(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l G.30b4(%a5), %a0
	move.l 0x35e(%a0), -(%a7)
	jsr CDispatch..DispatchCmd(%pc)
	bra.w L2656e
L26418:
	movea.l 0xc(%a6), %a0
	move.l 0x4(%a0), %d0
	move.l %d0, -0xc(%a6)
	movea.l -0x14(%a6), %a2
	move.w 0x18(%a2), %d0
	sub.w %d0, -0xc(%a6)
	move.w 0x1a(%a2), %d0
	sub.w %d0, -0xa(%a6)
	moveq #54,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.l -0xc(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.w L26504
	moveq #1,%d0
	movea.l %a4, %a2
	move.l %d0, 0x14(%a2)
	movea.l 0xc(%a6), %a0
	move.l 0x4(%a0), %d0
	move.l %d0, 0x18(%a2)
	move.l -0x14(%a6), %d3
	move.l %d3, 0x26(%a2)
	jsr JT.StartCursorLess(%a5)
	movea.l %d3, %a0
	move.w 0x3c(%a0), %d0
	ext.l %d0
	move.w 0x38(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, %d5
	move.w 0x3a(%a0), %d0
	ext.l %d0
	move.w 0x36(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, %d6
	tst.b 0x2b(%a0)
	beq.s L264ce
	move.w -0xa(%a6), %d0
	movea.l -0x14(%a6), %a2
	sub.w 0x38(%a2), %d0
	movea.l %a4, %a3
	move.w %d0, 0x20(%a3)
	move.w 0x1a(%a2), %d0
	add.w 0x2c(%a2), %d0
	add.w 0x20(%a3), %d0
	move.w %d0, 0x1c(%a3)
	move.w 0x1e(%a2), %d0
	sub.w 0x2c(%a2), %d0
	sub.w %d5, %d0
	add.w 0x20(%a3), %d0
	move.w %d0, 0x1e(%a3)
	bra.w L2656e
L264ce:
	move.w -0xc(%a6), %d0
	movea.l -0x14(%a6), %a2
	sub.w 0x36(%a2), %d0
	movea.l %a4, %a3
	move.w %d0, 0x20(%a3)
	move.w 0x18(%a2), %d0
	add.w 0x2c(%a2), %d0
	add.w 0x20(%a3), %d0
	move.w %d0, 0x1c(%a3)
	move.w 0x1c(%a2), %d0
	sub.w 0x2c(%a2), %d0
	sub.w %d6, %d0
	add.w 0x20(%a3), %d0
	move.w %d0, 0x1e(%a3)
	bra.s L2656e
L26504:
	clr.w %d0
	move.w %d0, -0x6(%a6)
	move.w %d0, -0x8(%a6)
	movea.l -0x14(%a6), %a0
	tst.b 0x2b(%a0)
	beq.s L2652e
	movea.l -0x14(%a6), %a2
	move.w 0x1c(%a2), %d0
	move.w %d0, -0x4(%a6)
	move.w 0x38(%a2), %d0
	move.w %d0, -0x2(%a6)
	bra.s L26542
L2652e:
	movea.l -0x14(%a6), %a2
	move.w 0x36(%a2), %d0
	move.w %d0, -0x4(%a6)
	move.w 0x1e(%a2), %d0
	move.w %d0, -0x2(%a6)
L26542:
	pea.l -0x8(%a6)
	move.l -0xc(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.s L2655e
	moveq #-1,%d0
	movea.l %a4, %a0
	move.w %d0, 0xe(%a0)
	bra.s L26566
L2655e:
	moveq #1,%d0
	movea.l %a4, %a0
	move.w %d0, 0xe(%a0)
L26566:
	movea.l %a4, %a0
	move.l -0x14(%a6), 0x26(%a0)
L2656e:
	movea.l G.30b4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L2658e
	movea.l -0x14(%a6), %a0
	move.b 0x2a(%a0), %d0
	ext.w %d0
	ext.l %d0
	moveq #2,%d1
	and.l %d1, %d0
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L265ec
L2658e:
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a2
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	movea.l 0x8(%a2), %a1
	cmpa.l %a1, %a0
	beq.s L265de
	movea.l %a4, %a2
	move.l 0x8(%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..DrawControl(%pc)
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x42, %d0
	swap %d1
	mulu.w #0x42, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x4(%a2), %d0
	move.l %d0, 0x8(%a2)
L265de:
	moveq #1,%d0
	move.l %d0, -0x10(%a6)
	moveq #1,%d0
	move.l %d0, G.3020(%a5)
	bra.s L265f8
L265ec:
	addq.l #0x1, %d4
	moveq #66,%d0
	add.l %d0, -0x14(%a6)
	bra.w L26222
L265f8:
	movea.l %a4, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	cmp.l %d4, %d0
	bne.s L2660a
	moveq #0,%d0
	move.l %d0, 0x8(%a2)
L2660a:
	move.l -0x10(%a6), %d0
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CControl..DoPtrUp:			| 0x2661a
	link.w %a6, #0xfff0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	moveq #0,%d0
	move.l %d0, %d4
	moveq #0,%d0
	move.l %d0, G.3020(%a5)
	moveq #0,%d0
	move.l %d0, %d3
	movea.l %a3, %a0
	move.l 0x4(%a0), %d0
	move.l %d0, -0x10(%a6)
L26642:
	movea.l %a3, %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	cmp.l %d3, %d0
	ble.w L26828
	movea.l -0x10(%a6), %a0
	move.w (%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.s L26660
	bra.w L2681c
L26660:
	movea.l -0x10(%a6), %a0
	moveq #24,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	movea.l %a4, %a0
	move.l 0x4(%a0), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.w L2681c
	movea.l -0x10(%a6), %a2
	tst.b 0x29(%a2)
	beq.s L2668c
	tst.b 0x28(%a2)
	bne.s L2669a
L2668c:
	movea.l G.30b4(%a5), %a0
	tst.l 0x36a(%a0)
	bne.s L2669a
	bra.w L2681c
L2669a:
	movea.l %a3, %a0
	movea.l 0x26(%a0), %a0
	cmpa.l -0x10(%a6), %a0
	bne.w L2677c
	movea.l %a3, %a0
	tst.l 0x14(%a0)
	bne.w L26774
	movea.l %a4, %a0
	move.l 0x4(%a0), %d0
	move.l %d0, -0xc(%a6)
	movea.l -0x10(%a6), %a2
	move.w 0x18(%a2), %d0
	sub.w %d0, -0xc(%a6)
	move.w 0x1a(%a2), %d0
	sub.w %d0, -0xa(%a6)
	clr.w %d0
	move.w %d0, -0x6(%a6)
	move.w %d0, -0x8(%a6)
	tst.b 0x2b(%a2)
	beq.s L266f6
	movea.l -0x10(%a6), %a2
	move.w 0x1c(%a2), %d0
	move.w %d0, -0x4(%a6)
	move.w 0x38(%a2), %d0
	move.w %d0, -0x2(%a6)
	bra.s L2670a
L266f6:
	movea.l -0x10(%a6), %a2
	move.w 0x36(%a2), %d0
	move.w %d0, -0x4(%a6)
	move.w 0x1e(%a2), %d0
	move.w %d0, -0x2(%a6)
L2670a:
	movea.l -0x10(%a6), %a0
	moveq #54,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l -0xc(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.s L26724
	bra.s L26774
L26724:
	pea.l -0x8(%a6)
	move.l -0xc(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.s L2675c
	movea.l %a3, %a0
	move.w 0xe(%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.s L2675c
	movea.l -0x10(%a6), %a0
	move.w 0x2e(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l G.30b4(%a5), %a0
	move.l 0x35e(%a0), -(%a7)
	jsr CDispatch..DispatchCmd(%pc)
	bra.s L26774
L2675c:
	movea.l -0x10(%a6), %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l G.30b4(%a5), %a0
	move.l 0x35e(%a0), -(%a7)
	jsr CDispatch..DispatchCmd(%pc)
L26774:
	moveq #1,%d0
	move.l %d0, %d4
	bra.w L26828
L2677c:
	movea.l %a3, %a0
	movea.l 0x8(%a0), %a0
	movea.l -0x10(%a6), %a2
	cmpa.l %a2, %a0
	bne.w L26816
	move.b 0x2a(%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.s L26816
	movea.l -0x10(%a6), %a2
	tst.b 0x28(%a2)
	beq.s L267b6
	move.l %a2, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..DrawControl(%pc)
	bra.s L267ce
L267b6:
	movea.l G.30b4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L267ce
	move.l -0x10(%a6), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..DrawControl(%pc)
L267ce:
	movea.l %a4, %a0
	move.b 0x8(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.s L267fe
	movea.l -0x10(%a6), %a0
	tst.w 0x30(%a0)
	beq.s L267fe
	movea.l -0x10(%a6), %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l G.30b4(%a5), %a0
	move.l 0x35e(%a0), -(%a7)
	jsr CDispatch..DispatchCmd(%pc)
	bra.s L26816
L267fe:
	movea.l -0x10(%a6), %a0
	move.w 0x2e(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l G.30b4(%a5), %a0
	move.l 0x35e(%a0), -(%a7)
	jsr CDispatch..DispatchCmd(%pc)
L26816:
	moveq #1,%d0
	move.l %d0, %d4
	bra.s L26828
L2681c:
	addq.l #0x1, %d3
	moveq #66,%d0
	add.l %d0, -0x10(%a6)
	bra.w L26642
L26828:
	movea.l %a3, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	cmp.l %d3, %d0
	bne.s L26878
	tst.l 0x8(%a2)
	beq.s L26878
	movea.l %a3, %a2
	movea.l 0x8(%a2), %a0
	tst.b 0x29(%a0)
	beq.s L26860
	movea.l 0x8(%a2), %a0
	tst.b 0x28(%a0)
	beq.s L26860
	move.l 0x8(%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..DrawControl(%pc)
	bra.s L26878
L26860:
	movea.l G.30b4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L26878
	movea.l %a3, %a2
	move.l 0x8(%a2), -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..DrawControl(%pc)
L26878:
	move.l %d4, %d0
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CControl..DoIdle:			| 0x26886
	link.w %a6, #0xfff8
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a0
	tst.l 0x14(%a0)
	beq.w L2699e
	movea.l G.30b4(%a5), %a0
	tst.l 0x36a(%a0)
	bne.w L2699e
	pea.l -0x4(%a6)
	jsr JT.GetPtr(%a5)
	addq.w #0x4, %a7
	movea.l %a4, %a0
	movea.l 0x26(%a0), %a0
	tst.b 0x2b(%a0)
	beq.s L2691a
	movea.l %a4, %a2
	move.w 0x18(%a2), %d0
	move.w %d0, -0x4(%a6)
	move.w 0x1c(%a2), %d0
	cmp.w -0x2(%a6), %d0
	ble.s L268da
	move.w 0x1c(%a2), %d0
	move.w %d0, -0x2(%a6)
L268da:
	movea.l %a4, %a2
	move.w 0x1e(%a2), %d0
	cmp.w -0x2(%a6), %d0
	bge.s L268ee
	move.w 0x1e(%a2), %d0
	move.w %d0, -0x2(%a6)
L268ee:
	movea.l %a4, %a2
	movea.l 0x26(%a2), %a0
	move.w 0x2c(%a0), %d0
	ext.l %d0
	move.l %d0, %d4
	move.w -0x2(%a6), %d0
	ext.l %d0
	movea.l 0x26(%a2), %a0
	move.w 0x1a(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.w 0x20(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, %d5
	bra.s L26974
L2691a:
	movea.l %a4, %a2
	move.w 0x1a(%a2), %d0
	move.w %d0, -0x2(%a6)
	move.w 0x1c(%a2), %d0
	cmp.w -0x4(%a6), %d0
	ble.s L26936
	move.w 0x1c(%a2), %d0
	move.w %d0, -0x4(%a6)
L26936:
	movea.l %a4, %a2
	move.w 0x1e(%a2), %d0
	cmp.w -0x4(%a6), %d0
	bge.s L2694a
	move.w 0x1e(%a2), %d0
	move.w %d0, -0x4(%a6)
L2694a:
	movea.l %a4, %a2
	movea.l 0x26(%a2), %a0
	move.w 0x2c(%a0), %d0
	ext.l %d0
	move.l %d0, %d5
	move.w -0x4(%a6), %d0
	ext.l %d0
	movea.l 0x26(%a2), %a0
	move.w 0x18(%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.w 0x20(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, %d4
L26974:
	move.l -0x4(%a6), -(%a7)
	jsr JT.SetPtr(%a5)
	addq.w #0x4, %a7
	move.l -0x4(%a6), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..MoveCursor(%a5)
	movea.l %a4, %a2
	move.l 0x26(%a2), -(%a7)
	move.l %d4, -(%a7)
	move.l %d5, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..MoveBox(%pc)
	jmp L26bbe(%pc)
L2699e:
	jsr JT.IsPtrStillDown(%a5)
	tst.l %d0
	bne.s L269ac
	move.l G.3020(%a5), %d0
	beq.s L269b0
L269ac:
	jmp L26bbe(%pc)
L269b0:
	moveq #0,%d0
	move.l %d0, %d3
	movea.l %a4, %a0
	move.l 0x4(%a0), %d0
	move.l %d0, -0x8(%a6)
L269be:
	movea.l %a4, %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	cmp.l %d3, %d0
	ble.w L26b22
	movea.l -0x8(%a6), %a0
	move.w (%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.s L269dc
	bra.w L26b16
L269dc:
	movea.l -0x8(%a6), %a0
	moveq #24,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.w L26b16
	movea.l %a4, %a0
	movea.l 0x8(%a0), %a0
	cmpa.l -0x8(%a6), %a0
	bne.s L26a06
	bra.w L26b22
L26a06:
	movea.l %a4, %a0
	tst.l 0x8(%a0)
	beq.s L26a86
	movea.l %a4, %a2
	movea.l 0x8(%a2), %a0
	tst.b 0x29(%a0)
	beq.s L26a6e
	movea.l 0x8(%a2), %a0
	tst.b 0x28(%a0)
	beq.s L26a6e
	movea.l %a4, %a2
	movea.l 0x8(%a2), %a0
	move.b 0x2a(%a0), %d0
	ext.w %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.s L26a4a
	move.l 0x8(%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..DrawControl(%pc)
L26a4a:
	movea.l G.30b4(%a5), %a0
	movea.l 0x356(%a0), %a2
	cmpa.w #0x0, %a2
	beq.s L26a86
	movea.l -0x8(%a6), %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x30(%a0), %a0
	jsr (%a0)
	bra.s L26a86
L26a6e:
	movea.l G.30b4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L26a86
	movea.l %a4, %a2
	move.l 0x8(%a2), -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..DrawControl(%pc)
L26a86:
	movea.l -0x8(%a6), %a2
	tst.b 0x29(%a2)
	beq.s L26ae0
	tst.b 0x28(%a2)
	beq.s L26ae0
	move.b 0x2a(%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.s L26ae0
	move.l -0x8(%a6), -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr CControl..DrawControl(%pc)
	movea.l G.30b4(%a5), %a2
	movea.l 0x356(%a2), %a3
	cmpa.w #0x0, %a3
	beq.s L26b0c
	tst.l 0x36a(%a2)
	bne.s L26b0c
	movea.l -0x8(%a6), %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	movea.l (%a3), %a0
	movea.l 0x2c(%a0), %a0
	jsr (%a0)
	bra.s L26b0c
L26ae0:
	movea.l -0x8(%a6), %a2
	move.b 0x2a(%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.s L26b0c
	movea.l G.30b4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L26b0c
	move.l %a2, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr CControl..DrawControl(%pc)
L26b0c:
	movea.l %a4, %a0
	move.l -0x8(%a6), 0x8(%a0)
	bra.s L26b22
L26b16:
	addq.l #0x1, %d3
	moveq #66,%d0
	add.l %d0, -0x8(%a6)
	bra.w L269be
L26b22:
	movea.l %a4, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	cmp.l %d3, %d0
	bne.w L26bbe
	tst.l 0x8(%a2)
	beq.w L26bbe
	movea.l %a4, %a2
	movea.l 0x8(%a2), %a0
	tst.b 0x29(%a0)
	beq.s L26b9e
	movea.l 0x8(%a2), %a0
	tst.b 0x28(%a0)
	beq.s L26b9e
	movea.l %a4, %a2
	movea.l 0x8(%a2), %a0
	move.b 0x2a(%a0), %d0
	ext.w %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.s L26b74
	move.l 0x8(%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..DrawControl(%pc)
L26b74:
	movea.l G.30b4(%a5), %a2
	movea.l 0x356(%a2), %a3
	cmpa.w #0x0, %a3
	beq.s L26bb6
	tst.l 0x36a(%a2)
	bne.s L26bb6
	movea.l -0x8(%a6), %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	movea.l (%a3), %a0
	movea.l 0x30(%a0), %a0
	jsr (%a0)
	bra.s L26bb6
L26b9e:
	movea.l G.30b4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L26bb6
	movea.l %a4, %a2
	move.l 0x8(%a2), -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..DrawControl(%pc)
L26bb6:
	moveq #0,%d0
	movea.l %a4, %a0
	move.l %d0, 0x8(%a0)
L26bbe:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CControl..SetCtlMin:			| 0x26bca
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..GetControlInfo(%pc)
	movea.l %d0, %a4
	tst.l %d0
	bne.s L26bee
	bra.s L26c4c
L26bee:
	movea.l %a4, %a2
	move.l 0x8(%a2), %d0
	cmp.l %d3, %d0
	bge.s L26bfe
	move.l 0x8(%a2), %d0
	move.l %d0, %d3
L26bfe:
	movea.l %a4, %a2
	move.l %d3, 0xc(%a2)
	move.l 0x8(%a2), %d0
	move.l 0xc(%a2), %d1
	cmp.l %d1, %d0
	bne.s L26c20
	tst.b 0x28(%a2)
	beq.s L26c20
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..DisableControl(%pc)
	bra.s L26c4c
L26c20:
	movea.l %a4, %a2
	move.l 0x8(%a2), %d0
	move.l 0xc(%a2), %d1
	cmp.l %d1, %d0
	beq.s L26c3c
	tst.b 0x28(%a2)
	bne.s L26c3c
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..EnableControl(%pc)
L26c3c:
	movea.l %a4, %a2
	tst.b 0x29(%a2)
	beq.s L26c4c
	move.l %a2, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..UpdateBox(%pc)
L26c4c:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CControl..SetCtlMax:			| 0x26c5a
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..GetControlInfo(%pc)
	movea.l %d0, %a4
	tst.l %d0
	bne.s L26c7e
	bra.s L26cdc
L26c7e:
	movea.l %a4, %a2
	move.l 0xc(%a2), %d0
	cmp.l %d3, %d0
	ble.s L26c8e
	move.l 0xc(%a2), %d0
	move.l %d0, %d3
L26c8e:
	movea.l %a4, %a2
	move.l %d3, 0x8(%a2)
	move.l 0x8(%a2), %d0
	move.l 0xc(%a2), %d1
	cmp.l %d1, %d0
	bne.s L26cb0
	tst.b 0x28(%a2)
	beq.s L26cb0
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..DisableControl(%pc)
	bra.s L26cdc
L26cb0:
	movea.l %a4, %a2
	move.l 0x8(%a2), %d0
	move.l 0xc(%a2), %d1
	cmp.l %d1, %d0
	beq.s L26ccc
	tst.b 0x28(%a2)
	bne.s L26ccc
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..EnableControl(%pc)
L26ccc:
	movea.l %a4, %a2
	tst.b 0x29(%a2)
	beq.s L26cdc
	move.l %a2, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..UpdateBox(%pc)
L26cdc:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CControl..SetCtlValue:			| 0x26cea
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..GetControlInfo(%pc)
	movea.l %d0, %a4
	tst.l %d0
	bne.s L26d0e
	bra.s L26d7a
L26d0e:
	movea.l %a4, %a2
	move.l 0xc(%a2), %d0
	cmp.l %d3, %d0
	ble.s L26d20
	move.l 0xc(%a2), %d0
	move.l %d0, %d3
	bra.s L26d30
L26d20:
	movea.l %a4, %a2
	move.l 0x8(%a2), %d0
	cmp.l %d3, %d0
	bge.s L26d30
	move.l 0x8(%a2), %d0
	move.l %d0, %d3
L26d30:
	movea.l %a4, %a2
	move.l %d3, 0x10(%a2)
	tst.b 0x29(%a2)
	beq.s L26d7a
	movea.l %a4, %a2
	move.b 0x2a(%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.s L26d5e
	move.l %a2, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..DrawControl(%pc)
	bra.s L26d7a
L26d5e:
	movea.l %a4, %a2
	move.b 0x2a(%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #2,%d1
	and.l %d1, %d0
	moveq #2,%d1
	cmp.l %d1, %d0
	bne.s L26d7a
	move.l %a2, -(%a7)
	move.l %a3, -(%a7)
	jsr CControl..UpdateBox(%pc)
L26d7a:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CControl..GetCtlValue:			| 0x26d88
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr CControl..GetControlInfo(%pc)
	movea.l %d0, %a3
	tst.l %d0
	bne.s L26daa
	moveq #-1,%d0
	bra.s L26db0
L26daa:
	movea.l %a3, %a0
	move.l 0x10(%a0), %d0
L26db0:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
