CMatch..IMatch:			| 0x206d4
	link.w %a6, #0x0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	movea.l 0x10(%a6), %a4
	movea.l %a3, %a2
	move.l %d3, 0x4(%a2)
	move.l %a4, 0x8(%a2)
	moveq #-1,%d0
	move.l %d0, 0xc(%a2)
	tst.l 0x8(%a2)
	beq.s L20704
	clr.b 0x5c(%a2)
	bra.s L2070c
L20704:
	movea.l %a3, %a0
	move.b #0x1, 0x5c(%a0)
L2070c:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x5e(%a2)
	moveq #0,%d0
	move.l %d0, 0x62(%a2)
	moveq #0,%d0
	move.l %d0, 0x6e(%a2)
	moveq #0,%d0
	move.l %d0, 0x72(%a2)
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CMatch..LoadHeader:			| 0x20734
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	moveq #1,%d0
	move.l %d0, %d4
	movea.l %a3, %a0
	move.l 0x4(%a0), %d0
	bpl.s L20754
	jmp L20872(%pc)
L20754:
	movea.l %a3, %a0
	tst.b 0x5c(%a0)
	beq.s L207a8
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	move.l #0x800, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x8(%a0)
	tst.l %d0
	bne.s L207a8
	move.l #0x800, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x8(%a0)
	tst.l %d0
	bne.s L207a8
	pea.l G.31c6(%a5)	| "CMatch: no mem for HashHeader"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L207a8:
	movea.l %a3, %a2
	move.l 0x4(%a2), -(%a7)
	clr.l -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	movea.l %d0, %a4
	move.l #0x800, -(%a7)
	move.l 0x8(%a2), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l 0x8(%a2), %a0
	move.l 0x32(%a0), %d0
	move.l %d0, %d4
	tst.l %d0
	beq.s L207e0
	move.l %d3, %d0
	bne.s L207e4
L207e0:
	jmp L20872(%pc)
L207e4:
	movea.l %a3, %a0
	tst.b 0x5c(%a0)
	beq.s L20832
	move.l %d4, %d0
	moveq #11,%d1
	asl.l %d1, %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x54(%a0)
	tst.l %d0
	bne.s L20840
	move.l %d4, %d0
	moveq #11,%d1
	asl.l %d1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x54(%a0)
	tst.l %d0
	bne.s L20840
	pea.l G.31a8(%a5)	| "CMatch: no mem for indice table"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
	bra.s L20840
L20832:
	movea.l %a3, %a2
	movea.l 0x8(%a2), %a0
	lea.l 0x800(%a0), %a0
	move.l %a0, 0x54(%a2)
L20840:
	movea.l %a3, %a2
	move.l 0x4(%a2), -(%a7)
	movea.l 0x8(%a2), %a0
	move.l 0x2e(%a0), -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l 0x4(%a2), -(%a7)
	move.l 0x54(%a2), -(%a7)
	move.l %d4, -(%a7)
	move.l #0x800, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
L20872:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMatch..UnloadHeader:			| 0x2087e
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	tst.l 0x8(%a0)
	bne.s L20894
	bra.s L208bc
L20894:
	movea.l %a3, %a2
	tst.b 0x5c(%a2)
	beq.s L208a2
	moveq #0,%d0
	move.l %d0, 0x8(%a2)
L208a2:
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x5e(%a2)
	moveq #0,%d0
	move.l %d0, 0x62(%a2)
L208bc:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CMatch..StartMatching:			| 0x208c8
	link.w %a6, #0xff7c
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	movea.l 0x10(%a6), %a4
	movea.l %a3, %a0
	tst.l 0x62(%a0)
	beq.s L20924
	moveq #0,%d0
	move.l %d0, %d5
L208e8:
	movea.l %a3, %a0
	move.l 0x66(%a0), %d0
	cmp.l %d5, %d0
	ble.s L20924
	clr.w %d0
	move.l %d5, %d3
	asl.l #0x1, %d3
	movea.l %a3, %a2
	add.l 0x62(%a2), %d3
	movea.l %d3, %a0
	move.w %d0, (%a0)
	moveq #-1,%d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x6, %d1
	swap %d2
	mulu.w #0x6, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x5e(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d5
	bra.s L208e8
L20924:
	moveq #-1,%d0
	movea.l %a3, %a2
	move.l %d0, 0xc(%a2)
	move.l %a4, 0x58(%a2)
	move.l 0x18(%a6), -(%a7)
	pea.l -0x80(%a6)
	movea.l 0x58(%a2), %a0
	jsr (%a0)
	move.b -0x80(%a6), %d0
	bne.s L20964
	move.l %d4, %d0
	beq.s L20960
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x10(%a2)
	moveq #1,%d0
	move.l %d0, 0xc(%a2)
	moveq #-1,%d0
	move.l %d0, 0x72(%a2)
	bra.w L20a2a
