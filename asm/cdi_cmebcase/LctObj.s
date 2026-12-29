LctObj..Create:			| 0x2ac7c
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0x10(%a6), %d4
	movea.l %a3, %a2
	move.w %d4, 0x1a(%a2)
	move.b 0x17(%a6), 0x18(%a2)
	clr.b 0x19(%a2)
	move.b 0xf(%a6), 0x1e(%a2)
	move.l G.29aa(%a5), %d0
	beq.s L2acbc
	moveq #0,%d0
	move.l %d0, G.29aa(%a5)
	jsr LctInitGlobals(%pc)
	tst.l %d0
	beq.s L2acbc
	moveq #-1,%d0
	jmp L2ae62(%pc)
L2acbc:
	lea.l G.1c82(%a5), %a0
	movea.l %a3, %a2
	move.l %a0, 0xc(%a2)
	lea.l G.29a2(%a5), %a0
	move.l %a0, 0x10(%a2)
	moveq #0,%d0
	move.l %d0, %d6
L2acd2:
	cmpi.l #0x2, %d6
	bge.s L2ad34
	move.l 0xc(%a6), -(%a7)
	move.l %d4, %d0
	moveq #1,%d1
	sub.l 0xc(%a6), %d1
	asl.l %d1, %d0
	addq.l #0x2, %d0
	move.l %d0, -(%a7)
	move.l 0x14(%a6), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_crlct(%a5)
	lea.l 0x10(%a7), %a7
	move.l %d0, %d5
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L2ad0a
	moveq #-1,%d0
	jmp L2ae62(%pc)
L2ad0a:
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l %d4, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %d5, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_nop(%a5)
	lea.l 0x18(%a7), %a7
	move.l %d6, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l %d5, (%a0)
	addq.l #0x1, %d6
	bra.s L2acd2
L2ad34:
	move.b G.2e41(%a5), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x8, %d0
	addi.l #0x78000400, %d0
	move.b G.2e4d(%a5), %d1
	ext.w %d1
	ext.l %d1
	add.l %d1, %d0
	movea.l %a3, %a2
	move.l %d0, 0x20(%a2)
	move.l 0x14(%a6), %d3
	asl.l #0x2, %d3
	lea.l G.29b2(%a5), %a0
	move.l (%a0, %d3.w), %d0
	ori.l #0x40000000, %d0
	move.l %d0, 0x14(%a2)
	move.l 0x14(%a6), %d0
	bne.s L2ad7e
	movea.l %a3, %a0
	move.l #0xc0042020, 0x24(%a0)
	bra.s L2ad86
L2ad7e:
	moveq #-1,%d0
	movea.l %a3, %a0
	move.l %d0, 0x24(%a0)
