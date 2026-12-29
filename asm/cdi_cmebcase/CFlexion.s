CFlexion..FindClosestWord:			| 0x1065a
	link.w %a6, #0xfdf4
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	lea.l G.3202(%a5), %a0
	lea.l -0x8(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.w (%a0), (%a1)
	moveq #0,%d0
	move.l %d0, %d4
L1067a:
	movea.l 0x10(%a6), %a0
	tst.b (%a0)
	bne.w L1071e
	addq.l #0x1, 0x10(%a6)
	movea.l 0x10(%a6), %a0
	addq.l #0x1, 0x10(%a6)
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, -0x20c(%a6)
	moveq #127,%d1
	cmp.l %d1, %d0
	bne.s L106aa
	bra.w L10738
L106aa:
	cmpi.l #0x7f, -0x20c(%a6)
	ble.s L106c4
	move.l 0x10(%a6), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	add.l %d0, 0x10(%a6)
	bra.s L1067a
L106c4:
	cmpi.l #0x0, %d4
	bgt.s L10704
	movea.l 0x10(%a6), %a0
	tst.b (%a0)
	beq.s L1067a
	move.l -0x20c(%a6), %d3
	moveq #2,%d0
	cmp.l %d0, %d3
	beq.s L10704
	moveq #3,%d0
	cmp.l %d0, %d3
	beq.s L10704
	moveq #4,%d0
	cmp.l %d0, %d3
	beq.s L10704
	moveq #5,%d0
	cmp.l %d0, %d3
	beq.s L10704
	moveq #6,%d0
	cmp.l %d0, %d3
	beq.s L10704
	moveq #23,%d0
	cmp.l %d0, %d3
	beq.s L10704
	moveq #24,%d0
	cmp.l %d0, %d3
	bne.w L1067a
L10704:
	move.l %d4, %d0
	addq.l #0x1, %d4
	lea.l -0x108(%a6), %a2
	clr.b (%a2, %d0.w)
	move.l %d4, %d0
	addq.l #0x1, %d4
	move.b -0x209(%a6), (%a2, %d0.w)
	bra.w L1067a
L1071e:
	movea.l 0x10(%a6), %a0
	addq.l #0x1, 0x10(%a6)
	move.b (%a0), %d0
	move.l %d4, %d1
	addq.l #0x1, %d4
	lea.l -0x108(%a6), %a0
	move.b %d0, (%a0, %d1.w)
	bra.w L1067a
L10738:
	move.l %d4, %d0
	lea.l -0x108(%a6), %a0
	clr.b (%a0, %d0.w)
	move.b -0x108(%a6), %d0
	bne.s L1074e
	moveq #0,%d0
	jmp L1085c(%pc)
L1074e:
	pea.l -0x108(%a6)
	pea.l -0x8(%a6)
	move.l %a3, -(%a7)
	jsr CFlexion..FindExactWord(%pc)
	move.l %d0, %d5
	tst.l %d0
	beq.s L10766
	bra.w L1084e
L10766:
	moveq #0,%d0
	move.l %d0, %d4
L1076a:
	cmpi.l #0x6, %d4
	bcc.s L107ba
	pea.l -0x108(%a6)
	pea.l -0x208(%a6)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	pea.l -0x208(%a6)
	move.l %d4, %d0
	asl.l #0x2, %d0
	lea.l G.31fc(%a5), %a0
	move.l (%a0, %d0.w), -(%a7)
	move.l %a3, -(%a7)
	jsr CFlexion..RemoveExt(%pc)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L1079e
	bra.s L107b6
L1079e:
	pea.l -0x208(%a6)
	pea.l -0x8(%a6)
	move.l %a3, -(%a7)
	jsr CFlexion..FindExactWord(%pc)
	move.l %d0, %d5
	tst.l %d0
	beq.s L107b6
	bra.w L1084e
L107b6:
	addq.l #0x1, %d4
	bra.s L1076a
L107ba:
	moveq #0,%d0
	move.l %d0, %d4
L107be:
	cmpi.l #0x6, %d4
	bcc.s L10804
	pea.l -0x108(%a6)
	pea.l -0x208(%a6)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	move.l %d4, %d0
	asl.l #0x2, %d0
	lea.l G.31fc(%a5), %a0
	move.l (%a0, %d0.w), -(%a7)
	pea.l -0x208(%a6)
	jsr JT.strcat(%a5)
	addq.w #0x8, %a7
	pea.l -0x208(%a6)
	pea.l -0x8(%a6)
	move.l %a3, -(%a7)
	jsr CFlexion..FindExactWord(%pc)
	move.l %d0, %d5
	tst.l %d0
	beq.s L10800
	bra.s L1084e
L10800:
	addq.l #0x1, %d4
	bra.s L107be
L10804:
	pea.l -0x108(%a6)
	pea.l -0x208(%a6)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	pea.l -0x208(%a6)
	pea.l G.31e4(%a5)	| "ing"
	move.l %a3, -(%a7)
	jsr CFlexion..RemoveExt(%pc)
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.s L1084a
	pea.l G.31e0(%a5)
	pea.l -0x208(%a6)
	jsr JT.strcat(%a5)
	addq.w #0x8, %a7
	pea.l -0x208(%a6)
	pea.l -0x8(%a6)
	move.l %a3, -(%a7)
	jsr CFlexion..FindExactWord(%pc)
	move.l %d0, %d5
	tst.l %d0
	beq.s L1084a
	bra.s L1084e
L1084a:
	moveq #0,%d0
	bra.s L1085c
L1084e:
	move.l %a4, -(%a7)
	pea.l -0x8(%a6)
	move.l %a3, -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	move.l %d5, %d0
L1085c:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CFlexion..FindExactWord:			| 0x1086a
	link.w %a6, #0xfffc
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	moveq #1,%d0
	move.l %d0, -(%a7)
	jsr JT.WebsterName(%a5)
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x72(%a2)
	move.l 0x10(%a6), -(%a7)
	move.l %a4, -(%a7)
	pea.l JT.PrepareName(%a5)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CMatch..StartMatching(%a5)
	move.l %a4, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CMatch..GetMatching(%a5)
	move.l %d0, -0x4(%a6)
	moveq #0,%d1
	move.l %d1, 0x72(%a2)
	clr.l -(%a7)
	jsr JT.WebsterName(%a5)
	move.l -0x4(%a6), %d0
	bne.s L108be
	moveq #0,%d0
	bra.s L108cc
L108be:
	movea.l %a4, %a2
	tst.w 0x4(%a2)
	beq.s L108ca
	subq.w #0x1, 0x4(%a2)
L108ca:
	moveq #1,%d0
L108cc:
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CFlexion..RemoveExt:			| 0x108da
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l %a3, -(%a7)
	jsr JT.strlen(%a5)
	addq.w #0x4, %a7
	move.l %d0, %d3
L108f8:
	movea.l %a4, %a0
	tst.b (%a0)
	beq.s L10902
	addq.w #0x1, %a4
	bra.s L108f8
L10902:
	move.l %d3, %d0
	suba.l %d0, %a4
	move.l %a3, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.stricmp(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L1091c
	movea.l %a4, %a0
	clr.b (%a0)
	moveq #0,%d0
	bra.s L1091e
L1091c:
	moveq #-1,%d0
L1091e:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)