L20960:
	jmp L20a5a(%pc)
L20964:
	moveq #0,%d0
	move.l %d0, %d7
	moveq #0,%d0
	move.l %d0, %d7
	move.l %d0, %d6
L2096e:
	cmpi.l #0x6, %d6
	bge.s L209aa
	move.l %d6, %d0
	lea.l -0x80(%a6), %a0
	tst.b (%a0, %d0.w)
	bne.s L20984
	bra.s L209aa
L20984:
	move.l %d6, %d3
	lea.l -0x80(%a6), %a0
	move.b (%a0, %d3.w), %d0
	ext.w %d0
	ext.l %d0
	moveq #-65,%d1
	add.l %d1, %d0
	asl.l #0x2, %d3
	lea.l G.31de(%a5), %a0
	move.l (%a0, %d3.w), %d1
	jsr JT.ULMULT(%a5)
	add.l %d0, %d7
	addq.l #0x1, %d6
	bra.s L2096e
L209aa:
	moveq #0,%d0
	move.l %d0, %d5
L209ae:
	movea.l %a3, %a2
	movea.l 0x8(%a2), %a0
	move.l 0x2a(%a0), %d0
	cmp.l %d5, %d0
	ble.s L209d8
	move.l %d5, %d0
	asl.l #0x2, %d0
	add.l 0x54(%a2), %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	andi.l #0x7fffffff, %d0
	cmp.l %d7, %d0
	blt.s L209d4
	bra.s L209d8
L209d4:
	addq.l #0x1, %d5
	bra.s L209ae
L209d8:
	move.l %d5, %d0
	beq.s L209de
	subq.l #0x1, %d5
L209de:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x10(%a2)
	move.l %d5, %d3
	asl.l #0x2, %d3
	add.l 0x54(%a2), %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	andi.l #0x80000000, %d0
	beq.s L20a00
	move.l %d5, %d0
	subq.l #0x1, %d0
	bra.s L20a02
L20a00:
	move.l %d5, %d0
L20a02:
	movea.l 0x8(%a2), %a0
	add.l 0x26(%a0), %d0
	move.l %d0, 0xc(%a2)
	move.l 0xc(%a2), %d0
	movea.l 0x8(%a2), %a0
	move.l 0x26(%a0), %d1
	cmp.l %d1, %d0
	bge.s L20a2a
	movea.l 0x8(%a2), %a0
	move.l 0x26(%a0), %d0
	move.l %d0, 0xc(%a2)
L20a2a:
	moveq #64,%d0
	move.l %d0, -(%a7)
	pea.l -0x80(%a6)
	movea.l %a3, %a2
	moveq #18,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	jsr JT.strncpy(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a3, %a0
	clr.b 0x52(%a0)
	move.l 0xc(%a0), %d0
	movea.l 0x14(%a6), %a2
	move.l %d0, (%a2)
	move.w 0x10(%a0), %d0
	move.w %d0, 0x4(%a2)
L20a5a:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CMatch..GetMatching:			| 0x20a68
	link.w %a6, #0xfef0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l 0xc(%a6), %a2
	move.l (%a2), %d0
	movea.l %a4, %a3
	move.l %d0, 0xc(%a3)
	move.w 0x4(%a2), %d0
	move.w %d0, 0x10(%a3)
	move.l 0xc(%a3), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L20a98
	moveq #0,%d0
	jmp L20cf4(%pc)
L20a98:
	movea.l %a4, %a2
	move.l 0x4(%a2), -(%a7)
	move.l 0xc(%a2), -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x110(%a6)
	tst.l %d0
	bne.s L20ab8
	moveq #0,%d0
	jmp L20cf4(%pc)
L20ab8:
	movea.l -0x110(%a6), %a0
	move.w (%a0), %d0
	movea.l %a4, %a2
	move.w %d0, 0x52(%a2)
	move.w 0x10(%a2), %d0
	move.w 0x52(%a2), %d1
	cmp.w %d1, %d0
	blt.s L20b34
	movea.l %a4, %a2
	addq.l #0x1, 0xc(%a2)
	movea.l 0x8(%a2), %a0
	move.l 0x26(%a0), %d0
	movea.l 0x8(%a2), %a0
	add.l 0x2a(%a0), %d0
	move.l 0xc(%a2), %d1
	cmp.l %d1, %d0
	bgt.s L20afc
	moveq #-1,%d0
	movea.l %a4, %a0
	move.l %d0, 0xc(%a0)
	moveq #0,%d0
	jmp L20cf4(%pc)
