main:			| 0x19776
	link.w %a6, #0xffe8
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	jsr JT.GetStackAddr(%a5)
	move.l %d0, G.35c8(%a5)
	moveq #0,%d0
	move.l %d0, G.35cc(%a5)
	move.l #0x4e20, G.35d0(%a5)
	jsr InitHardware(%pc)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L197ac
	jsr ReleaseHardware(%pc)
	moveq #1,%d0
	move.l %d0, -(%a7)
	jsr JT.exit(%a5)
	addq.w #0x4, %a7
L197ac:
	move.l #0x9470, -(%a7)
	jsr JT.malloc(%a5)
	addq.w #0x4, %a7
	move.l %d0, G.3630(%a5)
	move.l %d0, G.362c(%a5)
	tst.l %d0
	bne.s L197ce
	jsr ReleaseHardware(%pc)
	moveq #-1,%d0
	jmp L198ea(%pc)
L197ce:
	movea.l G.3630(%a5), %a3
	moveq #0,%d0
	move.l %d0, %d4
L197d6:
	cmpi.l #0x9470, %d4
	bge.s L197e8
	movea.l %a3, %a0
	addq.w #0x1, %a3
	clr.b (%a0)
	addq.l #0x1, %d4
	bra.s L197d6
L197e8:
	move.l #0x454, -(%a7)
	jsr __nw(%pc)
	movea.l %d0, %a4
	tst.l %d0
	beq.s L1982a
	move.l %d0, -0x10(%a6)
	move.l %d0, -0xc(%a6)
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a2, (%a0)
	lea.l VT.CApplication(%a5), %a0
	movea.l -0xc(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CME(%a5), %a0
	movea.l -0x10(%a6), %a1
	move.l %a0, (%a1)
L1982a:
	move.l %a4, %d0
	move.l %d0, G.34c4(%a5)
	movea.l G.022a(%a5), %a0
	move.b #0x1, 0x59(%a0)
	move.l G.3638(%a5), -(%a7)
	move.l #0x53f10, -(%a7)
	move.l #0x3ff70, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x4(%a0), %a0
	jsr (%a0)
	move.w #0xf0, %d3
	movea.l G.022a(%a5), %a0
	move.w %d3, 0x5c(%a0)
	move.l #0xf0, -(%a7)
	move.l #0x180, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_pos(%a5)
	lea.l 0xc(%a7), %a7
	move.l #0xf0, -(%a7)
	move.l #0x180, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.pt_pos(%a5)
	lea.l 0xc(%a7), %a7
	moveq #30,%d0
	move.w %d0, -0x18(%a6)
	moveq #30,%d0
	move.w %d0, -0x16(%a6)
	move.w #0x162, -0x14(%a6)
	movea.l G.022a(%a5), %a0
	move.w 0x5c(%a0), %d0
	cmp.w %d3, %d0
	bne.s L198bc
	move.w #0xd2, -0x12(%a6)
	bra.s L198c2
L198bc:
	move.w #0xfa, -0x12(%a6)
L198c2:
	pea.l -0x18(%a6)
	jsr JT.ConstrainRect(%a5)
	addq.w #0x4, %a7
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x18(%a0), %a0
	jsr (%a0)
	jsr ReleaseHardware(%pc)
	clr.l -(%a7)
	jsr Exit(%pc)
	addq.w #0x4, %a7
	moveq #0,%d0
L198ea:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	rts

PanicExit:			| 0x198f2
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l %a2, -(%a7)
	pea.l G.3610(%a5)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	move.l %a2, %d0
	beq.s L1991a
	move.l #0x3e8, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..ErrorMessage(%a5)
L1991a:
	jsr ReleaseHardware(%pc)
	clr.l -(%a7)
	jsr Exit(%pc)
	addq.w #0x4, %a7
	movea.l (%a7)+, %a2
	unlk %a6
	rts

Exit:			| 0x1992c
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2, -(%a7)
	move.l 0x8(%a6), %d4
	moveq #0,%d0
	move.l %d0, %d5
L1993c:
	move.l %d5, %d3
	moveq #32,%d0
	cmp.l %d0, %d3
	bge.s L19996
	move.l %d3, %d0
	mulu.w #0x24, %d3
	swap %d0
	mulu.w #0x24, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l G.2e64(%a5), %a2
	moveq #10,%d0
	adda.l %d0, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l 0x20(%a0), %d0
	ble.s L19992
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x24, %d0
	swap %d1
	mulu.w #0x24, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l G.2e64(%a5), %a0
	moveq #10,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l 0x20(%a0), -(%a7)
	jsr JT.close(%a5)
	addq.w #0x4, %a7
L19992:
	addq.l #0x1, %d5
	bra.s L1993c
L19996:
	move.l %d4, -(%a7)
	jsr JT.exit(%a5)
	addq.w #0x4, %a7
	movem.l (%a7)+, %d3-%d5/%a2
	unlk %a6
	rts

__nw:			| 0x199a6
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	move.l 0x8(%a6), %d3
	movea.l G.3630(%a5), %a2
	move.l %d3, %d0
	add.l %d0, G.3630(%a5)
	move.l %d3, %d0
	add.l %d0, G.3634(%a5)
	cmpi.l #0x9470, G.3634(%a5)
	ble.s L199d6
	pea.l G.3628(%a5)	| "*** class overflow ***\015"
	jsr PanicExit(%pc)
	addq.w #0x4, %a7
L199d6:
	move.l %a2, %d0
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

__dl:			| 0x199e4
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

PlayPimaBumper:			| 0x199f8
	link.w %a6, #0xffe4
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	move.l 0x8(%a6), %d3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l 0x14(%a6), %d6
	move.l 0x18(%a6), %d7
	moveq #0,%d0
	move.l %d0, -0xc(%a6)
	jsr JT.GetTicks(%a5)
	move.l %d0, -0x8(%a6)
	move.l #0x81, -(%a7)
	clr.l -(%a7)
	pea.l G.34b4(%a5)	| "cdi_bumper"
	jsr JT.modcload(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %d0, %a3
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L19a44
	moveq #-1,%d0
	jmp L19b20(%pc)
L19a44:
	clr.l -(%a7)
	pea.l G.34a8(%a5)	| "cdi_bumpdata"
	jsr JT.modlink(%a5)
	addq.w #0x8, %a7
	movea.l %d0, %a4
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L19a5e
	moveq #-1,%d0
	jmp L19b20(%pc)
L19a5e:
	movea.l %a4, %a2
	move.l 0x30(%a2), %d0
	add.l %a2, %d0
	move.l %d0, -0x1c(%a6)
	movea.l %d0, %a0
	move.l %d3, (%a0)
	move.l %d4, 0x4(%a0)
	move.l %d5, 0x8(%a0)
	move.l %d6, 0xc(%a0)
	move.l 0x1c(%a6), 0x10(%a0)
	cmpi.l #0x118, %d7
	beq.s L19a8c
	moveq #0,%d1
	bra.s L19a8e
L19a8c:
	moveq #1,%d1
L19a8e:
	move.l %d1, %d1
	move.l %d1, 0x14(%a0)
	moveq #0,%d1
	move.l %d1, 0x18(%a0)
	moveq #0,%d1
	move.l %d1, 0x1c(%a0)
	moveq #0,%d1
	move.l %d1, 0x20(%a0)
	moveq #0,%d1
	move.l %d1, 0x24(%a0)
	clr.b 0x28(%a0)
	clr.b 0x29(%a0)
	clr.b 0x2a(%a0)
	clr.b 0x2b(%a0)
	moveq #4,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.49b8(%a5), -(%a7)
	pea.l G.34c0(%a5)
	move.l G.34c0(%a5), -(%a7)
	pea.l JT.os9forkc(%a5)
	jsr JT.os9exec(%a5)
	lea.l 0x1c(%a7), %a7
	tst.l %d0
	bgt.s L19ae4
	moveq #-1,%d0
	bra.s L19b20
L19ae4:
	pea.l -0x18(%a6)
	jsr JT.wait(%a5)
	addq.w #0x4, %a7
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L19af8
	moveq #-1,%d0
	bra.s L19b20
L19af8:
	movea.l -0x1c(%a6), %a0
	move.l 0x34(%a0), %d0
	move.l %d0, -0xc(%a6)
	move.l %a3, -(%a7)
	jsr JT.munlink(%a5)
	addq.w #0x4, %a7
	move.l %a4, -(%a7)
	jsr JT.munlink(%a5)
	addq.w #0x4, %a7
	jsr JT.GetTicks(%a5)
	move.l %d0, -0x4(%a6)
	move.l -0xc(%a6), %d0
L19b20:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	rts

InitHardware:			| 0x19b28
	link.w %a6, #0xff7c
	movem.l %d3/%a2, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	jsr JT.csd_devname(%a5)
	addq.w #0x8, %a7
	movea.l %d0, %a2
	tst.l %d0
	beq.s L19b5a
	moveq #3,%d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	jsr JT.open(%a5)
	addq.w #0x8, %a7
	move.l %d0, G.022e(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L19b60
L19b5a:
	moveq #-1,%d0
	jmp L19c5a(%pc)
L19b60:
	move.l %a2, -(%a7)
	jsr JT.free(%a5)
	addq.w #0x4, %a7
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	jsr JT.csd_devname(%a5)
	addq.w #0x8, %a7
	movea.l %d0, %a2
	tst.l %d0
	beq.s L19b92
	moveq #3,%d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	jsr JT.open(%a5)
	addq.w #0x8, %a7
	move.l %d0, G.0232(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L19b98
L19b92:
	moveq #-1,%d0
	jmp L19c5a(%pc)
L19b98:
	move.l %a2, -(%a7)
	jsr JT.free(%a5)
	addq.w #0x4, %a7
	pea.l -0x84(%a6)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_creat(%a5)
	lea.l 0x10(%a7), %a7
	move.l %d0, G.0236(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L19bc8
	moveq #0,%d0
	jmp L19c5a(%pc)
L19bc8:
	move.l -0x84(%a6), -(%a7)
	jsr JT.free(%a5)
	addq.w #0x4, %a7
	move.l #0x800080, -(%a7)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sc_atten(%a5)
	addq.w #0x8, %a7
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_org(%a5)
	lea.l 0xc(%a7), %a7
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.pt_org(%a5)
	lea.l 0xc(%a7), %a7
	move.l #0xf0, -(%a7)
	move.l #0x180, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_pos(%a5)
	lea.l 0xc(%a7), %a7
	move.l #0xf0, -(%a7)
	move.l #0x180, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.pt_pos(%a5)
	lea.l 0xc(%a7), %a7
	move.l G.0242(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.ss_slink(%a5)
	addq.w #0x8, %a7
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L19c4a
	moveq #-1,%d0
	bra.s L19c5a
L19c4a:
	pea.l G.023e(%a5)	| "COMPTON"
	pea.l G.35c4(%a5)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	moveq #0,%d0
L19c5a:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	rts

ReleaseHardware:			| 0x19c62
	rts

InitPrepareName:			| 0x19c64
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x10(%a6), %a2
	move.l %a2, G.349a(%a5)
	move.b 0xf(%a6), G.3496(%a5)
	move.b 0xb(%a6), G.3495(%a5)
	clr.b G.3494(%a5)
	clr.b G.3493(%a5)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

WebsterName:			| 0x19c92
	link.w %a6, #0x0
	move.b 0xb(%a6), G.3493(%a5)
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

Roman:			| 0x19ca4
	link.w %a6, #0xfffc
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	moveq #0,%d0
	move.l %d0, %d3
	clr.b -0x4(%a6)
L19cbc:
	movea.l %a4, %a0
	move.b (%a0), %d0
	moveq #73,%d1
	cmp.b %d1, %d0
	bne.s L19cca
	addq.l #0x1, %d3
	bra.s L19ce8
L19cca:
	movea.l %a4, %a0
	move.b (%a0), %d0
	moveq #86,%d1
	cmp.b %d1, %d0
	bne.s L19cd8
	addq.l #0x5, %d3
	bra.s L19ce8
L19cd8:
	movea.l %a4, %a0
	move.b (%a0), %d0
	moveq #88,%d1
	cmp.b %d1, %d0
	bne.s L19d08
	addi.l #0xa, %d3
L19ce8:
	movea.l %a4, %a0
	move.b (%a0), %d0
	moveq #73,%d1
	cmp.b %d1, %d0
	beq.s L19cfc
	cmpi.b #0x49, -0x4(%a6)
	bne.s L19cfc
	subq.l #0x2, %d3
L19cfc:
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	move.b %d0, -0x4(%a6)
	bra.s L19cbc
L19d08:
	move.l %d3, %d0
	beq.s L19d28
	movea.l %a4, %a2
	tst.b (%a2)
	beq.s L19d2c
	move.b (%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l G.345e(%a5)	| " ,:"
	jsr JT.strchr(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L19d2c
L19d28:
	moveq #0,%d0
	bra.s L19d56
L19d2c:
	move.l %a3, %d0
	beq.s L19d54
	move.l %d3, %d0
	moveq #10,%d1
	jsr JT.LDIVT(%a5)
	moveq #48,%d1
	add.b %d1, %d0
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b %d0, (%a0)
	move.l %d3, %d0
	moveq #10,%d1
	jsr JT.LMODT(%a5)
	moveq #48,%d1
	add.b %d1, %d0
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b %d0, (%a0)
L19d54:
	move.l %a4, %d0
L19d56:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

PrepareName:			| 0x19d62
	link.w %a6, #0xffec
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	moveq #1,%d0
	move.l %d0, %d4
	move.l %a3, -0x4(%a6)
	movea.l %a4, %a0
	move.b (%a0), %d0
	moveq #50,%d1
	cmp.b %d1, %d0
	bgt.s L19df6
	move.b G.3493(%a5), %d0
	beq.s L19daa
	pea.l G.345a(%a5)	| "1080"
	move.l %a4, -(%a7)
	jsr JT.strcmp(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L19daa
	pea.l G.3454(%a5)	| "TENEIGHTY"
	move.l %a3, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	jmp L1a04c(%pc)
L19daa:
	move.b G.3496(%a5), %d0
	beq.s L19dd0
	pea.l G.344a(%a5)	| "1984"
	move.l %a4, -(%a7)
	jsr JT.strcmp(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L19dd0
	pea.l G.3444(%a5)	| "NINETEENEIGHTYFOUR"
	move.l %a3, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	jmp L1a04c(%pc)
L19dd0:
	move.b G.3496(%a5), %d0
	beq.s L19df6
	pea.l G.3430(%a5)	| "2001"
	move.l %a4, -(%a7)
	jsr JT.strcmp(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L19df6
	pea.l G.342a(%a5)	| "TWOTHOUSANDONE"
	move.l %a3, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	jmp L1a04c(%pc)
L19df6:
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.w L19ff2
	move.l -0xc(%a6), %d0
	asl.l #0x1, %d0
	add.l G.349a(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -0x14(%a6)
	cmpi.l #0xff, %d0
	ble.s L19e58
	move.l -0x14(%a6), %d0
	asr.l #0x8, %d0
	move.l %d0, -0x10(%a6)
	lea.l G.4620(%a5), %a0
	move.b (%a0, %d0.w), %d0
	ext.w %d0
	ext.l %d0
	moveq #2,%d1
	and.l %d1, %d0
	beq.s L19e50
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b -0xd(%a6), (%a0)
L19e50:
	andi.l #0xff, -0x14(%a6)
L19e58:
	move.l -0x14(%a6), %d0
	lea.l G.4620(%a5), %a0
	move.b (%a0, %d0.w), %d0
	ext.w %d0
	ext.l %d0
	moveq #2,%d1
	and.l %d1, %d0
	beq.s L19e7a
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b -0x11(%a6), (%a0)
	bra.w L19df6
L19e7a:
	move.l -0xc(%a6), %d3
	moveq #44,%d0
	cmp.l %d0, %d3
	beq.s L19e8a
	moveq #58,%d0
	cmp.l %d0, %d3
	bne.s L19e9e
L19e8a:
	move.b G.3494(%a5), %d0
	beq.w L19ff2
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b -0x9(%a6), (%a0)
	bra.w L19df6
L19e9e:
	move.l -0x14(%a6), %d0
	lea.l G.4620(%a5), %a0
	move.b (%a0, %d0.w), %d0
	ext.w %d0
	ext.l %d0
	moveq #8,%d1
	and.l %d1, %d0
	beq.s L19f2c
	move.b G.3496(%a5), %d0
	beq.s L19ed4
	move.l -0x14(%a6), %d0
	moveq #-48,%d1
	add.l %d1, %d0
	lea.l G.3492(%a5), %a0	| "ZUDTQCSSHN"
	move.b (%a0, %d0.w), %d0
	movea.l %a3, %a0
	addq.w #0x1, %a3
	move.b %d0, (%a0)
	bra.w L19df6
L19ed4:
	move.b G.3493(%a5), %d0
	beq.w L19df6
	cmpi.l #0x31, -0x14(%a6)
	bne.s L19f04
	pea.l G.341a(%a5)	| "812"
	move.l %a4, -(%a7)
	jsr JT.strcmp(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L19f04
	pea.l G.3416(%a5)	| "EIGHTEENTWELVE"
	move.l %a3, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	bra.s L19f1e
L19f04:
	move.l -0x14(%a6), %d0
	moveq #-48,%d1
	add.l %d1, %d0
	asl.l #0x2, %d0
	lea.l G.3486(%a5), %a0
	move.l (%a0, %d0.w), -(%a7)
	move.l %a3, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
L19f1e:
	move.l %a3, -(%a7)
	jsr JT.strlen(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a3
	bra.w L19df6
L19f2c:
	cmpi.l #0x5b, -0xc(%a6)
	bne.s L19f5a
	move.l %d4, %d0
	beq.s L19f5a
	moveq #93,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.strchr(%a5)
	addq.w #0x8, %a7
	move.l %d0, -0x8(%a6)
	tst.l %d0
	beq.w L19ff2
	movea.l %d0, %a0
	addq.w #0x1, %a0
	movea.l %a0, %a4
	bra.w L19df6
L19f5a:
	cmpi.l #0x28, -0xc(%a6)
	bne.s L19f8c
	move.l %d4, %d0
	beq.s L19f8c
	move.b G.3493(%a5), %d0
	bne.s L19f8c
	moveq #41,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.strchr(%a5)
	addq.w #0x8, %a7
	move.l %d0, -0x8(%a6)
	tst.l %d0
	beq.s L19ff2
	movea.l %d0, %a0
	addq.w #0x1, %a0
	movea.l %a0, %a4
	bra.w L19df6
L19f8c:
	cmpi.l #0x26, -0xc(%a6)
	bne.s L19fae
	move.b G.3493(%a5), %d0
	beq.s L19fae
	pea.l G.3406(%a5)	| "AND"
	move.l %a3, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	addq.w #0x3, %a3
	bra.w L19df6
L19fae:
	cmpi.l #0x20, -0xc(%a6)
	bne.w L19df6
	move.b G.3494(%a5), %d0
	bne.s L19fce
	move.l %a4, -(%a7)
	clr.l -(%a7)
	jsr Roman(%pc)
	tst.l %d0
	beq.s L19fce
	bra.s L19ff2
L19fce:
	move.b G.3494(%a5), %d0
	beq.w L19df6
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr Roman(%pc)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	beq.w L19df6
	addq.w #0x2, %a3
	movea.l -0x8(%a6), %a4
	bra.w L19df6
L19ff2:
	movea.l %a3, %a0
	clr.b (%a0)
	movea.l -0x4(%a6), %a2
	move.b (%a2), %d0
	moveq #77,%d1
	cmp.b %d1, %d0
	bne.s L1a04c
	move.b 0x1(%a2), %d0
	moveq #67,%d1
	cmp.b %d1, %d0
	bne.s L1a04c
	tst.b 0x2(%a2)
	beq.s L1a04c
	move.b G.3495(%a5), %d0
	beq.s L1a04c
	move.b G.3493(%a5), %d0
	bne.s L1a04c
	move.l -0x4(%a6), -(%a7)
	jsr JT.strlen(%a5)
	addq.w #0x4, %a7
	move.l %d0, -(%a7)
	movea.l -0x4(%a6), %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	movea.l -0x4(%a6), %a0
	addq.w #0x1, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l -0x4(%a6), %a0
	move.b #0x41, 0x1(%a0)
L1a04c:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

NearChar:			| 0x1a058
	link.w %a6, #0x0
	movem.l %d3-%d6, -(%a7)
	move.l 0x8(%a6), %d4
	move.l #0xff, %d3
	and.l %d3, %d4
	move.l %d4, %d0
	asl.l #0x1, %d0
	add.l G.349a(%a5), %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, %d5
	cmp.l %d3, %d0
	ble.s L1a0a0
	move.l %d5, %d0
	asr.l #0x8, %d0
	move.l %d0, %d6
	lea.l G.4620(%a5), %a0
	move.b (%a0, %d0.w), %d1
	ext.w %d1
	ext.l %d1
	moveq #2,%d2
	and.l %d2, %d1
	beq.s L1a09a
	move.l %d0, %d5
L1a09a:
	andi.l #0xff, %d5
L1a0a0:
	move.l %d5, %d0
	movem.l (%a7)+, %d3-%d6
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
