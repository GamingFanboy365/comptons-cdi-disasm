RTRread:			| 0x2c56e
	link.w %a6, #0xfffc
	movem.l %d3-%d7/%a2-%a3, -(%a7)
	move.l 0x8(%a6), %d4
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d5
	move.l 0x14(%a6), %d6
	move.l 0x18(%a6), %d7
	move.l %d6, %d0
	beq.s L2c596
	cmpi.l #0xffffffff, %d4
	bne.s L2c59c
L2c596:
	moveq #0,%d0
	jmp L2c680(%pc)
L2c59c:
	moveq #0,%d0
	move.l %d0, -0x4(%a6)
L2c5a2:
	cmpi.l #0x20, -0x4(%a6)
	bcc.s L2c5c4
	lea.l G.00be(%a5), %a0
	move.l -0x4(%a6), %d0
	asl.l #0x2, %d0
	lea.l G.00a2(%a5), %a1
	move.l %a0, (%a1, %d0.w)
	addq.l #0x1, -0x4(%a6)
	bra.s L2c5a2
L2c5c4:
	clr.w %d0
	move.w %d0, G.0022(%a5)
	clr.w %d0
	move.w %d0, G.0020(%a5)
	moveq #1,%d0
	move.l %d0, G.001e(%a5)
	moveq #1,%d0
	move.l %d7, %d1
	asl.l %d1, %d0
	move.l %d0, G.001a(%a5)
	clr.w %d0
	move.w %d0, G.0016(%a5)
	lea.l G.00a2(%a5), %a2
	move.l %a2, G.0014(%a5)
	move.l %a2, G.0010(%a5)
	move.l %a2, G.000c(%a5)
	clr.b G.00be(%a5)
	clr.w %d0
	move.w %d0, G.00ba(%a5)
	moveq #0,%d0
	move.l %d0, G.00b8(%a5)
	move.l %a3, G.00b4(%a5)
	move.l %d5, %d3
	move.l %d3, G.00b0(%a5)
	moveq #0,%d0
	move.l %d0, G.00a6(%a5)
	moveq #0,%d0
	move.l %d0, G.0004(%a5)
	moveq #0,%d0
	move.l %d0, G.0008(%a5)
	pea.l G.0022(%a5)
	move.l %d4, -(%a7)
	jsr JT.ss_play(%a5)
	addq.w #0x8, %a7
	move.l %d3, %d0
	move.l %d6, %d1
	jsr JT.ULMULT(%a5)
	move.l %d0, %d6
L2c638:
	move.w G.0022(%a5), %d0
	ext.l %d0
	andi.l #0x8181, %d0
	beq.s L2c648
	bra.s L2c664
L2c648:
	move.l G.00a6(%a5), %d0
	cmp.l %d6, %d0
	blt.s L2c638
	moveq #0,%d0
	move.l %d0, G.001e(%a5)
L2c656:
	move.w G.0022(%a5), %d0
	ext.l %d0
	andi.l #0x8181, %d0
	beq.s L2c656
L2c664:
	move.w G.0022(%a5), %d0
	ext.l %d0
	andi.l #0x8000, %d0
	beq.s L2c67c
	pea.l G.00e0(%a5)	| "Miscelleanous: ss_play error"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L2c67c:
	move.l G.00a6(%a5), %d0
L2c680:
	movem.l (%a7)+, %d3-%d7/%a2-%a3
	unlk %a6
	rts

PtInRect:			| 0x2c688
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0xc(%a6), %a2
	move.w (%a2), %d0
	move.w 0x8(%a6), %d3
	cmp.w %d3, %d0
	bgt.s L2c6be
	move.w 0x4(%a2), %d0
	cmp.w %d3, %d0
	blt.s L2c6be
	move.w 0x2(%a2), %d0
	cmp.w 0xa(%a6), %d0
	bgt.s L2c6be
	move.w 0x6(%a2), %d0
	cmp.w 0xa(%a6), %d0
	blt.s L2c6be
	moveq #1,%d0
	bra.s L2c6c0
L2c6be:
	moveq #0,%d0
L2c6c0:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	rts