L20afc:
	clr.w %d0
	movea.l %a4, %a2
	move.w %d0, 0x10(%a2)
	move.l 0x4(%a2), -(%a7)
	move.l 0xc(%a2), -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x110(%a6)
	tst.l %d0
	bne.s L20b22
	moveq #0,%d0
	jmp L20cf4(%pc)
L20b22:
	movea.l -0x110(%a6), %a0
	move.w (%a0), %d0
	movea.l %a4, %a0
	move.w %d0, 0x52(%a0)
	addq.l #0x2, -0x110(%a6)
	bra.s L20b60
L20b34:
	addq.l #0x2, -0x110(%a6)
	moveq #0,%d0
	move.l %d0, %d4
L20b3c:
	movea.l %a4, %a0
	move.w 0x10(%a0), %d0
	ext.l %d0
	cmp.l %d4, %d0
	ble.s L20b60
	move.l -0x110(%a6), %d0
	move.l %d0, -0x10c(%a6)
	movea.l %d0, %a0
	move.w 0x14(%a0), %d0
	ext.l %d0
	add.l %d0, -0x110(%a6)
	addq.l #0x1, %d4
	bra.s L20b3c
L20b60:
	move.l -0x110(%a6), -0x10c(%a6)
	movea.l %a4, %a2
	move.w 0x10(%a2), %d0
	move.w 0x52(%a2), %d1
	cmp.w %d1, %d0
	blt.s L20bdc
	movea.l %a4, %a2
	addq.l #0x1, 0xc(%a2)
	movea.l 0x8(%a2), %a0
	move.l 0x26(%a0), %d0
	movea.l 0x8(%a2), %a0
	add.l 0x2a(%a0), %d0
	move.l 0xc(%a2), %d1
	cmp.l %d1, %d0
	bgt.s L20ba0
	moveq #-1,%d0
	movea.l %a4, %a0
	move.l %d0, 0xc(%a0)
	moveq #0,%d0
	jmp L20cf4(%pc)
L20ba0:
	clr.w %d0
	movea.l %a4, %a2
	move.w %d0, 0x10(%a2)
	move.l 0x4(%a2), -(%a7)
	move.l 0xc(%a2), -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x110(%a6)
	tst.l %d0
	bne.s L20bc6
	moveq #0,%d0
	jmp L20cf4(%pc)
L20bc6:
	movea.l -0x110(%a6), %a0
	move.w (%a0), %d0
	movea.l %a4, %a0
	move.w %d0, 0x52(%a0)
	addq.l #0x2, -0x110(%a6)
	move.l -0x110(%a6), -0x10c(%a6)
L20bdc:
	movea.l -0x10c(%a6), %a0
	move.w 0x12(%a0), %d0
	ext.l %d0
	add.l -0x110(%a6), %d0
	move.l %d0, -(%a7)
	pea.l -0x108(%a6)
	movea.l %a4, %a0
	movea.l 0x58(%a0), %a0
	jsr (%a0)
	moveq #1,%d0
	move.l %d0, %d6
L20bfc:
	movea.l -0x10c(%a6), %a0
	tst.b 0x1e(%a0)
	bne.s L20c0c
	moveq #0,%d0
	jmp L20cf4(%pc)
L20c0c:
	movea.l %a4, %a2
	moveq #18,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	pea.l -0x108(%a6)
	move.l %a4, -(%a7)
	jsr CMatch..Compare(%pc)
	move.l %d0, %d5
	tst.l %d0
	bne.s L20c42
	movea.l %a4, %a2
	move.l 0xc(%a2), %d0
	movea.l 0xc(%a6), %a3
	move.l %d0, (%a3)
	move.w 0x10(%a2), %d0
	addq.w #0x1, %d0
	move.w %d0, 0x4(%a3)
	move.l -0x110(%a6), %d0
	jmp L20cf4(%pc)
L20c42:
	cmpi.l #0x0, %d5
	bpl.w L20cd0
	move.l %d6, %d0
	beq.s L20ccc
	move.l -0x110(%a6), %d3
	move.l %d3, -0x8(%a6)
	lea.l -0x88(%a6), %a0
	move.l %a0, -0x4(%a6)
	move.l %d3, -0x10c(%a6)
	movea.l %d3, %a0
	move.w 0x12(%a0), %d0
	ext.l %d0
	add.l %d0, -0x8(%a6)
	moveq #0,%d0
	move.l %d0, %d7
