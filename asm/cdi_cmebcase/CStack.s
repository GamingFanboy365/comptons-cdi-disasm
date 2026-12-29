CStack..Initialize:			| 0x298da
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l %d5, -(%a7)
	move.l %d4, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %d0, %a4
	tst.l %d0
	bne.s L29904
	moveq #-1,%d0
	bra.s L29928
L29904:
	movea.l %a3, %a2
	move.l %a4, 0x4(%a2)
	move.l 0x4(%a2), %d0
	move.l %d0, 0x8(%a2)
	clr.w %d0
	move.w %d0, 0xc(%a2)
	move.l %d5, %d3
	move.l %d3, 0xe(%a2)
	move.l %d3, 0x12(%a2)
	move.l %a2, G.2f30(%a5)
	moveq #0,%d0
L29928:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CStack..Push:			| 0x29936
	link.w %a6, #0xfff4
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	movea.l 0x10(%a6), %a4
	move.l %d3, %d0
	moveq #1,%d1
	and.l %d1, %d0
	add.l %d0, %d3
	move.l 0x14(%a6), -0xc(%a6)
	move.l %d3, %d0
	addq.l #0x8, %d0
	move.l %d0, -0x8(%a6)
	movea.l %a3, %a0
	move.l 0xe(%a0), %d1
	cmp.l %d0, %d1
	bge.w L29a18
	moveq #0,%d0
	move.l %d0, %d5
	moveq #0,%d0
	move.l %d0, %d4
L29974:
	movea.l %a3, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	cmp.l %d4, %d0
	ble.s L299a4
	move.l 0xe(%a2), %d0
	add.l %d5, %d0
	cmp.l -0x8(%a6), %d0
	bge.s L299a4
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr CStack..GetEntry(%pc)
	move.l %d0, -0x4(%a6)
	movea.l %d0, %a0
	move.l 0x4(%a0), %d0
	add.l %d0, %d5
	addq.l #0x1, %d4
	bra.s L29974
L299a4:
	movea.l %a3, %a0
	move.l 0xe(%a0), %d0
	add.l %d5, %d0
	cmp.l -0x8(%a6), %d0
	bge.s L299b8
	moveq #-1,%d0
	jmp L29a7e(%pc)
L299b8:
	movea.l %a3, %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	cmp.l %d4, %d0
	bgt.s L299de
	movea.l %a3, %a2
	move.l 0x4(%a2), %d0
	move.l %d0, 0x8(%a2)
	clr.w %d0
	move.w %d0, 0xc(%a2)
	move.l 0x12(%a2), %d0
	move.l %d0, 0xe(%a2)
	bra.s L29a18
L299de:
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr CStack..GetEntry(%pc)
	move.l %d0, -0x4(%a6)
	movea.l %a3, %a0
	move.l 0x12(%a0), %d1
	sub.l 0xe(%a0), %d1
	sub.l %d5, %d1
	move.l %d1, -(%a7)
	move.l 0x4(%a0), -(%a7)
	move.l %d0, -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
	movea.l %a3, %a0
	move.l %d5, %d0
	add.l %d0, 0xe(%a0)
	move.w %d4, %d1
	sub.w %d1, 0xc(%a0)
	sub.l %d0, 0x8(%a0)
L29a18:
	movea.l %a3, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CStack..GetEntry(%pc)
	move.l %d0, -0x4(%a6)
	tst.l %d0
	beq.s L29a3c
	movea.l %d0, %a0
	move.l 0x4(%a0), %d0
	add.l %d0, 0x8(%a2)
L29a3c:
	movea.l %a3, %a2
	move.l -0x8(%a6), %d0
	sub.l %d0, 0xe(%a2)
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l 0x8(%a2), -(%a7)
	pea.l -0xc(%a6)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
	move.l %a4, %d0
	beq.s L29a76
	move.l %d3, %d0
	beq.s L29a76
	move.l %d3, -(%a7)
	movea.l 0x8(%a2), %a0
	addq.w #0x8, %a0
	move.l %a0, -(%a7)
	move.l %a4, -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
L29a76:
	movea.l %a3, %a0
	addq.w #0x1, 0xc(%a0)
	moveq #0,%d0
L29a7e:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CStack..Pop:			| 0x29a8c
	link.w %a6, #0xfffc
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	movea.l %a3, %a2
	move.l 0x8(%a2), %d0
	move.l %d0, -0x4(%a6)
	movea.l %d0, %a0
	move.l 0x4(%a0), %d0
	subq.l #0x8, %d0
	addq.l #0x8, %d0
	move.l %d0, %d3
	tst.w 0xc(%a2)
	bne.s L29abe
	moveq #-1,%d0
	jmp L29b44(%pc)
L29abe:
	move.l 0x14(%a6), %d0
	beq.s L29ad0
	movea.l -0x4(%a6), %a0
	move.l (%a0), %d0
	movea.l 0x14(%a6), %a0
	move.l %d0, (%a0)
