CKeyboard..IKeyboard:			| 0x1fd0a
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	movea.l 0x10(%a6), %a4
	move.l 0x24(%a6), -(%a7)
	move.l 0x18(%a6), -(%a7)
	move.l 0x20(%a6), -(%a7)
	move.l 0x1c(%a6), -(%a7)
	move.l %a4, -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr CScrollList..IScrollList(%pc)
	moveq #8,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	lea.l 0x5fe(%a2), %a2
	move.l %a2, -(%a7)
	move.l 0x14(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a3, %a0
	clr.b 0x4d6(%a0)
	moveq #-1,%d0
	move.w %d0, 0x5e6(%a0)
	moveq #0,%d0
	move.l %d0, 0x606(%a0)
	moveq #0,%d0
	move.l %d0, 0x60e(%a0)
	moveq #0,%d0
	move.l %d0, 0x616(%a0)
	moveq #30,%d0
	move.l %d0, 0x60a(%a0)
	move.w (%a2), %d0
	ext.l %d0
	addq.l #0x2, %d0
	move.l %d0, 0x612(%a0)
	moveq #8,%d0
	move.w %d0, 0x5f4(%a0)
	move.w #0x3e9, 0x5f0(%a0)
	move.w %d3, 0x5f2(%a0)
	moveq #18,%d0
	move.w %d0, 0x5ea(%a0)
	moveq #18,%d0
	move.w %d0, 0x5ec(%a0)
	moveq #32,%d0
	move.w %d0, 0x5ee(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr CText..SetHiliteMode(%pc)
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x20(%a7), %a7
	jmp (%a0)

CKeyboard..StartKeyboard:			| 0x1fdb8
	link.w %a6, #0xfffc
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x101, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x4(%a6)
	tst.l %d0
	beq.s L1fe0e
	movea.l %a4, %a2
	lea.l 0x5ee(%a2), %a2
	move.w (%a2), %d0
	movea.l -0x4(%a6), %a3
	move.w %d0, (%a3)
	move.w (%a2), %d0
	sub.w %d0, 0x2(%a3)
	movea.l %a4, %a0
	movea.l 0x10(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
L1fe0e:
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	moveq #13,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l %a4, -(%a7)
	jsr CScrollList..StartList(%pc)
	movea.l %a4, %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x600(%a0), %d0
	ext.l %d0
	addq.l #0x2, %d0
	move.l %d0, -(%a7)
	movea.l %a0, %a2
	lea.l 0x5fe(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	addq.l #0x2, %d0
	move.l %d0, -(%a7)
	movea.l %a0, %a3
	lea.l 0x4d6(%a3), %a3
	move.l %a3, -(%a7)
	move.l G.3afc(%a5), -(%a7)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	move.l G.3afc(%a5), -(%a7)
	move.l %a3, -(%a7)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	move.w (%a2), %d1
	ext.l %d1
	addq.l #0x2, %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	move.l %d0, 0x612(%a0)
	moveq #0,%d0
	move.l %d0, %d4
L1fe92:
	move.l %d4, %d3
	moveq #28,%d0
	cmp.l %d0, %d3
	bge.s L1fea8
	move.l %d3, -(%a7)
	clr.l -(%a7)
	move.l %a4, -(%a7)
	jsr CKeyboard..DrawKey(%pc)
	addq.l #0x1, %d4
	bra.s L1fe92
L1fea8:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CKeyboard..DoCommand:			| 0x1feb4
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	moveq #13,%d1
	cmp.l %d1, %d0
	beq.s L1fece
	bra.s L1ff0a
L1fece:
	movea.l %a3, %a2
	move.w 0x2c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	lea.l 0x5fe(%a2), %a2
	move.l %a2, -(%a7)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a3, %a0
	clr.b 0x4d6(%a0)
	move.l %a0, -(%a7)
	movea.l (%a0), %a1
	movea.l 0x3c(%a1), %a1
	jsr (%a1)
	move.w (%a2), %d0
	ext.l %d0
	addq.l #0x2, %d0
	movea.l %a3, %a0
	move.l %d0, 0x612(%a0)
	bra.s L1ff12
L1ff0a:
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr CScrollList..DoCommand(%pc)
L1ff12:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CKeyboard..CursorCaret:			| 0x1ff1e
	link.w %a6, #0xfff0
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	jsr JT.GetTicks(%a5)
	move.l %d0, %d5
	movea.l %a3, %a2
	move.l 0x606(%a2), %d1
	add.l 0x60a(%a2), %d1
	cmp.l %d0, %d1
	ble.s L1ff42
	jmp L1ffee(%pc)
L1ff42:
	movea.l %a3, %a2
	move.l %d5, 0x606(%a2)
	move.l 0x60e(%a2), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L1ff56
	jmp L1ffee(%pc)
L1ff56:
	movea.l %a3, %a0
	tst.l 0x60e(%a0)
	beq.s L1ff64
	moveq #0,%d0
	move.l %d0, %d4
	bra.s L1ff68
L1ff64:
	moveq #1,%d0
	move.l %d0, %d4
L1ff68:
	movea.l %a3, %a2
	lea.l 0x60e(%a2), %a2
	move.l (%a2), %d0
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, (%a2)
	movea.l %a3, %a0
	move.w 0x600(%a0), %d3
	ext.l %d3
	moveq #15,%d0
	move.l %d3, -0x8(%a6)
	add.l %d0, %d3
	move.l %d3, -(%a7)
	move.l 0x612(%a0), %d3
	moveq #10,%d0
	move.l %d3, -0x4(%a6)
	add.l %d0, %d3
	move.l %d3, -(%a7)
	move.l -0x8(%a6), %d0
	addq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), %d0
	addq.l #0x2, %d0
	move.l %d0, -(%a7)
	pea.l -0x10(%a6)
	jsr JT.SetRect(%a5)
	lea.l 0x14(%a7), %a7
	move.l %d4, %d0
	beq.s L1ffd4
	movea.l %a3, %a0
	move.w 0x2c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x10(%a6)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L1ffee
L1ffd4:
	movea.l %a3, %a2
	move.w 0x5f4(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x10(%a6)
	move.l 0x10(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
L1ffee:
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CKeyboard..HideCaret:			| 0x1fffa
	link.w %a6, #0xfff0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	tst.l 0x60e(%a0)
	beq.s L20010
	bra.s L2006a
L20010:
	movea.l %a3, %a2
	move.w 0x600(%a2), %d3
	ext.l %d3
	moveq #15,%d0
	move.l %d3, -0x8(%a6)
	add.l %d0, %d3
	move.l %d3, -(%a7)
	move.l 0x612(%a2), %d3
	moveq #10,%d0
	move.l %d3, -0x4(%a6)
	add.l %d0, %d3
	move.l %d3, -(%a7)
	move.l -0x8(%a6), %d0
	addq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), %d0
	addq.l #0x2, %d0
	move.l %d0, -(%a7)
	pea.l -0x10(%a6)
	jsr JT.SetRect(%a5)
	lea.l 0x14(%a7), %a7
	move.w 0x2c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x10(%a6)
	move.l 0x10(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	moveq #1,%d0
	move.l %d0, 0x60e(%a2)
L2006a:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CKeyboard..DoIdle:			| 0x20076
	link.w %a6, #0xffec
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l %a3, -(%a7)
	jsr CScrollList..DoIdle(%pc)
	move.l %a3, -(%a7)
	jsr CKeyboard..CursorCaret(%pc)
	pea.l -0x4(%a6)
	jsr JT.GetPtr(%a5)
	addq.w #0x4, %a7
	moveq #0,%d0
	move.l %d0, %d3
L2009c:
	cmpi.l #0x1c, %d3
	bge.s L20110
	move.l %d3, -(%a7)
	pea.l -0x14(%a6)
	pea.l -0xc(%a6)
	move.l %a3, -(%a7)
	jsr CKeyboard..GetKeyRect(%pc)
	pea.l -0xc(%a6)
	move.l -0x4(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.s L2010c
	movea.l %a3, %a0
	move.w 0x5e6(%a0), %d0
	ext.l %d0
	cmp.l %d3, %d0
	bne.s L200d4
	bra.s L20110
L200d4:
	movea.l %a3, %a0
	move.w 0x5e6(%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	beq.s L200f8
	movea.l %a3, %a2
	lea.l 0x5e6(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr CKeyboard..DrawKey(%pc)
	moveq #-1,%d0
	move.w %d0, (%a2)
L200f8:
	move.l %d3, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CKeyboard..DrawKey(%pc)
	movea.l %a3, %a0
	move.w %d3, 0x5e6(%a0)
	bra.s L20110
L2010c:
	addq.l #0x1, %d3
	bra.s L2009c
L20110:
	cmpi.l #0x1c, %d3
	bne.s L2013c
	movea.l %a3, %a0
	move.w 0x5e6(%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	beq.s L2013c
	movea.l %a3, %a2
	lea.l 0x5e6(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr CKeyboard..DrawKey(%pc)
	moveq #-1,%d0
	move.w %d0, (%a2)
L2013c:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CKeyboard..DrawKey:			| 0x20148
	link.w %a6, #0xfff0
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	movea.l %a3, %a2
	move.w 0x5f2(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..UseSegment(%a5)
	move.w 0x5f0(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreatePort(%a5)
	move.l %d4, -(%a7)
	pea.l -0x10(%a6)
	pea.l -0x8(%a6)
	move.l %a2, -(%a7)
	jsr CKeyboard..GetKeyRect(%pc)
	lea.l 0x5ec(%a2), %a2
	move.w (%a2), %d0
	muls.w %d3, %d0
	move.w %d0, -0xe(%a6)
	move.w (%a2), %d1
	add.w %d0, %d1
	move.w %d1, -0xa(%a6)
	movea.l %a3, %a0
	move.w 0x5ee(%a0), %d0
	ble.s L201d6
	clr.l -(%a7)
	move.w -0x6(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x8(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x10(%a6)
	move.l 0x10(%a0), -(%a7)
	movea.l G.2f38(%a5), %a0
	move.l 0x31c(%a0), -(%a7)
	jsr JT.GpCopyTr(%a5)
	lea.l 0x18(%a7), %a7
	bra.s L20200
L201d6:
	move.w -0x6(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x8(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x10(%a6)
	movea.l %a3, %a0
	move.l 0x10(%a0), -(%a7)
	movea.l G.2f38(%a5), %a0
	move.l 0x31c(%a0), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
L20200:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CKeyboard..KeyPressed:			| 0x2020e
	link.w %a6, #0xfff4
	movem.l %d3/%a2-%a4, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr CKeyboard..HideCaret(%pc)
	cmpi.l #0x8, 0xc(%a6)
	bne.w L202c2
	movea.l 0x8(%a6), %a0
	tst.b 0x4d6(%a0)
	bne.s L20238
	jmp L2039a(%pc)
L20238:
	moveq #0,%d0
	move.l %d0, %d3
L2023c:
	movea.l 0x8(%a6), %a0
	lea.l 0x4d6(%a0), %a0
	adda.l %d3, %a0
	tst.b (%a0)
	beq.s L2024e
	addq.l #0x1, %d3
	bra.s L2023c
L2024e:
	subq.l #0x1, %d3
	movea.l 0x8(%a6), %a2
	lea.l 0x612(%a2), %a2
	move.l (%a2), %d0
	move.w %d0, -0x8(%a6)
	move.l (%a2), %d0
	movea.l %d0, %a4
	move.l G.3afc(%a5), -(%a7)
	movea.l 0x8(%a6), %a3
	lea.l 0x4d6(%a3), %a3
	adda.l %d3, %a3
	move.b (%a3), %d1
	ext.w %d1
	ext.l %d1
	move.l %d1, -(%a7)
	jsr JT.GCharWidth(%a5)
	addq.w #0x8, %a7
	move.w %d0, %d1
	move.l %a4, %d0
	sub.w %d1, %d0
	move.w %d0, -0xc(%a6)
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, (%a2)
	movea.l 0x8(%a6), %a0
	move.w 0x600(%a0), %d0
	addq.w #0x1, %d0
	move.w %d0, -0xa(%a6)
	move.w 0x604(%a0), %d0
	move.w %d0, -0x6(%a6)
	move.w 0x2c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0xc(%a6)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	clr.b (%a3)
	bra.w L2038a
L202c2:
	moveq #0,%d0
	move.l %d0, %d3
L202c6:
	movea.l 0x8(%a6), %a0
	lea.l 0x4d6(%a0), %a0
	adda.l %d3, %a0
	tst.b (%a0)
	beq.s L202d8
	addq.l #0x1, %d3
	bra.s L202c6
L202d8:
	cmpi.l #0xf, %d3
	blt.s L202e4
	jmp L2039a(%pc)
L202e4:
	move.l G.3afc(%a5), -(%a7)
	movea.l 0x8(%a6), %a2
	lea.l 0x4d6(%a2), %a2
	move.l %a2, -(%a7)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	movea.l %d0, %a2
	move.l G.3afc(%a5), -(%a7)
	move.l 0xc(%a6), -(%a7)
	jsr JT.GCharWidth(%a5)
	addq.w #0x8, %a7
	move.l %d0, %d1
	move.l %a2, %d0
	add.l %d1, %d0
	moveq #10,%d1
	add.l %d1, %d0
	movea.l 0x8(%a6), %a0
	move.w 0x602(%a0), %d1
	ext.l %d1
	move.w 0x5fe(%a0), %d2
	ext.l %d2
	sub.l %d2, %d1
	cmp.l %d1, %d0
	ble.s L2032a
	bra.s L2039a
L2032a:
	movea.l 0x8(%a6), %a2
	lea.l 0x4d6(%a2), %a2
	move.l %d3, %d0
	addq.l #0x1, %d3
	move.l %a2, -0x4(%a6)
	adda.l %d0, %a2
	move.b 0xf(%a6), (%a2)
	movea.l -0x4(%a6), %a0
	adda.l %d3, %a0
	clr.b (%a0)
	movea.l 0x8(%a6), %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x600(%a0), %d0
	ext.l %d0
	addq.l #0x2, %d0
	move.l %d0, -(%a7)
	movea.l %a0, %a2
	lea.l 0x612(%a2), %a2
	move.l (%a2), -(%a7)
	move.l 0xc(%a6), -(%a7)
	move.l G.3afc(%a5), -(%a7)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GDrawChar(%a5)
	lea.l 0x18(%a7), %a7
	move.l G.3afc(%a5), -(%a7)
	move.l 0xc(%a6), -(%a7)
	jsr JT.GCharWidth(%a5)
	addq.w #0x8, %a7
	add.l %d0, (%a2)
L2038a:
	move.l 0x8(%a6), -(%a7)
	movea.l 0x8(%a6), %a0
	movea.l (%a0), %a0
	movea.l 0x3c(%a0), %a0
	jsr (%a0)
L2039a:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CKeyboard..CloseKeyboard:			| 0x203a6
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	moveq #3,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	move.l %a2, -(%a7)
	jsr CScrollList..CloseList(%pc)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CKeyboard..DisplayMatching:			| 0x203cc
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CKeyboard..DoClick:			| 0x203e0
	link.w %a6, #0xffd8
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x10(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L20402
	jmp L2053a(%pc)
L20402:
	moveq #0,%d0
	move.l %d0, %d4
L20406:
	cmpi.l #0x1c, %d4
	bge.w L20524
	move.l %d4, -(%a7)
	pea.l -0x14(%a6)
	pea.l -0xc(%a6)
	move.l %a3, -(%a7)
	jsr CKeyboard..GetKeyRect(%pc)
	pea.l -0xc(%a6)
	move.l 0x14(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.w L2051e
	movea.l %a3, %a0
	move.w 0x5e6(%a0), %d0
	ext.l %d0
	cmp.l %d4, %d0
	beq.s L20458
	movea.l %a3, %a2
	lea.l 0x5e6(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr CKeyboard..DrawKey(%pc)
	moveq #-1,%d0
	move.w %d0, (%a2)
L20458:
	move.l %d4, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CKeyboard..DrawKey(%pc)
	moveq #1,%d0
	move.l %d0, %d5
L20468:
	pea.l -0x28(%a6)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	jsr JT.GetEvent(%a5)
	addq.w #0x8, %a7
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L204d6
	pea.l -0x4(%a6)
	jsr JT.GetPtr(%a5)
	addq.w #0x4, %a7
	move.l %d5, %d0
	beq.s L204ae
	pea.l -0xc(%a6)
	move.l -0x4(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L204ae
	moveq #0,%d0
	move.l %d0, %d5
	move.l %d4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CKeyboard..DrawKey(%pc)
	bra.s L20468
L204ae:
	move.l %d5, %d0
	bne.s L20468
	pea.l -0xc(%a6)
	move.l -0x4(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.s L20468
	moveq #1,%d0
	move.l %d0, %d5
	move.l %d4, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CKeyboard..DrawKey(%pc)
	bra.s L20468
L204d6:
	move.l %d5, %d0
	bne.s L204e6
	move.l %d4, -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr CKeyboard..DrawKey(%pc)
	bra.s L20524
L204e6:
	move.l %d4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CKeyboard..DrawKey(%pc)
	cmpi.l #0x1a, %d4
	bne.s L20500
	moveq #8,%d0
	move.l %d0, %d4
	bra.s L20514
L20500:
	cmpi.l #0x1b, %d4
	bne.s L2050e
	moveq #32,%d0
	move.l %d0, %d4
	bra.s L20514
L2050e:
	addi.l #0x41, %d4
L20514:
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr CKeyboard..KeyPressed(%pc)
	bra.s L20524
L2051e:
	addq.l #0x1, %d4
	bra.w L20406
L20524:
	cmpi.l #0x1c, %d4
	bne.s L2053a
	move.l 0x14(%a6), -(%a7)
	move.l %d3, -(%a7)
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr CScrollList..DoClick(%pc)
L2053a:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CKeyboard..GetKeyRect:			| 0x20548
	link.w %a6, #0xfff8
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x14(%a6), %d4
	movea.l %a3, %a2
	lea.l 0x5ea(%a2), %a2
	move.w (%a2), %d0
	muls.w %d4, %d0
	move.w %d0, -0x8(%a6)
	move.w (%a2), %d1
	add.w %d0, %d1
	move.w %d1, -0x4(%a6)
	clr.w %d0
	move.w %d0, -0x6(%a6)
	movea.l %a3, %a0
	move.w 0x5ec(%a0), %d1
	add.w %d0, %d1
	move.w %d1, -0x2(%a6)
	cmpi.l #0xe, %d4
	bge.s L205b6
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x15, %d0
	swap %d1
	mulu.w #0x15, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	moveq #47,%d1
	add.l %d1, %d0
	move.l %d0, %d5
	movea.l %a3, %a0
	move.l 0x61a(%a0), %d0
	moveq #50,%d1
	add.l %d1, %d0
	move.l %d0, %d6
	bra.w L20646
L205b6:
	move.l %d4, %d3
	moveq #14,%d0
	cmp.l %d0, %d3
	blt.s L205f0
	moveq #26,%d0
	cmp.l %d0, %d3
	bge.s L205f0
	move.l %d4, %d0
	moveq #-14,%d1
	add.l %d1, %d0
	move.l %d0, %d1
	mulu.w #0x15, %d0
	swap %d1
	mulu.w #0x15, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	moveq #34,%d1
	add.l %d1, %d0
	move.l %d0, %d5
	movea.l %a3, %a0
	move.l 0x61a(%a0), %d0
	moveq #71,%d1
	add.l %d1, %d0
	move.l %d0, %d6
	bra.s L20646
L205f0:
	cmpi.l #0x1a, %d4
	bne.s L2061c
	move.l #0x11e, %d5
	movea.l %a3, %a0
	move.l 0x61a(%a0), %d0
	moveq #71,%d1
	add.l %d1, %d0
	move.l %d0, %d6
	move.w #0x1d4, %d0
	move.w %d0, -0x8(%a6)
	moveq #31,%d1
	add.w %d1, %d0
	move.w %d0, -0x4(%a6)
	bra.s L20646
L2061c:
	cmpi.l #0x1b, %d4
	bne.s L20646
	move.l #0x140, %d5
	movea.l %a3, %a0
	move.l 0x61a(%a0), %d0
	moveq #71,%d1
	add.l %d1, %d0
	move.l %d0, %d6
	move.w #0x1f3, %d0
	move.w %d0, -0x8(%a6)
	moveq #31,%d1
	add.w %d1, %d0
	move.w %d0, -0x4(%a6)
L20646:
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l 0x10(%a6), -(%a7)
	pea.l -0x8(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a4, %a2
	move.w %d5, (%a2)
	move.w %d6, 0x2(%a2)
	movea.l 0x10(%a6), %a0
	move.w 0x4(%a0), %d0
	sub.w (%a0), %d0
	add.w (%a2), %d0
	move.w %d0, 0x4(%a2)
	move.w 0x6(%a0), %d0
	sub.w 0x2(%a0), %d0
	add.w 0x2(%a2), %d0
	move.w %d0, 0x6(%a2)
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CKeyboard..ReadBlock:			| 0x20690
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	movem.l (%a7)+, %d3-%d4/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CKeyboard..ListSelection:			| 0x206b2
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0x10(%a6), %a3
	move.l 0x14(%a6), %d3
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)