L20c74:
	movea.l -0x8(%a6), %a0
	tst.b (%a0)
	beq.s L20caa
	movea.l -0x8(%a6), %a0
	move.b (%a0), %d3
	moveq #40,%d0
	cmp.b %d0, %d3
	beq.s L20c8e
	moveq #41,%d0
	cmp.b %d0, %d3
	bne.s L20c94
L20c8e:
	moveq #1,%d0
	move.l %d0, %d7
	bra.s L20ca4
L20c94:
	movea.l -0x8(%a6), %a0
	move.b (%a0), %d0
	movea.l -0x4(%a6), %a0
	addq.l #0x1, -0x4(%a6)
	move.b %d0, (%a0)
L20ca4:
	addq.l #0x1, -0x8(%a6)
	bra.s L20c74
L20caa:
	movea.l -0x4(%a6), %a0
	clr.b (%a0)
	move.l %d7, %d0
	beq.s L20ccc
	pea.l -0x88(%a6)
	pea.l -0x108(%a6)
	movea.l %a4, %a0
	movea.l 0x58(%a0), %a0
	jsr (%a0)
	moveq #0,%d0
	move.l %d0, %d6
	bra.w L20bfc
L20ccc:
	moveq #0,%d0
	bra.s L20cf4
L20cd0:
	movea.l %a4, %a0
	addq.w #0x1, 0x10(%a0)
	move.l -0x110(%a6), %d0
	move.l %d0, -0x10c(%a6)
	movea.l %d0, %a0
	move.w 0x14(%a0), %d0
	ext.l %d0
	add.l %d0, -0x110(%a6)
	move.l -0x110(%a6), -0x10c(%a6)
	bra.w L20b60
L20cf4:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMatch..HasNext:			| 0x20d00
	link.w %a6, #0xfff8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	movea.l %a4, %a2
	move.l (%a2), %d0
	move.l %d0, %d6
	move.w 0x4(%a2), %d0
	ext.l %d0
	move.l %d0, %d7
	movea.l %a3, %a2
	movea.l 0x8(%a2), %a0
	move.l 0x26(%a0), %d0
	move.l %d6, %d3
	cmp.l %d3, %d0
	bgt.s L20d42
	movea.l 0x8(%a2), %a0
	move.l 0x26(%a0), %d0
	movea.l 0x8(%a2), %a0
	add.l 0x2a(%a0), %d0
	cmp.l %d3, %d0
	bgt.s L20d48
L20d42:
	moveq #0,%d0
	jmp L20df2(%pc)
L20d48:
	movea.l %a3, %a0
	move.l 0x4(%a0), -(%a7)
	move.l %d6, -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	bne.s L20d66
	moveq #0,%d0
	jmp L20df2(%pc)
L20d66:
	movea.l -0x8(%a6), %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, %d5
	subq.l #0x1, %d0
	cmp.l %d7, %d0
	ble.s L20d78
	bra.s L20db6
L20d78:
	movea.l %a3, %a2
	movea.l 0x8(%a2), %a0
	move.l 0x26(%a0), %d0
	movea.l 0x8(%a2), %a0
	add.l 0x2a(%a0), %d0
	subq.l #0x1, %d0
	cmp.l %d6, %d0
	bne.s L20d94
	moveq #0,%d0
	bra.s L20df2
L20d94:
	addq.l #0x1, %d6
	movea.l %a3, %a0
	move.l 0x4(%a0), -(%a7)
	move.l %d6, -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	bne.s L20db2
	moveq #0,%d0
	bra.s L20df2
L20db2:
	moveq #0,%d0
	move.l %d0, %d7
L20db6:
	addq.l #0x2, -0x8(%a6)
	moveq #0,%d0
	move.l %d0, %d4
L20dbe:
	move.l %d4, %d0
	cmp.l %d7, %d0
	bgt.s L20ddc
	move.l -0x8(%a6), %d0
	move.l %d0, -0x4(%a6)
	movea.l %d0, %a0
	move.w 0x14(%a0), %d0
	ext.l %d0
	add.l %d0, -0x8(%a6)
	addq.l #0x1, %d4
	bra.s L20dbe
L20ddc:
	move.l -0x8(%a6), %d0
	move.l %d0, -0x4(%a6)
	movea.l %d0, %a0
	tst.b 0x1e(%a0)
	beq.s L20df0
	moveq #1,%d0
	bra.s L20df2
L20df0:
	moveq #0,%d0
