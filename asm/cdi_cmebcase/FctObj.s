FctObj..Create:			| 0x2a4fe
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.b G.29b8(%a5), %d0
	beq.s L2a53c
	clr.b G.29b8(%a5)
	moveq #0,%d0
	move.l %d0, %d6
L2a520:
	move.l %d6, %d3
	cmpi.l #0x104, %d3
	bge.s L2a53c
	asl.l #0x2, %d3
	lea.l G.2dc8(%a5), %a0
	move.l #0x10000000, (%a0, %d3.w)
	addq.l #0x1, %d6
	bra.s L2a520
L2a53c:
	movea.l %a3, %a2
	move.b 0x1b(%a6), 0xc(%a2)
	move.b 0x17(%a6), 0xd(%a2)
	lea.l G.2dc8(%a5), %a0
	move.l %a0, 0x8(%a2)
	move.l %d5, %d0
	bne.s L2a568
	move.l 0x18(%a6), %d0
	beq.s L2a560
	moveq #20,%d0
	bra.s L2a566
L2a560:
	move.l #0x122, %d0
L2a566:
	move.l %d0, %d5
L2a568:
	move.l 0x14(%a6), -(%a7)
	move.l %d5, -(%a7)
	move.l 0x18(%a6), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_crfct(%a5)
	lea.l 0x10(%a7), %a7
	movea.l %a3, %a0
	move.l %d0, 0x4(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L2a58e
	moveq #-1,%d0
	bra.s L2a59a
L2a58e:
	move.l %d4, %d0
	beq.s L2a598
	move.l %a3, -(%a7)
	jsr FctObj..SetToDefault(%pc)
L2a598:
	moveq #0,%d0
L2a59a:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

FctObj..SetToDefault:			| 0x2a5a8
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	clr.l -(%a7)
	movea.l %a3, %a2
	tst.b 0xc(%a2)
	beq.s L2a5c2
	moveq #36,%d0
	bra.s L2a5c4
L2a5c2:
	moveq #80,%d0
L2a5c4:
	lsr.l #0x2, %d0
	move.l %d0, -(%a7)
	tst.b 0xc(%a2)
	beq.s L2a5d4
	lea.l G.2dec(%a5), %a0
	bra.s L2a5d8
L2a5d4:
	lea.l G.2e3c(%a5), %a0
L2a5d8:
	move.l %a0, -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..WriteBlock(%pc)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..SetTransCol(%pc)
	clr.l -(%a7)
	moveq #68,%d0
	move.l %d0, -(%a7)
	moveq #124,%d0
	move.l %d0, -(%a7)
	move.l #0xc8, -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..SetClutEntry(%pc)
	move.l #0x80, -(%a7)
	moveq #68,%d0
	move.l %d0, -(%a7)
	moveq #124,%d0
	move.l %d0, -(%a7)
	move.l #0xc8, -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..SetClutEntry(%pc)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

FctObj..Dispose:			| 0x2a628
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	move.l 0x4(%a0), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_dlfct(%a5)
	addq.w #0x8, %a7
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

FctObj..LinkLct:			| 0x2a64c
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	clr.l -(%a7)
	movea.l %a4, %a2
	move.b 0x19(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	addq.w #0x4, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	movea.l %a3, %a0
	move.l 0x4(%a0), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_flnk(%a5)
	lea.l 0x10(%a7), %a7
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

FctObj..SwitchLct:			| 0x2a690
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	movea.l %a4, %a2
	move.b 0x19(%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	move.b %d0, 0x19(%a2)
	clr.l -(%a7)
	move.b 0x19(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	addq.w #0x4, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	movea.l %a3, %a0
	move.l 0x4(%a0), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_flnk(%a5)
	lea.l 0x10(%a7), %a7
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

FctObj..SetPlte:			| 0x2a6e4
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	move.l 0x10(%a6), %d5
	movea.l 0xc(%a6), %a0
	move.w (%a0), %d3
	bcs.s L2a6fe
	cmpi.w #0x100, %d3
	bls.s L2a704
L2a6fe:
	moveq #-1,%d0
	jmp L2a876(%pc)
L2a704:
	movea.l 0xc(%a6), %a2
	move.w 0x2(%a2), %d0
	bcs.s L2a718
	move.w 0x2(%a2), %d0
	cmpi.w #0x100, %d0
	bls.s L2a71e
L2a718:
	moveq #-1,%d0
	jmp L2a876(%pc)
L2a71e:
	movea.l 0xc(%a6), %a0
	move.w (%a0), %d1
	moveq #0,%d0
	move.w %d1, %d0
	move.l %d0, %d6
L2a72a:
	movea.l 0xc(%a6), %a2
	move.w 0x2(%a2), %d1
	moveq #0,%d0
	move.w %d1, %d0
	move.w (%a2), %d2
	moveq #0,%d1
	move.w %d2, %d1
	add.l %d1, %d0
	cmp.l %d6, %d0
	ble.w L2a85e
	move.l %d6, %d3
	bpl.s L2a74e
	addi.l #0x3f, %d3
L2a74e:
	asr.l #0x6, %d3
	move.l %d5, %d4
	asl.l #0x1, %d4
	add.l %d4, %d3
	addi.l #0xc3000000, %d3
	move.l %d5, %d0
	asl.l #0x7, %d0
	add.l %d6, %d0
	bpl.s L2a76a
	addi.l #0x3f, %d0
L2a76a:
	asr.l #0x6, %d0
	move.l %d0, %d1
	mulu.w #0x104, %d0
	swap %d1
	mulu.w #0x104, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0x8(%a6), %a2
	add.l 0x8(%a2), %d0
	movea.l %d0, %a0
	move.l %d3, (%a0)
	movea.l 0xc(%a6), %a3
	addq.w #0x4, %a3
	move.l %d6, %d1
	move.l %d1, %d2
	mulu.w #0x3, %d1
	swap %d2
	mulu.w #0x3, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	addq.l #0x1, %d1
	adda.l %d1, %a3
	move.b (%a3), %d1
	moveq #0,%d0
	move.b %d1, %d0
	asl.l #0x8, %d0
	movea.l %d0, %a4
	move.l %d6, %d2
	move.l %d2, %d3
	mulu.w #0x3, %d2
	swap %d3
	mulu.w #0x3, %d3
	swap %d3
	clr.w %d3
	add.l %d3, %d2
	movea.l 0xc(%a6), %a0
	addq.w #0x4, %a0
	add.l %a0, %d2
	movea.l %d2, %a0
	move.b (%a0), %d2
	moveq #0,%d1
	move.b %d2, %d1
	moveq #16,%d2
	asl.l %d2, %d1
	movea.l %d1, %a3
	move.l %d6, %d0
	moveq #64,%d1
	jsr JT.LMODT(%a5)
	moveq #24,%d2
	asl.l %d2, %d0
	ori.l #0x80000000, %d0
	move.l %a3, %d1
	or.l %d0, %d1
	move.l %a4, %d0
	or.l %d1, %d0
	movea.l 0xc(%a6), %a0
	addq.w #0x4, %a0
	move.l %d6, %d2
	move.l %d2, %d3
	mulu.w #0x3, %d2
	swap %d3
	mulu.w #0x3, %d3
	swap %d3
	clr.w %d3
	add.l %d3, %d2
	addq.l #0x2, %d2
	adda.l %d2, %a0
	move.b (%a0), %d2
	moveq #0,%d1
	move.b %d2, %d1
	or.l %d1, %d0
	movea.l %d0, %a3
	move.l %d6, %d0
	moveq #64,%d1
	jsr JT.LMODT(%a5)
	move.l %d5, %d1
	asl.l #0x7, %d1
	add.l %d6, %d1
	bpl.s L2a834
	addi.l #0x3f, %d1
L2a834:
	asr.l #0x6, %d1
	move.l %d1, %d2
	mulu.w #0x41, %d1
	swap %d2
	mulu.w #0x41, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l %d1, %d0
	addq.l #0x1, %d0
	asl.l #0x2, %d0
	add.l 0x8(%a2), %d0
	movea.l %d0, %a0
	move.l %a3, %d0
	move.l %d0, (%a0)
	addq.l #0x1, %d6
	bra.w L2a72a
L2a85e:
	moveq #20,%d0
	move.l %d0, -(%a7)
	move.l #0x104, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0x8(%a2), -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..WriteBlock(%pc)
L2a876:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

FctObj..SetClutEntry:			| 0x2a884
	link.w %a6, #0x0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l 0x14(%a6), %d6
	move.l 0x18(%a6), %d7
	cmpi.l #0xff, %d7
	bls.s L2a8aa
	moveq #-1,%d0
	jmp L2a9c6(%pc)
L2a8aa:
	move.l #0xff, %d3
	and.l %d3, %d6
	and.l %d3, %d5
	and.l %d3, %d4
	move.l %d5, %d0
	lsl.l #0x8, %d0
	movea.l %d0, %a3
	move.l %d6, %d1
	moveq #16,%d2
	lsl.l %d2, %d1
	movea.l %d1, %a2
	move.l %d7, %d0
	moveq #64,%d1
	jsr JT.ULMODT(%a5)
	moveq #24,%d2
	lsl.l %d2, %d0
	ori.l #0x80000000, %d0
	move.l %a2, %d1
	or.l %d0, %d1
	move.l %a3, %d0
	or.l %d1, %d0
	or.l %d4, %d0
	movea.l %d0, %a3
	move.l %d7, %d0
	moveq #64,%d1
	jsr JT.ULMODT(%a5)
	move.l %d7, %d1
	lsr.l #0x6, %d1
	move.l %d1, %d2
	mulu.w #0x41, %d1
	swap %d2
	mulu.w #0x41, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l %d1, %d0
	addq.l #0x1, %d0
	lsl.l #0x2, %d0
	movea.l 0x8(%a6), %a2
	add.l 0x8(%a2), %d0
	movea.l %d0, %a0
	move.l %a3, %d0
	move.l %d0, (%a0)
	move.l %d7, %d0
	lsr.l #0x6, %d0
	addi.l #0xc3000000, %d0
	move.l %d7, %d1
	lsr.l #0x6, %d1
	move.l %d1, %d2
	mulu.w #0x41, %d1
	swap %d2
	mulu.w #0x41, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	lsl.l #0x2, %d1
	add.l 0x8(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	move.l %d7, %d0
	lsr.l #0x6, %d0
	move.l %d0, %d1
	mulu.w #0x41, %d0
	swap %d1
	mulu.w #0x41, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	moveq #20,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %d7, %d0
	lsr.l #0x6, %d0
	addi.l #0xc3000000, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..Write(%pc)
	move.l %d7, %d0
	moveq #64,%d1
	jsr JT.ULMODT(%a5)
	move.l %d7, %d1
	lsr.l #0x6, %d1
	move.l %d1, %d2
	mulu.w #0x41, %d1
	swap %d2
	mulu.w #0x41, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	moveq #20,%d2
	add.l %d2, %d1
	add.l %d1, %d0
	addq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l %d5, %d0
	lsl.l #0x8, %d0
	movea.l %d0, %a4
	move.l %d6, %d1
	moveq #16,%d2
	lsl.l %d2, %d1
	movea.l %d1, %a3
	move.l %d7, %d0
	moveq #64,%d1
	jsr JT.ULMODT(%a5)
	moveq #24,%d2
	lsl.l %d2, %d0
	ori.l #0x80000000, %d0
	move.l %a3, %d1
	or.l %d0, %d1
	move.l %a4, %d0
	or.l %d1, %d0
	or.l %d4, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..Write(%pc)
L2a9c6:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

FctObj..LoadDisplayParameters:			| 0x2a9d4
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d4
	clr.l -(%a7)
	move.l %d4, %d3
	lea.l G.2e48(%a5), %a0
	move.b (%a0, %d3.w), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x8, %d0
	addi.l #0x78000400, %d0
	lea.l G.2e54(%a5), %a0
	move.b (%a0, %d3.w), %d1
	ext.w %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..Write(%pc)
	movem.l (%a7)+, %d3-%d4/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

FctObj..SetContribution:			| 0x2aa1e
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	moveq #8,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	tst.b 0xc(%a2)
	beq.s L2aa42
	move.l #0xdc000000, %d0
	bra.s L2aa48
L2aa42:
	move.l #0xdb000000, %d0
L2aa48:
	move.l %d3, %d1
	moveq #63,%d2
	and.l %d2, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..Write(%pc)
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

FctObj..SetDYUVStartColor:			| 0x2aa64
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	moveq #6,%d0
	move.l %d0, -(%a7)
	move.l %d4, %d0
	andi.l #0xff, %d0
	asl.l #0x8, %d0
	move.l %d5, %d1
	andi.l #0xff, %d1
	moveq #16,%d2
	asl.l %d2, %d1
	movea.l %a3, %a2
	tst.b 0xc(%a2)
	beq.s L2aaa6
	move.l #0xcb000000, %d2
	bra.s L2aaac
L2aaa6:
	move.l #0xca000000, %d2
L2aaac:
	add.l %d2, %d1
	add.l %d1, %d0
	move.l %d3, %d1
	andi.l #0xff, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..Write(%pc)
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

FctObj..SetTransCol:			| 0x2aad0
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	movea.l %a3, %a2
	tst.b 0xc(%a2)
	beq.s L2ab26
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l %d4, %d0
	andi.l #0xff, %d0
	asl.l #0x8, %d0
	move.l %d5, %d1
	andi.l #0xff, %d1
	moveq #16,%d2
	asl.l %d2, %d1
	addi.l #0xc6000000, %d1
	add.l %d1, %d0
	move.l %d3, %d1
	andi.l #0xff, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..Write(%pc)
	bra.s L2ab5a
L2ab26:
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l %d4, %d0
	andi.l #0xff, %d0
	asl.l #0x8, %d0
	move.l %d5, %d1
	andi.l #0xff, %d1
	moveq #16,%d2
	asl.l %d2, %d1
	addi.l #0xc4000000, %d1
	add.l %d1, %d0
	move.l %d3, %d1
	andi.l #0xff, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..Write(%pc)
L2ab5a:
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

FctObj..SetTransparency:			| 0x2ab68
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l %d3, %d0
	asl.l #0x8, %d0
	move.l %d5, %d1
	moveq #23,%d2
	asl.l %d2, %d1
	addi.l #0xc1000000, %d1
	add.l %d1, %d0
	add.l %d4, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr FctObj..Write(%pc)
	movem.l (%a7)+, %d3-%d5/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

FctObj..Write:			| 0x2abae
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l %d3, -(%a7)
	move.l %d4, -(%a7)
	movea.l %a2, %a0
	move.l 0x4(%a0), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_wrfi(%a5)
	lea.l 0x10(%a7), %a7
	movem.l (%a7)+, %d3-%d4/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

FctObj..WriteBlock:			| 0x2abe6
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	move.l 0x14(%a6), %d4
	move.l %a3, -(%a7)
	move.l %d3, -(%a7)
	move.l %d4, -(%a7)
	movea.l %a2, %a0
	move.l 0x4(%a0), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.dc_wrfct(%a5)
	lea.l 0x14(%a7), %a7
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

LctInitGlobals:			| 0x2ac24
	move.l %d3, -(%a7)
	move.l #0x80, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	jsr JT.srqcmem(%a5)
	addq.w #0x8, %a7
	movea.l %d0, %a0
	move.l %a0, G.29b2(%a5)
	moveq #-1,%d0
	cmpa.l %d0, %a0
	bne.s L2ac46
	moveq #-1,%d0
	bra.s L2ac78
L2ac46:
	move.l #0x81, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	jsr JT.srqcmem(%a5)
	addq.w #0x8, %a7
	movea.l %d0, %a0
	move.l %a0, G.29ae(%a5)
	moveq #-1,%d0
	cmpa.l %d0, %a0
	bne.s L2ac66
	moveq #-1,%d0
	bra.s L2ac78
L2ac66:
	move.w #0x8000, %d3
	movea.l G.29b2(%a5), %a0
	move.w %d3, (%a0)
	movea.l G.29ae(%a5), %a0
	move.w %d3, (%a0)
	moveq #0,%d0
L2ac78:
	move.l (%a7)+, %d3
	rts