L29ad0:
	move.l 0x10(%a6), %d0
	beq.s L29ae4
	movea.l %a3, %a0
	movea.l 0x8(%a0), %a0
	addq.w #0x8, %a0
	movea.l 0x10(%a6), %a1
	move.l %a0, (%a1)
L29ae4:
	move.l %a4, %d0
	beq.s L29af6
	movea.l -0x4(%a6), %a0
	move.l 0x4(%a0), %d0
	subq.l #0x8, %d0
	movea.l %a4, %a0
	move.l %d0, (%a0)
L29af6:
	movea.l %a3, %a0
	subq.w #0x1, 0xc(%a0)
	move.w 0xc(%a0), %d0
	bgt.s L29b1c
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0xc(%a2)
	move.l 0x4(%a2), %d0
	move.l %d0, 0x8(%a2)
	move.l 0x12(%a2), %d0
	move.l %d0, 0xe(%a2)
	bra.s L29b42
L29b1c:
	movea.l %a3, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CStack..GetEntry(%pc)
	move.l %d0, -0x4(%a6)
	movea.l %d0, %a0
	move.l 0x4(%a0), %d0
	sub.l %d0, 0x8(%a2)
	move.l %d3, %d0
	add.l %d0, 0xe(%a2)
L29b42:
	moveq #0,%d0
L29b44:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CStack..GetEntry:			| 0x29b52
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d4
	movea.l %a2, %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	move.l %d4, %d3
	cmp.l %d3, %d0
	ble.s L29b74
	tst.l %d3
	bpl.s L29b78
L29b74:
	moveq #0,%d0
	bra.s L29b98
L29b78:
	moveq #0,%d0
	move.l %d0, %d5
	movea.l %a2, %a0
	move.l 0x4(%a0), %d0
	movea.l %d0, %a3
L29b84:
	move.l %d5, %d0
	cmp.l %d4, %d0
	bge.s L29b96
	movea.l %a3, %a0
	move.l 0x4(%a0), %d0
	adda.l %d0, %a3
	addq.l #0x1, %d5
	bra.s L29b84
L29b96:
	move.l %a3, %d0
L29b98:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CStack..GetTopEntry:			| 0x29ba4
	link.w %a6, #0xfffc
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	movea.l %a3, %a2
	move.l 0x8(%a2), %d0
	move.l %d0, -0x4(%a6)
	tst.w 0xc(%a2)
	bne.s L29bc8
	moveq #-1,%d0
	bra.s L29c1a
L29bc8:
	move.l 0x14(%a6), %d0
	beq.s L29bda
	movea.l -0x4(%a6), %a0
	move.l (%a0), %d0
	movea.l 0x14(%a6), %a0
	move.l %d0, (%a0)
L29bda:
	move.l 0x10(%a6), %d0
	beq.s L29bee
	movea.l %a3, %a0
	movea.l 0x8(%a0), %a0
	addq.w #0x8, %a0
	movea.l 0x10(%a6), %a1
	move.l %a0, (%a1)
L29bee:
	move.l %a4, %d0
	beq.s L29c00
	movea.l -0x4(%a6), %a0
	move.l 0x4(%a0), %d0
	subq.l #0x8, %d0
	movea.l %a4, %a0
	move.l %d0, (%a0)
L29c00:
	move.l %a4, %d0
	beq.s L29c18
	movea.l %a4, %a0
	tst.l (%a0)
	bne.s L29c18
	move.l 0x10(%a6), %d0
	beq.s L29c18
	moveq #0,%d0
	movea.l 0x10(%a6), %a0
	move.l %d0, (%a0)
L29c18:
	moveq #0,%d0
L29c1a:
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CStack..Flush:			| 0x29c28
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.l 0x4(%a2), %d0
	move.l %d0, 0x8(%a2)
	move.l 0x12(%a2), %d0
	move.l %d0, 0xe(%a2)
	clr.w %d0
	move.w %d0, 0xc(%a2)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CStack..CompareType:			| 0x29c58
	link.w %a6, #0xfff8
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	pea.l -0x4(%a6)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr CStack..GetTopEntry(%pc)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L29c80
	moveq #0,%d0
	bra.s L29cb8
L29c80:
	movea.l %a3, %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	subq.l #0x2, %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CStack..GetEntry(%pc)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	bne.s L29c9e
	moveq #0,%d0
	bra.s L29cb8
L29c9e:
	movea.l -0x4(%a6), %a0
	movea.l %a4, %a2
	cmpa.l %a2, %a0
	bne.s L29cb6
	movea.l -0x8(%a6), %a0
	movea.l (%a0), %a0
	cmpa.l %a2, %a0
	bne.s L29cb6
	moveq #1,%d0
	bra.s L29cb8
L29cb6:
	moveq #0,%d0
L29cb8:
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