L20df2:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMatch..HasPrevious:			| 0x20dfe
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	movea.l %a4, %a2
	move.l (%a2), %d0
	movea.l %a3, %a0
	movea.l 0x8(%a0), %a0
	move.l 0x26(%a0), %d1
	cmp.l %d1, %d0
	bgt.s L20e2a
	move.w 0x4(%a2), %d0
	bgt.s L20e2a
	moveq #0,%d0
	bra.s L20e2c
L20e2a:
	moveq #1,%d0
L20e2c:
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMatch..GetNext:			| 0x20e38
	link.w %a6, #0xfff8
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l 0xc(%a6), %a0
	move.l (%a0), %d0
	bpl.s L20e52
	moveq #0,%d0
	jmp L20f22(%pc)
L20e52:
	movea.l %a4, %a0
	move.l 0x4(%a0), -(%a7)
	movea.l 0xc(%a6), %a0
	move.l (%a0), -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	bne.s L20e74
	moveq #0,%d0
	jmp L20f22(%pc)
L20e74:
	movea.l -0x8(%a6), %a0
	move.w (%a0), %d0
	movea.l %a4, %a0
	move.w %d0, 0x52(%a0)
	addq.l #0x2, -0x8(%a6)
	move.l -0x8(%a6), -0x4(%a6)
	movea.l 0xc(%a6), %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d0, %d5
	moveq #0,%d0
	move.l %d0, %d4
L20e9a:
	move.l %d4, %d0
	cmp.l %d5, %d0
	bge.s L20eb8
	move.l -0x8(%a6), %d0
	move.l %d0, -0x4(%a6)
	movea.l %d0, %a0
	move.w 0x14(%a0), %d0
	ext.l %d0
	add.l %d0, -0x8(%a6)
	addq.l #0x1, %d4
	bra.s L20e9a
L20eb8:
	move.l -0x8(%a6), %d3
	move.l %d3, -0x4(%a6)
	move.l 0x10(%a6), %d0
	beq.s L20ede
	movea.l %d3, %a0
	move.w 0x12(%a0), %d0
	ext.l %d0
	add.l -0x8(%a6), %d0
	move.l %d0, -(%a7)
	move.l 0x10(%a6), -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
L20ede:
	movea.l 0xc(%a6), %a2
	addq.w #0x1, 0x4(%a2)
	move.w 0x4(%a2), %d0
	movea.l %a4, %a0
	move.w 0x52(%a0), %d1
	cmp.w %d1, %d0
	blt.s L20f20
	movea.l 0xc(%a6), %a2
	addq.l #0x1, (%a2)
	clr.w %d0
	move.w %d0, 0x4(%a2)
	movea.l %a4, %a3
	movea.l 0x8(%a3), %a0
	move.l 0x26(%a0), %d0
	movea.l 0x8(%a3), %a0
	add.l 0x2a(%a0), %d0
	move.l (%a2), %d1
	cmp.l %d1, %d0
	bgt.s L20f20
	moveq #-1,%d0
	movea.l 0xc(%a6), %a0
	move.l %d0, (%a0)
L20f20:
	moveq #1,%d0
L20f22:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CMatch..GetPrevious:			| 0x20f30
	link.w %a6, #0xfff4
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	moveq #1,%d0
	move.l %d0, %d6
	movea.l %a4, %a0
	tst.w 0x4(%a0)
	bne.s L20fc6
	movea.l %a4, %a0
	move.l (%a0), %d0
	cmp.l %d6, %d0
	bne.s L20f5a
	moveq #0,%d0
	jmp L21048(%pc)
L20f5a:
	movea.l %a4, %a2
	subq.l #0x1, (%a2)
	movea.l %a3, %a0
	move.l 0x4(%a0), -(%a7)
	move.l (%a2), -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	bne.s L20f7c
	moveq #0,%d0
	jmp L21048(%pc)
L20f7c:
	movea.l -0xc(%a6), %a0
	move.w (%a0), %d0
	movea.l %a3, %a0
	move.w %d0, 0x52(%a0)
	addq.l #0x2, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, %d4
L20f90:
	movea.l %a3, %a0
	move.w 0x52(%a0), %d0
	ext.l %d0
	subq.l #0x1, %d0
	cmp.l %d4, %d0
	ble.s L20fb6
	move.l -0xc(%a6), %d0
	move.l %d0, -0x4(%a6)
	movea.l %d0, %a0
	move.w 0x14(%a0), %d0
	ext.l %d0
	add.l %d0, -0xc(%a6)
	addq.l #0x1, %d4
	bra.s L20f90
L20fb6:
	movea.l %a3, %a0
	move.w 0x52(%a0), %d0
	subq.w #0x1, %d0
	movea.l %a4, %a0
	move.w %d0, 0x4(%a0)
	bra.s L21020