SetRect:			| 0x2c6c8
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	move.l 0x18(%a6), %d6
	movea.l %a3, %a2
	move.w %d4, 0x2(%a2)
	move.w %d6, 0x6(%a2)
	move.w %d5, 0x4(%a2)
	move.w %d3, (%a2)
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	rts

SectRect:			| 0x2c6fc
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a2
	move.w 0x4(%a2), %d0
	movea.l 0xc(%a6), %a3
	move.w (%a3), %d1
	cmp.w %d1, %d0
	blt.s L2c73a
	move.w (%a2), %d0
	move.w 0x4(%a3), %d1
	cmp.w %d1, %d0
	bgt.s L2c73a
	move.w 0x6(%a2), %d0
	move.w 0x2(%a3), %d1
	cmp.w %d1, %d0
	blt.s L2c73a
	move.w 0x2(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	ble.s L2c740
L2c73a:
	moveq #0,%d0
	jmp L2c7c4(%pc)
L2c740:
	move.l 0x10(%a6), %d0
	beq.s L2c7c2
	movea.l %a4, %a2
	move.w (%a2), %d3
	movea.l 0xc(%a6), %a3
	move.w (%a3), %d4
	cmp.w %d4, %d3
	ble.s L2c75a
	move.w %d3, %d0
	ext.l %d0
	bra.s L2c762
L2c75a:
	move.w %d4, %d0
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, %d0
L2c762:
	movea.l 0x10(%a6), %a0
	move.w %d0, (%a0)
	move.w 0x4(%a2), %d0
	move.w 0x4(%a3), %d1
	cmp.w %d1, %d0
	bge.s L2c77c
	move.w 0x4(%a2), %d0
	ext.l %d0
	bra.s L2c782
L2c77c:
	move.w 0x4(%a3), %d0
	ext.l %d0
L2c782:
	move.w %d0, 0x4(%a0)
	move.w 0x2(%a2), %d0
	move.w 0x2(%a3), %d1
	cmp.w %d1, %d0
	ble.s L2c79a
	move.w 0x2(%a2), %d0
	ext.l %d0
	bra.s L2c7a0
L2c79a:
	move.w 0x2(%a3), %d0
	ext.l %d0
L2c7a0:
	move.w %d0, 0x2(%a0)
	move.w 0x6(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	bge.s L2c7b8
	move.w 0x6(%a2), %d0
	ext.l %d0
	bra.s L2c7be
L2c7b8:
	move.w 0x6(%a3), %d0
	ext.l %d0
L2c7be:
	move.w %d0, 0x6(%a0)
L2c7c2:
	moveq #1,%d0
L2c7c4:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	rts

strchr:			| 0x2c7cc
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
L2c7dc:
	movea.l %a3, %a2
	tst.b (%a2)
	beq.s L2c7f0
	move.b (%a2), %d0
	ext.w %d0
	ext.l %d0
	cmp.l %d3, %d0
	beq.s L2c7f0
	addq.w #0x1, %a3
	bra.s L2c7dc
L2c7f0:
	movea.l %a3, %a0
	tst.b (%a0)
	bne.s L2c7fa
	moveq #0,%d0
	bra.s L2c7fc
L2c7fa:
	move.l %a3, %d0
L2c7fc:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	rts

GetTicks:			| 0x2c804
	moveq #0,%d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.l 0x54(%a0), %d0
	rts

WaitTicks:			| 0x2c810
	link.w %a6, #0x0
	movem.l %d3-%d4, -(%a7)
	move.l 0x8(%a6), %d3
	jsr GetTicks(%pc)
	add.l %d3, %d0
	move.l %d0, %d4
L2c824:
	jsr GetTicks(%pc)
	cmp.l %d4, %d0
	bge.s L2c82e
	bra.s L2c824
L2c82e:
	movem.l (%a7)+, %d3-%d4
	unlk %a6
	rts

OS9BlockMove:			| 0x2c836
	link.w %a6, #0xfff8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d5
	move.l %a2, %d0
	move.l %d0, %d7
	move.l %a3, %d1
	move.l %d1, -0x8(%a6)
	move.l %d5, %d0
	moveq #4,%d1
	jsr JT.LMODT(%a5)
	tst.l %d0
	bne.w L2c8e2
	move.l %d7, %d0
	moveq #2,%d1
	jsr JT.LMODT(%a5)
	tst.l %d0
	bne.s L2c8e2
	move.l -0x8(%a6), %d0
	moveq #2,%d1
	jsr JT.LMODT(%a5)
	tst.l %d0
	bne.s L2c8e2
	move.l %d5, %d0
	bpl.s L2c882
	addq.l #0x3, %d0
L2c882:
	asr.l #0x2, %d0
	move.l %d0, %d5
	move.l %a2, %d3
	movea.l %d3, %a4
	move.l %a3, %d4
	move.l %d4, -0x4(%a6)
	movea.l %d3, %a0
	movea.l %d4, %a1
	cmpa.l %a1, %a0
	bls.s L2c8b6
	moveq #0,%d0
	move.l %d0, %d6
L2c89c:
	move.l %d6, %d0
	cmp.l %d5, %d0
	bge.s L2c8e0
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l (%a0), %d0
	movea.l -0x4(%a6), %a0
	addq.l #0x4, -0x4(%a6)
	move.l %d0, (%a0)
	addq.l #0x1, %d6
	bra.s L2c89c
L2c8b6:
	move.l %d5, %d3
	move.l %d3, %d6
	asl.l #0x2, %d3
	adda.l %d3, %a4
	move.l %d5, %d0
	asl.l #0x2, %d0
	add.l %d0, -0x4(%a6)
L2c8c6:
	move.l %d6, %d0
	subq.l #0x1, %d6
	tst.l %d0
	ble.s L2c8e0
	subq.w #0x4, %a4
	movea.l %a4, %a0
	move.l (%a0), %d0
	subq.l #0x4, -0x4(%a6)
	movea.l -0x4(%a6), %a0
	move.l %d0, (%a0)
	bra.s L2c8c6
L2c8e0:
	bra.s L2c920
L2c8e2:
	movea.l %a2, %a0
	cmpa.l %a3, %a0
	bls.s L2c902
	moveq #0,%d0
	move.l %d0, %d6
L2c8ec:
	move.l %d6, %d0
	cmp.l %d5, %d0
	bge.s L2c920
	movea.l %a2, %a0
	addq.w #0x1, %a2
	move.b (%a0), %d0
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b %d0, (%a0)
	addq.l #0x1, %d6
	bra.s L2c8ec
L2c902:
	move.l %d5, %d3
	move.l %d3, %d6
	adda.l %d3, %a2
	adda.l %d3, %a3
L2c90a:
	move.l %d6, %d0
	subq.l #0x1, %d6
	tst.l %d0
	ble.s L2c920
	subq.w #0x1, %a2
	movea.l %a2, %a0
	move.b (%a0), %d0
	subq.w #0x1, %a3
	movea.l %a3, %a0
	move.b %d0, (%a0)
	bra.s L2c90a
L2c920:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	rts

stricmp:			| 0x2c928
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
L2c938:
	movea.l %a3, %a2
	move.b (%a2), %d3
	moveq #97,%d0
	cmp.b %d0, %d3
	blt.s L2c954
	moveq #122,%d0
	cmp.b %d0, %d3
	bgt.s L2c954
	move.b (%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #-32,%d1
	add.l %d1, %d0
	bra.s L2c95a
L2c954:
	move.b (%a2), %d0
	ext.w %d0
	ext.l %d0
L2c95a:
	movea.l %a4, %a2
	move.b (%a2), %d4
	moveq #97,%d1
	cmp.b %d1, %d4
	blt.s L2c976
	moveq #122,%d1
	cmp.b %d1, %d4
	bgt.s L2c976
	move.b (%a2), %d1
	ext.w %d1
	ext.l %d1
	moveq #-32,%d2
	add.l %d2, %d1
	bra.s L2c97c
L2c976:
	move.b (%a2), %d1
	ext.w %d1
	ext.l %d1
L2c97c:
	cmp.l %d1, %d0
	bne.s L2c98a
	tst.b %d3
	beq.s L2c98a
	addq.w #0x1, %a3
	addq.w #0x1, %a4
	bra.s L2c938
L2c98a:
	movea.l %a3, %a2
	move.b (%a2), %d3
	moveq #97,%d0
	cmp.b %d0, %d3
	blt.s L2c9a6
	moveq #122,%d0
	cmp.b %d0, %d3
	bgt.s L2c9a6
	move.b (%a2), %d0
	ext.w %d0
	ext.l %d0
	moveq #-32,%d1
	add.l %d1, %d0
	bra.s L2c9ac
L2c9a6:
	move.b (%a2), %d0
	ext.w %d0
	ext.l %d0
L2c9ac:
	movea.l %a4, %a2
	move.b (%a2), %d3
	moveq #97,%d1
	cmp.b %d1, %d3
	blt.s L2c9c8
	moveq #122,%d1
	cmp.b %d1, %d3
	bgt.s L2c9c8
	move.b (%a2), %d1
	ext.w %d1
	ext.l %d1
	moveq #-32,%d2
	add.l %d2, %d1
	bra.s L2c9ce
L2c9c8:
	move.b (%a2), %d1
	ext.w %d1
	ext.l %d1
L2c9ce:
	sub.l %d1, %d0
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	rts

OffsetRect:			| 0x2c9d8
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	movea.l %a3, %a2
	move.w (%a2), %d0
	add.w %d3, %d0
	move.w %d0, (%a2)
	move.w 0x4(%a2), %d0
	add.w %d3, %d0
	move.w %d0, 0x4(%a2)
	move.w 0x2(%a2), %d0
	add.w %d4, %d0
	move.w %d0, 0x2(%a2)
	move.w 0x6(%a2), %d0
	add.w %d4, %d0
	move.w %d0, 0x6(%a2)
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	rts

AddRect:			| 0x2ca1a
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	move.w (%a2), %d3
	movea.l 0xc(%a6), %a3
	move.w (%a3), %d4
	cmp.w %d4, %d3
	bge.s L2ca38
	move.w %d3, %d0
	ext.l %d0
	bra.s L2ca40
L2ca38:
	move.w %d4, %d0
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, %d0
L2ca40:
	movea.l 0x10(%a6), %a4
	move.w %d0, (%a4)
	move.w 0x4(%a2), %d0
	move.w 0x4(%a3), %d1
	cmp.w %d1, %d0
	ble.s L2ca5a
	move.w 0x4(%a2), %d0
	ext.l %d0
	bra.s L2ca60
L2ca5a:
	move.w 0x4(%a3), %d0
	ext.l %d0
L2ca60:
	move.w %d0, 0x4(%a4)
	move.w 0x2(%a2), %d0
	move.w 0x2(%a3), %d1
	cmp.w %d1, %d0
	bge.s L2ca78
	move.w 0x2(%a2), %d0
	ext.l %d0
	bra.s L2ca7e
L2ca78:
	move.w 0x2(%a3), %d0
	ext.l %d0
L2ca7e:
	move.w %d0, 0x2(%a4)
	move.w 0x6(%a2), %d0
	move.w 0x6(%a3), %d1
	cmp.w %d1, %d0
	ble.s L2ca96
	move.w 0x6(%a2), %d0
	ext.l %d0
	bra.s L2ca9c
L2ca96:
	move.w 0x6(%a3), %d0
	ext.l %d0
L2ca9c:
	move.w %d0, 0x6(%a4)
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	rts

OS9CharInStr:			| 0x2caa8
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2, -(%a7)
	move.l 0x8(%a6), %d3
	movea.l 0xc(%a6), %a2
	andi.l #0xff, %d3
L2cabe:
	movea.l %a2, %a0
	tst.b (%a0)
	beq.s L2cae0
	movea.l %a2, %a0
	addq.w #0x1, %a2
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, %d4
	move.l %d3, %d1
	cmp.l %d0, %d1
	bne.s L2cabe
	moveq #1,%d0
	bra.s L2cae2
L2cae0:
	moveq #0,%d0
L2cae2:
	movem.l (%a7)+, %d3-%d4/%a2
	unlk %a6
	rts

GetShort:			| 0x2caea
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a3
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b (%a0), %d1
	moveq #0,%d0
	move.b %d1, %d0
	move.l %d0, %d3
	asl.l #0x8, %d0
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b (%a0), %d2
	moveq #0,%d1
	move.b %d2, %d1
	add.l %d1, %d0
	move.l %d0, %d3
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	rts

StoreCommand:			| 0x2cb1c
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0x10(%a6), %a3
	addq.l #0x2, 0x14(%a6)
	movea.l %a2, %a0
	addq.w #0x1, %a2
	clr.b (%a0)
	movea.l %a2, %a0
	addq.w #0x1, %a2
	move.b 0xf(%a6), (%a0)
	move.l 0x14(%a6), %d0
	asr.l #0x8, %d0
	movea.l %a2, %a0
	addq.w #0x1, %a2
	move.b %d0, (%a0)
	movea.l %a2, %a0
	addq.w #0x1, %a2
	move.b 0x17(%a6), (%a0)
	subq.l #0x2, 0x14(%a6)
	moveq #0,%d0
	move.l %d0, %d3
L2cb5a:
	move.l %d3, %d0
	cmp.l 0x14(%a6), %d0
	bge.s L2cb72
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b (%a0), %d0
	movea.l %a2, %a0
	addq.w #0x1, %a2
	move.b %d0, (%a0)
	addq.l #0x1, %d3
	bra.s L2cb5a
L2cb72:
	move.l %a2, %d0
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	rts

SetPtr:			| 0x2cb7c
	link.w %a6, #0x0
	move.w 0xa(%a6), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.l %d0, -(%a7)
	move.w 0x8(%a6), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.pt_pos(%a5)
	unlk %a6
	rts

ReduceText:			| 0x2cba0
	link.w %a6, #0xff00
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0x10(%a6), %d3
	move.l %a4, -(%a7)
	pea.l -0x100(%a6)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	move.l G.3afc(%a5), -(%a7)
	pea.l -0x100(%a6)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	move.l %d0, %d4
	cmp.l %d3, %d0
	ble.s L2cc34
	move.l G.3afc(%a5), -(%a7)
	pea.l G.00c2(%a5)	| "..."
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	move.l %d0, %d7
	moveq #0,%d0
	move.l %d0, %d5
	move.l %d0, %d6
L2cbe6:
	move.l %d6, %d0
	lea.l -0x100(%a6), %a2
	lea.l (%a2, %d0.w), %a3
	tst.b (%a3)
	beq.s L2cc40
	move.l G.3afc(%a5), -(%a7)
	move.b (%a3), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr JT.GCharWidth(%a5)
	addq.w #0x8, %a7
	add.l %d0, %d5
	move.l %d5, %d0
	add.l %d7, %d0
	cmp.l %d3, %d0
	blt.s L2cc30
	clr.b (%a3)
	pea.l G.00c2(%a5)	| "..."
	pea.l -0x100(%a6)
	jsr JT.strcat(%a5)
	addq.w #0x8, %a7
	pea.l -0x100(%a6)
	move.l 0xc(%a6), -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	bra.s L2cc40
L2cc30:
	addq.l #0x1, %d6
	bra.s L2cbe6
L2cc34:
	move.l %a4, -(%a7)
	move.l 0xc(%a6), -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
L2cc40:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	rts

CreateRL7View:			| 0x2cc48
	link.w %a6, #0x0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l 0x14(%a6), %d6
	move.l 0x18(%a6), %d7
	movea.l 0x1c(%a6), %a4
	move.l %a3, %d0
	bne.s L2cc70
	moveq #-1,%d0
	bra.s L2cccc
L2cc70:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x1a(%a2)
	move.w %d5, 0x1c(%a2)
	clr.w %d0
	move.w %d0, 0x1e(%a2)
	clr.w %d0
	move.w %d0, 0x20(%a2)
	move.l %a4, -(%a7)
	move.l %d6, -(%a7)
	move.l %d7, -(%a7)
	move.l %d5, -(%a7)
	move.l %d4, -(%a7)
	move.l %a2, -(%a7)
	jsr SetUpRL7Grafport(%pc)
	lea.l 0x18(%a7), %a7
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L2cca6
	moveq #-1,%d0
	bra.s L2cccc
L2cca6:
	move.l 0x20(%a6), %d0
	bne.s L2ccb0
	moveq #-1,%d0
	bra.s L2cccc
L2ccb0:
	move.l 0x20(%a6), %d3
	movea.l %a3, %a2
	move.l %d3, 0x22(%a2)
	move.l %d5, %d0
	asl.l #0x2, %d0
	add.l %d3, %d0
	move.l %d0, 0x26(%a2)
	move.l %a2, -(%a7)
	jsr InitRl7View(%pc)
	addq.w #0x4, %a7
L2cccc:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	rts

DuplicateRL7View:			| 0x2ccd4
	link.w %a6, #0xfff8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
	moveq #42,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
	movea.l %a3, %a0
	move.w 0xa(%a0), %d0
	move.w %d0, %d5
	move.l %a4, %d3
	move.l %d3, (%a0)
	move.l 0x14(%a6), %d4
	move.l %d4, 0x22(%a0)
	move.w %d0, %d1
	ext.l %d1
	asl.l #0x2, %d1
	add.l %d4, %d1
	move.l %d1, 0x26(%a0)
	move.w %d0, %d1
	ext.l %d1
	lsl.l #0x2, %d1
	move.l %d1, -(%a7)
	move.l 0x26(%a0), -(%a7)
	movea.l %a2, %a1
	move.l 0x26(%a1), -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
	movea.l %d3, %a0
	movea.l %a2, %a1
	suba.l (%a1), %a0
	move.l %a0, %d7
	move.l 0x22(%a1), %d0
	move.l %d0, -0x8(%a6)
	movea.l %a3, %a0
	move.l 0x22(%a0), %d0
	move.l %d0, -0x4(%a6)
	clr.w %d0
	move.w %d0, %d6
L2cd50:
	move.w %d6, %d0
	cmp.w %d5, %d0
	bge.s L2cd70
	movea.l -0x8(%a6), %a0
	move.l (%a0), %d0
	add.l %d7, %d0
	movea.l -0x4(%a6), %a0
	move.l %d0, (%a0)
	addq.w #0x1, %d6
	addq.l #0x4, -0x4(%a6)
	addq.l #0x4, -0x8(%a6)
	bra.s L2cd50
L2cd70:
	moveq #0,%d0
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	rts

SetUpRL7Grafport:			| 0x2cd7a
	link.w %a6, #0x0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d5
	move.l 0x10(%a6), %d6
	move.l 0x18(%a6), %d7
	movea.l 0x1c(%a6), %a4
	move.l %a3, %d0
	bne.s L2cd9e
	moveq #-1,%d0
	bra.s L2ce04
L2cd9e:
	move.w %d5, %d3
	movea.l %a3, %a2
	move.w %d3, 0x8(%a2)
	move.w %d6, %d4
	move.w %d4, 0xa(%a2)
	move.b 0x17(%a6), 0x17(%a2)
	move.b #0x7, 0x18(%a2)
	move.b #0x8, 0x16(%a2)
	move.b 0x16(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d5, %d1
	jsr JT.ULMULT(%a5)
	asr.l #0x3, %d0
	move.w %d0, 0xc(%a2)
	move.w 0xc(%a2), %d0
	ext.l %d0
	move.l %d6, %d1
	jsr JT.ULMULT(%a5)
	move.l %d0, 0x4(%a2)
	clr.w %d0
	move.w %d0, 0xe(%a2)
	clr.w %d0
	move.w %d0, 0x10(%a2)
	move.w %d3, 0x12(%a2)
	move.w %d4, 0x14(%a2)
	move.l %a4, %d0
	bne.s L2cdfe
	moveq #-1,%d0
	bra.s L2ce04
L2cdfe:
	movea.l %a3, %a0
	move.l %a4, (%a0)
	moveq #0,%d0
L2ce04:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	rts

InitRl7View:			| 0x2ce0c
	link.w %a6, #0xfff4
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.l (%a2), %d0
	movea.l %d0, %a4
	move.l 0x4(%a2), %d0
	move.l %d0, %d5
	move.l 0x22(%a2), %d0
	move.l %d0, -0x8(%a6)
	move.l 0x26(%a2), %d0
	move.l %d0, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, %d4
L2ce38:
	movea.l %a3, %a0
	move.w 0xa(%a0), %d0
	ext.l %d0
	cmp.l %d4, %d0
	ble.s L2ceb4
	move.l %d4, %d3
	asl.l #0x2, %d3
	add.l -0x8(%a6), %d3
	movea.l %d3, %a0
	move.l %a4, (%a0)
	moveq #1,%d0
	movea.l -0xc(%a6), %a2
	move.w %d0, (%a2)
	move.l %d4, %d0
	asl.l #0x2, %d0
	add.l -0x8(%a6), %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	addq.l #0x1, %d0
	move.l %d0, -0x4(%a6)
	movea.l %d0, %a0
	move.b (%a0), %d0
	move.b %d0, 0x2(%a2)
	addq.l #0x4, -0xc(%a6)
L2ce76:
	movea.l %a4, %a2
	move.b (%a2), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0x80, %d0
	beq.s L2ce96
	move.b 0x1(%a2), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	beq.s L2ceae
L2ce96:
	movea.l %a4, %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0x80, %d0
	beq.s L2ceaa
	addq.w #0x2, %a4
	bra.s L2ce76
L2ceaa:
	addq.w #0x1, %a4
	bra.s L2ce76
L2ceae:
	addq.w #0x2, %a4
	addq.l #0x1, %d4
	bra.s L2ce38
L2ceb4:
	movea.l %a3, %a0
	move.w 0xa(%a0), %d0
	ext.l %d0
	subq.l #0x1, %d0
	cmp.l %d4, %d0
	ble.s L2cec6
	moveq #-1,%d0
	bra.s L2ced6
L2cec6:
	moveq #-1,%d0
	movea.l %a3, %a2
	move.w %d0, 0x1e(%a2)
	moveq #-1,%d0
	move.w %d0, 0x20(%a2)
	moveq #0,%d0
L2ced6:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	rts

DisplayRL7View:			| 0x2cede
	link.w %a6, #0x0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	move.l 0x18(%a6), %d6
	movea.l %a3, %a2
	move.w 0xa(%a2), %d0
	ext.l %d0
	cmp.l %d4, %d0
	bge.s L2cf0e
	move.w 0xa(%a2), %d0
	ext.l %d0
	move.l %d0, %d4
L2cf0e:
	movea.l %a3, %a2
	move.w 0x8(%a2), %d0
	ext.l %d0
	cmp.l %d3, %d0
	bge.s L2cf22
	move.w 0x8(%a2), %d0
	ext.l %d0
	move.l %d0, %d3
L2cf22:
	move.l %d5, %d0
	add.l %d4, %d0
	movea.l %a3, %a2
	move.w 0xa(%a2), %d1
	ext.l %d1
	cmp.l %d1, %d0
	ble.s L2cf3c
	move.w 0xa(%a2), %d0
	ext.l %d0
	sub.l %d4, %d0
	move.l %d0, %d5
L2cf3c:
	movea.l %a3, %a0
	tst.b 0x17(%a0)
	bne.s L2cf4c
	lea.l G.1c82(%a5), %a0
	movea.l %a0, %a4
	bra.s L2cf52
L2cf4c:
	lea.l G.29a2(%a5), %a0
	movea.l %a0, %a4
L2cf52:
	move.l %a4, -(%a7)
	move.l %d5, -(%a7)
	clr.l -(%a7)
	move.l %d4, -(%a7)
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.ScrollRL7View(%a5)
	lea.l 0x18(%a7), %a7
	move.l %d6, %d0
	beq.s L2cf7a
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L2cfac
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L2cfec
	bra.w L2d02c
L2cf7a:
	clr.l -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l %d5, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	clr.l -(%a7)
	movea.l %a3, %a0
	move.b 0x17(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr LctObj..WriteBlock(%pc)
	bra.w L2d02c
L2cfac:
	clr.l -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l %d5, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	clr.l -(%a7)
	movea.l %a3, %a2
	move.b 0x17(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr LctObj..WriteBlock(%pc)
	move.b 0x17(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr CVideo..SwitchOneLct(%pc)
L2cfec:
	clr.l -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l %d5, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	clr.l -(%a7)
	movea.l %a3, %a2
	move.b 0x17(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr LctObj..WriteBlock(%pc)
	move.b 0x17(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr CVideo..SwitchOneLct(%pc)
L2d02c:
	moveq #0,%d0
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	rts