L2ad86:
	cmpi.l #0x118, %d4
	bne.w L2ae58
	movea.l G.022a(%a5), %a0
	move.b 0x59(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.w L2ae58
	moveq #0,%d0
	move.l %d0, %d6
L2ada4:
	move.l %d6, %d3
	moveq #20,%d0
	cmp.l %d0, %d3
	bge.s L2adc0
	asl.l #0x2, %d3
	movea.l %a3, %a0
	add.l 0xc(%a0), %d3
	movea.l %d3, %a0
	move.l #0xc0002020, (%a0)
	addq.l #0x1, %d6
	bra.s L2ada4
L2adc0:
	movea.l %a3, %a2
	move.l 0xc(%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #20,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l 0x4(%a2), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_pwrlct(%a5)
	lea.l 0x1c(%a7), %a7
	move.l 0xc(%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #20,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l #0x104, -(%a7)
	move.l 0x4(%a2), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_pwrlct(%a5)
	lea.l 0x1c(%a7), %a7
	move.l 0xc(%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #20,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l 0x8(%a2), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_pwrlct(%a5)
	lea.l 0x1c(%a7), %a7
	move.l 0xc(%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #20,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l #0x104, -(%a7)
	move.l 0x8(%a2), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_pwrlct(%a5)
	lea.l 0x1c(%a7), %a7
	moveq #20,%d0
	move.w %d0, 0x1c(%a2)
	move.w #0xf0, 0x1a(%a2)
	bra.s L2ae60
L2ae58:
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0x1c(%a0)
L2ae60:
	moveq #0,%d0
L2ae62:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

LctObj..Dispose:			| 0x2ae70
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.l 0x4(%a2), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_dllct(%a5)
	addq.w #0x8, %a7
	move.l 0x8(%a2), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_dllct(%a5)
	addq.w #0x8, %a7
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

LctObj..WriteBuff:			| 0x2aea6
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	movea.l %a3, %a0
	tst.b 0x18(%a0)
	bne.s L2aee0
	clr.l -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	move.w 0x1a(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #6,%d0
	move.l %d0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr LctObj..WriteBlock(%pc)
	bra.s L2af00
L2aee0:
	clr.l -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	move.w 0x1a(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	move.l 0x10(%a2), -(%a7)
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr LctObj..WriteBlock(%pc)
L2af00:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

LctObj..InsertGrafport:			| 0x2af0c
	link.w %a6, #0xfff0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	move.l 0x18(%a6), %d6
	move.l 0x1c(%a6), %d7
	movea.l 0x20(%a6), %a4
	movea.l %a3, %a0
	move.l 0xc(%a0), %d0
	move.l %d0, -0x10(%a6)
	movea.l %a4, %a2
	move.w 0x10(%a2), %d0
	ext.l %d0
	move.l %d0, -0x8(%a6)
	move.l %d6, %d0
	move.l -0x8(%a6), %d1
	jsr JT.ULMULT(%a5)
	add.l 0x4(%a2), %d0
	movea.l %d0, %a0
	adda.l %d7, %a0
	move.l %a0, -0x4(%a6)
	moveq #0,%d0
	move.l %d0, -0xc(%a6)
L2af62:
	move.l -0xc(%a6), %d0
	cmp.l %d4, %d0
	bge.s L2af92
	move.l -0x4(%a6), %d0
	andi.l #0xffffff, %d0
	addi.l #0x40000000, %d0
	movea.l -0x10(%a6), %a0
	addq.l #0x4, -0x10(%a6)
	move.l %d0, (%a0)
	move.l -0x8(%a6), %d0
	add.l %d0, -0x4(%a6)
	addq.l #0x1, -0xc(%a6)
	bra.s L2af62
L2af92:
	cmpi.l #0x2, %d3
	bne.s L2afb8
	move.l %d5, -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l %d4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	move.l 0xc(%a2), -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr LctObj..WriteBlock(%pc)
	moveq #1,%d0
	move.l %d0, %d3
L2afb8:
	move.l %d5, -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l %d4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	move.l 0xc(%a2), -(%a7)
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr LctObj..WriteBlock(%pc)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x1c(%a7), %a7
	jmp (%a0)

LctObj..WriteBlock:			| 0x2afe0
	link.w %a6, #0x0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	movea.l 0x10(%a6), %a4
	move.l 0x14(%a6), %d4
	move.l 0x18(%a6), %d5
	move.l 0x1c(%a6), %d6
	move.l 0x20(%a6), %d7
	movea.l %a3, %a2
	tst.b 0x1e(%a2)
	bne.s L2b06a
	move.l %a4, -(%a7)
	move.l %d4, -(%a7)
	move.l %d5, -(%a7)
	move.l %d6, -(%a7)
	moveq #1,%d0
	move.b 0x1e(%a2), %d1
	ext.w %d1
	ext.l %d1
	asl.l %d1, %d0
	move.w 0x1c(%a2), %d1
	ext.l %d1
	add.l %d7, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %d3, %d0
	beq.s L2b044
	move.b 0x19(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	addq.w #0x4, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	bra.s L2b05a
L2b044:
	move.b 0x19(%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	addq.w #0x4, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
L2b05a:
	move.l %d0, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_pwrlct(%a5)
	lea.l 0x1c(%a7), %a7
	bra.s L2b0c8
L2b06a:
	move.l %a4, -(%a7)
	move.l %d4, -(%a7)
	move.l %d5, -(%a7)
	move.l %d6, -(%a7)
	moveq #1,%d0
	movea.l %a3, %a2
	move.b 0x1e(%a2), %d1
	ext.w %d1
	ext.l %d1
	asl.l %d1, %d0
	move.w 0x1c(%a2), %d1
	ext.l %d1
	add.l %d7, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %d3, %d0
	beq.s L2b0a4
	move.b 0x19(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	addq.w #0x4, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	bra.s L2b0ba
L2b0a4:
	move.b 0x19(%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	addq.w #0x4, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
L2b0ba:
	move.l %d0, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_wrlct(%a5)
	lea.l 0x1c(%a7), %a7
L2b0c8:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x1c(%a7), %a7
	jmp (%a0)