L20fc6:
	movea.l %a4, %a2
	subq.w #0x1, 0x4(%a2)
	movea.l %a3, %a0
	move.l 0x4(%a0), -(%a7)
	move.l (%a2), -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	bne.s L20fe8
	moveq #0,%d0
	bra.s L21048
L20fe8:
	movea.l -0xc(%a6), %a0
	move.w (%a0), %d0
	movea.l %a3, %a0
	move.w %d0, 0x52(%a0)
	addq.l #0x2, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, %d4
L20ffc:
	movea.l %a4, %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	cmp.l %d4, %d0
	ble.s L21020
	move.l -0xc(%a6), %d0
	move.l %d0, -0x4(%a6)
	movea.l %d0, %a0
	move.w 0x14(%a0), %d0
	ext.l %d0
	add.l %d0, -0xc(%a6)
	addq.l #0x1, %d4
	bra.s L20ffc
L21020:
	move.l -0xc(%a6), %d3
	move.l %d3, -0x4(%a6)
	move.l 0x10(%a6), %d0
	beq.s L21046
	movea.l %d3, %a0
	move.w 0x12(%a0), %d0
	ext.l %d0
	add.l -0xc(%a6), %d0
	move.l %d0, -(%a7)
	move.l 0x10(%a6), -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
L21046:
	moveq #1,%d0
L21048:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CMatch..GetObject:			| 0x21056
	link.w %a6, #0xfff8
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
	movea.l %a2, %a0
	move.l 0x4(%a0), -(%a7)
	movea.l %a3, %a0
	move.l (%a0), -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x8(%a6)
	tst.l %d0
	bne.s L21088
	moveq #0,%d0
	bra.s L210ec
L21088:
	movea.l -0x8(%a6), %a0
	move.w (%a0), %d0
	movea.l %a2, %a0
	move.w %d0, 0x52(%a0)
	addq.l #0x2, -0x8(%a6)
	moveq #0,%d0
	move.l %d0, %d4
L2109c:
	movea.l %a3, %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	cmp.l %d4, %d0
	ble.s L210c0
	move.l -0x8(%a6), %d0
	move.l %d0, -0x4(%a6)
	movea.l %d0, %a0
	move.w 0x14(%a0), %d0
	ext.l %d0
	add.l %d0, -0x8(%a6)
	addq.l #0x1, %d4
	bra.s L2109c
