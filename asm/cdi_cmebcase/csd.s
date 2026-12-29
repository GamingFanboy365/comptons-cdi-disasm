next_tok:			| 0x008f0
	link.w %a6, #0x0
	movem.l %a3-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l %a4, %d0
	beq.s L00904
	movea.l %a4, %a3
	bra.s L0091e
L00904:
	tst.l G.4076(%a5)
	beq.s L0091a
	movea.l G.4076(%a5), %a3
	addq.l #0x1, %a3
	movea.l G.4076(%a5), %a0
	move.b G.4078(%a5), (%a0)
	bra.s L0091e
L0091a:
	moveq #0,%d0
	bra.s L00962
L0091e:
	move.l %a3, G.4076(%a5)
	bra.s L00928
L00924:
	addq.l #0x1, G.4076(%a5)
L00928:
	movea.l G.4076(%a5), %a0
	moveq #58,%d0
	cmp.b (%a0), %d0
	beq.s L00944
	movea.l G.4076(%a5), %a0
	moveq #13,%d0
	cmp.b (%a0), %d0
	beq.s L00944
	movea.l G.4076(%a5), %a0
	tst.b (%a0)
	bne.s L00924
L00944:
	cmpa.l G.4076(%a5), %a3
	bne.s L00952
	moveq #0,%d0
	move.l %d0, G.4076(%a5)
	bra.s L00962
L00952:
	movea.l G.4076(%a5), %a0
	move.b (%a0), G.4078(%a5)
	movea.l G.4076(%a5), %a0
	clr.b (%a0)
	move.l %a3, %d0
L00962:
	movem.l -0x8(%a6), %a3-%a4
	unlk %a6
	rts
	.byte 0x88,0x6e,0x65,0x78,0x74,0x5f,0x74,0x6f,0x6b,0x00,0x00,0x00

string_save:			| 0x00978
	link.w %a6, #0x0
	movem.l %a3-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l %a3, %d0
	bne.s L0098c
	moveq #0,%d0
	bra.s L009b4
L0098c:
	move.l %a3, -(%a7)
	jsr JT.strlen(%a5)
	addq.l #0x1, %d0
	addq.l #0x4, %a7
	move.l %d0, -(%a7)
	jsr JT.malloc(%a5)
	movea.l %d0, %a4
	move.l %a4, %d0
	addq.l #0x4, %a7
	bne.s L009a8
	moveq #0,%d0
	bra.s L009b4
L009a8:
	move.l %a3, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.strcpy(%a5)
	move.l %a4, %d0
	addq.l #0x8, %a7
L009b4:
	movem.l -0x8(%a6), %a3-%a4
	unlk %a6
	rts
	.byte 0x8b,0x73,0x74,0x72,0x69,0x6e,0x67,0x5f,0x73,0x61,0x76,0x65,0x00,0x00	| \213string_save\000\000

csd_devname:			| 0x009cc
	link.w %a6, #0xff00
	movem.l %d4-%d7/%a3-%a4, -(%a7)
	move.l 0xc(%a6), %d5
	move.l 0x8(%a6), %d6
	lea.l -0x100(%a6), %a4
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.4072(%a5)	| "/nvr/csd"
	jsr JT.open(%a5)
	move.l %d0, %d7
	moveq #-1,%d0
	cmp.l %d7, %d0
	addq.l #0x8, %a7
	bne.s L00a1a
	moveq #0,%d0
	bra.s L00a54
L009fa:
	move.l %a4, -(%a7)
	jsr next_tok(%pc)
	movea.l %d0, %a3
	move.l %a3, %d0
	addq.l #0x4, %a7
	beq.s L00a1a
	move.l %a3, -(%a7)
	jsr JT.atoi(%a5)
	move.l %d0, %d4
	cmp.l %d4, %d6
	addq.l #0x4, %a7
	bne.s L00a1a
	subq.l #0x1, %d5
	ble.s L00a2e
L00a1a:
	pea.l 0x100.w
	move.l %a4, -(%a7)
	move.l %d7, -(%a7)
	jsr JT.readln(%a5)
	tst.l %d0
	lea.l 0xc(%a7), %a7
	bgt.s L009fa
L00a2e:
	move.l %d7, -(%a7)
	jsr JT.close(%a5)
	cmp.l %d4, %d6
	addq.l #0x4, %a7
	bne.s L00a3e
	tst.l %d5
	beq.s L00a42
L00a3e:
	moveq #0,%d0
	bra.s L00a54
L00a42:
	moveq #0,%d0
	move.l %d0, -(%a7)
	jsr next_tok(%pc)
	movea.l %d0, %a3
	move.l %a3, -(%a7)
	jsr string_save(%pc)
	addq.l #0x8, %a7
L00a54:
	movem.l -0x118(%a6), %d4-%d7/%a3-%a4
	unlk %a6
	rts
	.byte 0x8b,0x63,0x73,0x64,0x5f,0x64,0x65,0x76,0x6e,0x61,0x6d,0x65,0x00,0x00	| \213csd_devname\000\000

csd_devparam:			| 0x00a6c
	link.w %a6, #0xfdfc
	movem.l %d6-%d7/%a3-%a4, -(%a7)
	lea.l -0x204(%a6), %a3
	moveq #0,%d0
	movea.l %d0, %a4
	move.l %d0, -0x4(%a6)
	tst.l 0x8(%a6)
	bne.s L00a8c
	moveq #0,%d0
	bra.w L00b0e
L00a8c:
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.4072(%a5)	| "/nvr/csd"
	jsr JT.open(%a5)
	move.l %d0, %d7
	moveq #-1,%d0
	cmp.l %d7, %d0
	addq.l #0x8, %a7
	bne.s L00af8
	moveq #0,%d0
	bra.s L00b0e
L00aa6:
	clr.b -0x1(%a3, %d6.w)
	move.l %a3, -(%a7)
	pea.l -0x104(%a6)
	jsr JT.strcpy(%a5)
	move.l %a3, -(%a7)
	jsr next_tok(%pc)
	movea.l %d0, %a4
	moveq #0,%d0
	move.l %d0, -(%a7)
	jsr next_tok(%pc)
	movea.l %d0, %a4
	move.l %a4, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr JT.strcmp(%a5)
	tst.l %d0
	lea.l 0x18(%a7), %a7
	bne.s L00af8
	lea.l -0x104(%a6), %a0
	move.l %a4, %d0
	sub.l %a3, %d0
	add.l %a0, %d0
	move.l %d0, -0x4(%a6)
	move.l %d7, -(%a7)
	jsr JT.close(%a5)
	move.l -0x4(%a6), -(%a7)
	jsr string_save(%pc)
	addq.l #0x8, %a7
	bra.s L00b0e
L00af8:
	pea.l 0x100.w
	move.l %a3, -(%a7)
	move.l %d7, -(%a7)
	jsr JT.readln(%a5)
	move.l %d0, %d6
	lea.l 0xc(%a7), %a7
	bgt.s L00aa6
	moveq #0,%d0
L00b0e:
	movem.l -0x214(%a6), %d6-%d7/%a3-%a4
	unlk %a6
	rts
	.byte 0x8c,0x63,0x73,0x64,0x5f,0x64,0x65,0x76,0x70,0x61,0x72,0x61,0x6d,0x00,0x00,0x00	| \214csd_devparam\000\000\000