L210c0:
	move.l -0x8(%a6), %d3
	move.l %d3, -0x4(%a6)
	movea.l %d3, %a0
	move.w 0x12(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	move.l -0x8(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %d3, %a0
	move.w 0x12(%a0), %d0
	ext.l %d0
	add.l -0x8(%a6), %d0
L210ec:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CMatch..Compare:			| 0x210fa
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
	movea.l %a2, %a0
	move.l 0x72(%a0), %d0
	bpl.s L2111a
	moveq #0,%d0
	bra.s L21158
L2111a:
	movea.l %a4, %a0
	move.b (%a0), %d0
	movea.l %a3, %a0
	move.b (%a0), %d1
	cmp.b %d1, %d0
	bne.s L21146
	addq.w #0x1, %a4
	addq.w #0x1, %a3
	movea.l %a4, %a0
	tst.b (%a0)
	bne.s L2111a
	movea.l %a3, %a0
	tst.b (%a0)
	bne.s L2113a
	moveq #0,%d0
	bra.s L21158
L2113a:
	movea.l %a2, %a0
	tst.l 0x72(%a0)
	bne.s L2111a
	moveq #0,%d0
	bra.s L21158
L21146:
	movea.l %a4, %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	movea.l %a3, %a0
	move.b (%a0), %d1
	ext.w %d1
	ext.l %d1
	sub.l %d1, %d0
L21158:
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CMatch..AllocateBlocks:			| 0x21166
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	movea.l %a3, %a2
	move.l %d4, 0x66(%a2)
	move.l %d3, 0x6a(%a2)
	move.l 0x66(%a2), %d0
	move.l %d0, %d1
	mulu.w #0x6, %d0
	swap %d1
	mulu.w #0x6, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, 0x5e(%a2)
	tst.l %d0
	bne.s L211e0
	movea.l %a3, %a2
	move.l 0x66(%a2), %d0
	move.l %d0, %d1
	mulu.w #0x6, %d0
	swap %d1
	mulu.w #0x6, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, 0x5e(%a2)
	tst.l %d0
	bne.s L211e0
	moveq #-1,%d0
	bra.s L21220
L211e0:
	movea.l %a3, %a2
	move.l 0x66(%a2), %d0
	lsl.l #0x1, %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, 0x62(%a2)
	tst.l %d0
	bne.s L2121e
	movea.l %a3, %a2
	move.l 0x66(%a2), %d0
	lsl.l #0x1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, 0x62(%a2)
	tst.l %d0
	bne.s L2121e
	moveq #-1,%d0
	bra.s L21220
L2121e:
	moveq #0,%d0
L21220:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CMatch..ReadOneBlock:			| 0x2122e
	link.w %a6, #0xfed0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x10(%a6), %d4
	move.l %a4, %d0
	move.l %d0, -0x130(%a6)
	movea.l %a3, %a2
	move.l 0x6a(%a2), %d1
	lsl.l #0x1, %d1
	movea.l %d0, %a0
	moveq #14,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	move.l %d1, -0x128(%a6)
	moveq #0,%d1
	move.l %d1, -0x108(%a6)
	move.l %d4, %d1
	move.l %d1, %d2
	mulu.w #0x6, %d1
	swap %d2
	mulu.w #0x6, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x5e(%a2), %d1
	movea.l %d1, %a0
	lea.l -0x124(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.w (%a0), (%a1)
	movea.l %d0, %a0
	move.w %d4, (%a0)
	clr.w %d1
	move.w %d1, 0x4(%a0)
	moveq #0,%d0
	move.l %d0, %d6
	move.l %d0, %d5
L21294:
	lea.l -0x124(%a6), %a0
	lea.l -0x11c(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.w (%a0), (%a1)
	pea.l -0x124(%a6)
	move.l %a3, -(%a7)
	jsr CMatch..GetMatching(%pc)
	move.l %d0, -0x12c(%a6)
	tst.l %d0
	beq.w L21408
	addq.l #0x1, %d6
	move.l %d6, %d0
	movea.l %a3, %a0
	move.l 0x6a(%a0), %d1
	cmp.l %d1, %d0
	ble.s L212c6
	bra.w L21416
L212c6:
	move.l -0x12c(%a6), %d0
	move.l %d0, -0x104(%a6)
	movea.l %d0, %a0
	move.w 0x12(%a0), %d0
	ext.l %d0
	add.l %d0, -0x12c(%a6)
	move.l -0x12c(%a6), -(%a7)
	jsr JT.strlen(%a5)
	addq.w #0x4, %a7
	move.l %d0, %d7
	move.l -0x128(%a6), %d1
	move.l -0x130(%a6), %d3
	sub.w %d3, %d1
	movea.l %d3, %a0
	move.w 0x4(%a0), %d2
	addq.w #0x1, 0x4(%a0)
	ext.l %d2
	asl.l #0x1, %d2
	moveq #12,%d3
	adda.l %d3, %a0
	add.l %a0, %d2
	movea.l %d2, %a0
	move.w %d1, (%a0)
	moveq #6,%d1
	move.l %d1, -0x114(%a6)
	movea.l -0x128(%a6), %a0
	addq.l #0x1, -0x128(%a6)
	clr.b (%a0)
	movea.l -0x128(%a6), %a0
	addq.l #0x1, -0x128(%a6)
	move.b #0x89, (%a0)
	move.l -0x114(%a6), %d2
	addq.l #0x2, %d2
	andi.l #0xff00, %d2
	lsr.l #0x8, %d2
	movea.l -0x128(%a6), %a0
	addq.l #0x1, -0x128(%a6)
	move.b %d2, (%a0)
	move.b -0x111(%a6), %d2
	addq.b #0x2, %d2
	andi.b #0xff, %d2
	movea.l -0x128(%a6), %a0
	addq.l #0x1, -0x128(%a6)
	move.b %d2, (%a0)
	lea.l -0x124(%a6), %a0
	lea.l -0x11c(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.w (%a0), (%a1)
	subq.w #0x1, -0x118(%a6)
	moveq #6,%d2
	move.l %d2, -(%a7)
	move.l -0x128(%a6), -(%a7)
	pea.l -0x11c(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l -0x114(%a6), %d0
	add.l %d0, -0x128(%a6)
	move.l %d7, -(%a7)
	pea.l -0x100(%a6)
	move.l -0x12c(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l %d7, %d0
	lea.l -0x100(%a6), %a0
	clr.b (%a0, %d0.w)
	movea.l %a3, %a2
	tst.l 0x6e(%a2)
	beq.s L213cc
	move.l G.3afc(%a5), -(%a7)
	pea.l -0x100(%a6)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	move.l 0x6e(%a2), %d1
	cmp.l %d1, %d0
	ble.s L213cc
	movea.l %a3, %a0
	move.l 0x6e(%a0), -(%a7)
	pea.l -0x100(%a6)
	pea.l -0x100(%a6)
	jsr JT.ReduceText(%a5)
	lea.l 0xc(%a7), %a7
L213cc:
	pea.l -0x100(%a6)
	jsr JT.strlen(%a5)
	addq.w #0x4, %a7
	move.l %d0, %d7
	move.l %d0, -(%a7)
	move.l -0x128(%a6), -(%a7)
	pea.l -0x100(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l %d7, %d0
	add.l %d0, -0x128(%a6)
	movea.l -0x128(%a6), %a0
	addq.l #0x1, -0x128(%a6)
	clr.b (%a0)
	movea.l -0x128(%a6), %a0
	addq.l #0x1, -0x128(%a6)
	move.b #0x7f, (%a0)
	bra.s L21410
L21408:
	moveq #1,%d0
	move.l %d0, -0x108(%a6)
	bra.s L21416
L21410:
	addq.l #0x1, %d5
	bra.w L21294
L21416:
	movea.l -0x130(%a6), %a2
	move.w 0x4(%a2), %d0
	move.l %d4, %d1
	asl.l #0x1, %d1
	movea.l %a3, %a0
	add.l 0x62(%a0), %d1
	movea.l %d1, %a0
	move.w %d0, (%a0)
	moveq #0,%d0
	move.l %d0, 0x6(%a2)
	moveq #0,%d0
	move.l %d0, -0x10c(%a6)
	moveq #0,%d0
	move.l %d0, %d5
L2143c:
	movea.l %a3, %a0
	move.l 0x66(%a0), %d0
	cmp.l %d5, %d0
	ble.s L2149e
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x6, %d0
	swap %d1
	mulu.w #0x6, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	add.l 0x5e(%a0), %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L2146c
	bra.s L2149e
L2146c:
	move.l %d5, %d3
	asl.l #0x1, %d3
	movea.l %a3, %a2
	add.l 0x62(%a2), %d3
	movea.l %d3, %a0
	move.w (%a0), %d0
	ext.l %d0
	add.l %d0, -0x10c(%a6)
	move.l %d5, %d0
	cmp.l %d4, %d0
	bge.s L2149a
	movea.l -0x130(%a6), %a0
	asl.l #0x1, %d0
	add.l 0x62(%a2), %d0
	movea.l %d0, %a1
	move.w (%a1), %d0
	ext.l %d0
	add.l %d0, 0x6(%a0)
L2149a:
	addq.l #0x1, %d5
	bra.s L2143c
L2149e:
	move.l %d4, %d0
	addq.l #0x1, %d0
	cmp.l %d5, %d0
	bne.w L2153a
	lea.l -0x11c(%a6), %a0
	move.l %d4, %d3
	addq.l #0x1, %d3
	move.l %d3, %d0
	mulu.w #0x6, %d3
	swap %d0
	mulu.w #0x6, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a3, %a2
	add.l 0x5e(%a2), %d3
	movea.l %d3, %a1
	move.l (%a0)+, (%a1)+
	move.w (%a0), (%a1)
	clr.w %d0
	move.l %d4, %d1
	addq.l #0x1, %d1
	asl.l #0x1, %d1
	add.l 0x62(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, (%a0)
	movea.l -0x130(%a6), %a0
	move.w %d5, 0x2(%a0)
	moveq #0,%d0
	move.l %d0, -0x110(%a6)
	move.l -0x12c(%a6), %d0
	beq.s L21500
	pea.l -0x11c(%a6)
	move.l %a2, -(%a7)
	jsr CMatch..GetMatching(%pc)
	move.l %d0, -0x110(%a6)
L21500:
	move.l -0x110(%a6), %d0
	bne.s L21520
	move.l %d6, %d0
	cmp.l -0x10c(%a6), %d0
	ble.s L21520
	lea.l -0x11c(%a6), %a0
	lea.l -0x124(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.w (%a0), (%a1)
	moveq #1,%d0
	move.l %d0, -0x110(%a6)
L21520:
	move.l -0x110(%a6), %d0
	beq.s L21534
	movea.l -0x130(%a6), %a0
	addq.w #0x1, 0x2(%a0)
	addq.l #0x1, -0x10c(%a6)
	bra.s L2153a
L21534:
	moveq #1,%d0
	move.l %d0, -0x108(%a6)
L2153a:
	move.l -0x108(%a6), %d0
	beq.s L2154c
	move.w %d4, %d0
	addq.w #0x1, %d0
	movea.l -0x130(%a6), %a0
	move.w %d0, 0x2(%a0)
L2154c:
	move.l -0x10c(%a6), %d0
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)
