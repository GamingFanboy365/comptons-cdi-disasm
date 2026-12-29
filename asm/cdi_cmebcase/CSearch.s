CSearch..Initialize:			| 0x1092c
	link.w %a6, #0xffcc
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	lea.l G.3a1e(%a5), %a0
	lea.l -0x34(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l G.3a16(%a5), %a0
	lea.l -0x2c(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l G.3a0e(%a5), %a0
	lea.l -0x24(%a6), %a1
	moveq #5,%d0
L1095e:
	move.l (%a0)+, (%a1)+
	dbf d0,L1095e
	moveq #0,%d0
	move.l %d0, %d4
L10968:
	cmpi.l #0x3, %d4
	bge.s L109b2
	move.l %d4, %d3
	asl.l #0x3, %d3
	lea.l -0x24(%a6), %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	move.l %d4, %d0
	asl.l #0x3, %d0
	movea.l %a3, %a2
	lea.l 0x6a4(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	lea.l 0x6bc(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	clr.b (%a0)
	addq.l #0x1, %d4
	bra.s L10968
L109b2:
	move.l 0x18(%a6), -(%a7)
	move.l 0x14(%a6), -(%a7)
	move.l 0x10(%a6), -(%a7)
	pea.l -0x2c(%a6)
	pea.l -0x34(%a6)
	move.l %a4, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CKeyboard..IKeyboard(%a5)
	lea.l -0x34(%a6), %a0
	movea.l %a3, %a1
	lea.l 0x626(%a1), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l -0x2c(%a6), %a0
	movea.l %a3, %a1
	lea.l 0x62e(%a1), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	pea.l G.39f6(%a5)	| "SEARCH"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x63e(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.s L10a2a
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a2, (%a0)
L10a2a:
	move.l -0xc(%a6), %d0
	movea.l %a3, %a2
	move.l %d0, 0x642(%a2)
	clr.l -(%a7)
	move.l 0x63e(%a2), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	moveq #0,%d0
	move.l %d0, %d4
L10a44:
	cmpi.l #0x5, %d4
	bcc.s L10a70
	move.l %d4, %d3
	asl.l #0x2, %d3
	movea.l %a3, %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	move.l %d4, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	lea.l 0x68c(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L10a44
L10a70:
	move.w -0x28(%a6), %d0
	ext.l %d0
	move.w -0x2c(%a6), %d1
	ext.l %d1
	sub.l %d1, %d0
	subq.l #0x4, %d0
	movea.l %a3, %a2
	movea.l 0x642(%a2), %a0
	move.l %d0, 0x6e(%a0)
	moveq #3,%d0
	move.l %d0, 0x61a(%a2)
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CSearch..Start:			| 0x10a9e
	link.w %a6, #0xfef8
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	moveq #0,%d0
	move.l %d0, %d4
L10ab2:
	cmpi.l #0x5, %d4
	bcc.s L10ade
	move.l %d4, %d3
	asl.l #0x2, %d3
	movea.l %a3, %a2
	lea.l 0x68c(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	move.l %d4, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	lea.l 0x230(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L10ab2
L10ade:
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	move.l %a3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x30(%a0), %a0
	jsr (%a0)
	moveq #2,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #3,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	moveq #3,%d0
	movea.l %a3, %a0
	move.w %d0, 0x21e(%a0)
	movea.l G.34c4(%a5), %a1
	movea.l 0x3b2(%a1), %a1
	movea.l 0xc(%a1), %a1
	move.b 0x1b(%a1), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	move.l #0x49464620, -(%a7)	| 'IFF '
	move.l #0x400, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.l 0x4(%a0), -(%a7)
	clr.l -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..LoadResource(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x108(%a6)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x12c, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x108(%a6)
	movea.l %a3, %a0
	movea.l 0x10(%a0), %a1
	move.b 0x1b(%a1), %d1
	ext.w %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	clr.l -(%a7)
	movea.l %a3, %a0
	movea.l 0x10(%a0), %a1
	moveq #18,%d0
	adda.l %d0, %a1
	move.l %a1, -(%a7)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a3, %a2
	lea.l 0x384(%a2), %a2
	move.l (%a2), -(%a7)
	move.l #0x100, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a2), -(%a7)
	move.l #0x101, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a2), -(%a7)
	move.l #0x102, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l (%a2), -(%a7)
	move.l #0x107, -(%a7)
	move.l #0x105, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	move.l %a4, -0x104(%a6)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	lea.l 0x642(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	movea.l (%a2), %a0
	movea.l 0x8(%a0), %a0
	move.l 0x3e(%a0), %d0
	movea.l %a3, %a0
	move.l %d0, 0x6a0(%a0)
	move.l #0x400, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..AllocateBlocks(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L10c90
	pea.l G.39ee(%a5)	| "No memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L10c90:
	move.l #0x8800, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x636(%a0)
	tst.l %d0
	bne.s L10cb6
	pea.l G.39ee(%a5)	| "No memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L10cb6:
	move.l #0x7800, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x63a(%a0)
	tst.l %d0
	bne.s L10cdc
	pea.l G.39ee(%a5)	| "No memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L10cdc:
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a2
	movea.l 0xc(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x7d6(%a0)
	clr.w %d0
	move.w %d0, G.3a20(%a5)
	moveq #0,%d0
	move.l %d0, %d4
L10d0e:
	cmpi.l #0x3, %d4
	bge.s L10d8a
	move.l %d4, %d3
	move.l %d3, %d0
	mulu.w #0x30, %d3
	swap %d0
	mulu.w #0x30, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	add.l -0x104(%a6), %d3
	move.l %d3, -(%a7)
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a2
	lea.l 0x6bc(%a2), %a2
	add.l %a2, %d0
	move.l %d0, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr CSearch..DrawSelectText(%pc)
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l %a2, %d0
	movea.l %d0, %a0
	tst.b (%a0)
	beq.s L10d86
	move.l #0x107, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L10d86:
	addq.l #0x1, %d4
	bra.s L10d0e
L10d8a:
	movea.l %a3, %a2
	move.l 0x7d6(%a2), %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	lea.l 0x6bc(%a2), %a2
	add.l %a2, %d0
	move.l %d0, -(%a7)
	jsr JT.strlen(%a5)
	addq.w #0x4, %a7
	move.l %d0, %d6
	moveq #16,%d1
	cmp.l %d1, %d0
	blt.s L10dbc
	moveq #15,%d1
	bra.s L10dbe
L10dbc:
	move.l %d0, %d1
L10dbe:
	move.l %d1, %d6
	moveq #0,%d0
	move.l %d0, %d5
L10dc4:
	move.l %d5, %d3
	cmp.l %d6, %d3
	bge.s L10e08
	movea.l %a3, %a2
	move.l 0x7d6(%a2), %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	lea.l 0x6bc(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	adda.l %d3, %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr JT.toupper(%a5)
	addq.w #0x4, %a7
	movea.l %a3, %a0
	lea.l 0x4d6(%a0), %a0
	adda.l %d3, %a0
	move.b %d0, (%a0)
	addq.l #0x1, %d5
	bra.s L10dc4
L10e08:
	movea.l %a3, %a2
	lea.l 0x4d6(%a2), %a2
	adda.l %d5, %a2
	clr.b (%a2)
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CKeyboard..StartKeyboard(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x3c(%a0), %a0
	jsr (%a0)
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CSearch..Close:			| 0x10e50
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.l 0x642(%a2), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
	move.l %a2, -(%a7)
	jsr JT.CKeyboard..CloseKeyboard(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisposeControls(%a5)
	move.l %a2, -(%a7)
	jsr JT.CBureaucrat..FreeResource(%a5)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSearch..DoCommand:			| 0x10eba
	link.w %a6, #0xfed4
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l %d4, %d0
	cmpi.l #0x105, %d0
	beq.s L10ef8
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L11094
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L110f0
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L110f0
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L110f6
	bra.w L1110a
L10ef8:
	clr.l -(%a7)
	pea.l -0x12c(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	moveq #0,%d0
	move.l %d0, %d5
L10f0c:
	cmpi.l #0x3, %d5
	bge.s L10f72
	move.l %d5, %d3
	move.l %d3, %d0
	mulu.w #0x30, %d3
	swap %d0
	mulu.w #0x30, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	lea.l -0x11a(%a6), %a0
	clr.b (%a0, %d3.w)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	lea.l 0x6bc(%a0), %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l -0x12c(%a6), %d0
	move.l %d0, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	addq.l #0x1, %d5
	bra.s L10f0c
L10f72:
	move.b #0x1, -0x128(%a6)
	move.b #0x1, -0x127(%a6)
	move.b #0x1, -0x126(%a6)
	move.b #0x1, -0x125(%a6)
	move.b #0x1, -0x124(%a6)
	move.b #0x1, -0x123(%a6)
	moveq #0,%d0
	move.l %d0, %d6
	move.l %d0, %d5
L10f9c:
	cmpi.l #0x3, %d5
	bge.w L11058
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	lea.l 0x6bc(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	tst.b (%a0)
	beq.w L11052
	move.l %d5, %d3
	move.l %d3, %d0
	mulu.w #0x30, %d3
	swap %d0
	mulu.w #0x30, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a3, %a2
	lea.l 0x6bc(%a2), %a2
	add.l %a2, %d3
	move.l %d3, -(%a7)
	move.l %d6, %d3
	move.l %d3, %d0
	mulu.w #0x30, %d3
	swap %d0
	mulu.w #0x30, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	lea.l -0x11a(%a6), %a0
	add.l %a0, %d3
	move.l %d3, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	moveq #46,%d0
	move.l %d0, -(%a7)
	move.l %d6, %d0
	move.l %d0, %d1
	mulu.w #0x2e, %d0
	swap %d1
	mulu.w #0x2e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	lea.l -0x8a(%a6), %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x2e, %d0
	swap %d1
	mulu.w #0x2e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	lea.l 0x74c(%a0), %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	addq.l #0x1, %d6
L11052:
	addq.l #0x1, %d5
	bra.w L10f9c
L11058:
	move.l %d6, -0x122(%a6)
	move.l %a3, -(%a7)
	jsr CSearch..Close(%pc)
	movea.l G.34c4(%a5), %a0
	move.l 0x3ce(%a0), -(%a7)
	pea.l -0x128(%a6)
	move.l #0x128, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L11112
L11094:
	clr.l -(%a7)
	pea.l -0x12c(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	moveq #0,%d0
	move.l %d0, %d5
L110a8:
	move.l %d5, %d3
	moveq #3,%d0
	cmp.l %d0, %d3
	bge.s L110f0
	move.l %d3, %d0
	mulu.w #0x30, %d3
	swap %d0
	mulu.w #0x30, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a3, %a0
	lea.l 0x6bc(%a0), %a0
	add.l %a0, %d3
	move.l %d3, -(%a7)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l -0x12c(%a6), %d0
	move.l %d0, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	addq.l #0x1, %d5
	bra.s L110a8
L110f0:
	move.l %a3, -(%a7)
	jsr CSearch..Close(%pc)
L110f6:
	move.l %d4, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.s L11112
L1110a:
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CKeyboard..DoCommand(%a5)
L11112:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CSearch..DoClick:			| 0x1111e
	link.w %a6, #0xffc8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0x10(%a6), %d4
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L1117e
	moveq #0,%d0
	move.l %d0, %d5
L1113c:
	cmpi.l #0x3, %d5
	bge.s L1117a
	move.l %d5, %d0
	asl.l #0x3, %d0
	movea.l %a4, %a0
	lea.l 0x6a4(%a0), %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	move.l 0x14(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.s L11176
	move.l %d5, %d0
	addi.l #0x3ea, %d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L11344(%pc)
L11176:
	addq.l #0x1, %d5
	bra.s L1113c
L1117a:
	jmp L11344(%pc)
L1117e:
	moveq #0,%d0
	move.l %d0, %d5
L11182:
	move.l %d5, %d3
	moveq #3,%d0
	cmp.l %d0, %d3
	bge.s L111aa
	asl.l #0x3, %d3
	movea.l %a4, %a0
	lea.l 0x6a4(%a0), %a0
	add.l %a0, %d3
	move.l %d3, -(%a7)
	move.l 0x14(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.s L111a6
	bra.s L111aa
L111a6:
	addq.l #0x1, %d5
	bra.s L11182
L111aa:
	cmpi.l #0x3, %d5
	beq.w L11334
	move.w G.3a20(%a5), %d0
	ext.l %d0
	move.l %d0, %d6
	move.l %d5, %d3
	movea.l %a4, %a0
	move.l %d3, 0x7d6(%a0)
	move.w %d5, G.3a20(%a5)
	cmp.l %d3, %d0
	beq.s L111d4
	move.l %d6, -(%a7)
	move.l %a4, -(%a7)
	jsr CSearch..DrawSelectText(%pc)
L111d4:
	movea.l %a4, %a2
	move.l 0x7d6(%a2), %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	lea.l 0x6bc(%a2), %a2
	add.l %a2, %d0
	move.l %d0, -(%a7)
	jsr JT.strlen(%a5)
	addq.w #0x4, %a7
	move.l %d0, %d7
	moveq #16,%d1
	cmp.l %d1, %d0
	blt.s L11206
	moveq #15,%d1
	bra.s L11208
L11206:
	move.l %d0, %d1
L11208:
	move.l %d1, %d7
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
L11210:
	move.l -0x8(%a6), %d3
	cmp.l %d7, %d3
	bge.s L11258
	movea.l %a4, %a2
	move.l 0x7d6(%a2), %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	lea.l 0x6bc(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	adda.l %d3, %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr JT.toupper(%a5)
	addq.w #0x4, %a7
	movea.l %a4, %a0
	lea.l 0x4d6(%a0), %a0
	adda.l %d3, %a0
	move.b %d0, (%a0)
	addq.l #0x1, -0x8(%a6)
	bra.s L11210
L11258:
	movea.l %a4, %a2
	lea.l 0x4d6(%a2), %a2
	move.l %a2, -0x4(%a6)
	adda.l -0x8(%a6), %a2
	clr.b (%a2)
	movea.l %a4, %a0
	move.w 0x2c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a0, %a2
	lea.l 0x626(%a2), %a2
	move.l %a2, -(%a7)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a4, %a0
	move.w 0x30(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x628(%a0), %d0
	ext.l %d0
	addq.l #0x2, %d0
	move.l %d0, -(%a7)
	move.w (%a2), %d0
	ext.l %d0
	addq.l #0x2, %d0
	move.l %d0, -(%a7)
	movea.l -0x4(%a6), %a1
	move.l %a1, -(%a7)
	move.l G.3afc(%a5), -(%a7)
	move.l 0x10(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	move.l %a4, -(%a7)
	movea.l %a4, %a0
	movea.l (%a0), %a1
	movea.l 0x3c(%a1), %a1
	jsr (%a1)
	move.l G.3afc(%a5), -(%a7)
	movea.l -0x4(%a6), %a0
	move.l %a0, -(%a7)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	move.w (%a2), %d1
	ext.l %d1
	addq.l #0x2, %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	move.l %d0, 0x612(%a0)
	movea.l %a0, %a2
	lea.l 0x7d6(%a2), %a2
	move.l (%a2), %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a0, %a3
	lea.l 0x6bc(%a3), %a3
	add.l %a3, %d0
	movea.l %d0, %a1
	clr.b (%a1)
	move.l (%a2), -(%a7)
	move.l %a0, -(%a7)
	jsr CSearch..DrawSelectText(%pc)
	tst.b (%a3)
	bne.s L11332
	movea.l %a4, %a0
	tst.b 0x6ec(%a0)
	bne.s L11332
	movea.l %a4, %a0
	tst.b 0x71c(%a0)
	bne.s L11332
	move.l #0x107, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L11332:
	bra.s L11344
L11334:
	move.l 0x14(%a6), -(%a7)
	move.l %d4, -(%a7)
	move.l 0xc(%a6), -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CKeyboard..DoClick(%a5)
L11344:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CSearch..ListSelection:			| 0x11352
	link.w %a6, #0xfc74
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0x14(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L1137e
	move.l #0x3ed, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L11592(%pc)
L1137e:
	movea.l 0x10(%a6), %a0
	tst.b (%a0)
	bne.w L1141a
	addq.l #0x1, 0x10(%a6)
	movea.l 0x10(%a6), %a0
	addq.l #0x1, 0x10(%a6)
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, %d5
	moveq #127,%d1
	cmp.l %d1, %d0
	bne.s L113ac
	jmp L11592(%pc)
L113ac:
	cmpi.l #0x89, %d5
	bne.s L113fe
	moveq #6,%d0
	move.l %d0, -(%a7)
	pea.l -0x88(%a6)
	movea.l 0x10(%a6), %a2
	addq.w #0x2, %a2
	move.l %a2, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	pea.l -0x80(%a6)
	pea.l -0x88(%a6)
	movea.l %a4, %a0
	move.l 0x642(%a0), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	move.l %d0, -0x8c(%a6)
	move.l %d0, -(%a7)
	pea.l -0x28c(%a6)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	move.l 0x10(%a6), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	add.l %d0, 0x10(%a6)
	bra.s L11422
L113fe:
	cmpi.l #0x7f, %d5
	ble.w L1137e
	move.l 0x10(%a6), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	add.l %d0, 0x10(%a6)
	bra.w L1137e
L1141a:
	addq.l #0x1, 0x10(%a6)
	bra.w L1137e
L11422:
	pea.l -0x28c(%a6)
	movea.l %a4, %a2
	lea.l 0x7d6(%a2), %a2
	move.l (%a2), %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	lea.l 0x6bc(%a0), %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	move.l (%a2), -(%a7)
	move.l %a4, -(%a7)
	jsr CSearch..DrawSelectText(%pc)
	moveq #46,%d0
	move.l %d0, -(%a7)
	move.l (%a2), %d0
	move.l %d0, %d1
	mulu.w #0x2e, %d0
	swap %d1
	mulu.w #0x2e, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	lea.l 0x74c(%a0), %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	pea.l -0x80(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #-1,%d0
	movea.l %a4, %a0
	move.l %d0, 0x260(%a0)
	move.l (%a2), %d0
	moveq #2,%d1
	cmp.l %d1, %d0
	bne.s L114f2
	moveq #0,%d0
	move.l %d0, %d4
L1149a:
	cmpi.l #0x3, %d4
	bge.s L114ca
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	lea.l 0x6bc(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	tst.b (%a0)
	bne.s L114c6
	bra.s L114ca
L114c6:
	addq.l #0x1, %d4
	bra.s L1149a
L114ca:
	cmpi.l #0x3, %d4
	bne.s L114e8
	move.l #0x105, -(%a7)
	move.l %a4, -(%a7)
	movea.l %a4, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	jmp L11592(%pc)
L114e8:
	move.l %d4, %d0
	subq.l #0x1, %d0
	movea.l %a4, %a0
	move.l %d0, 0x7d6(%a0)
L114f2:
	movea.l %a4, %a2
	lea.l 0x7d6(%a2), %a2
	move.l (%a2), %d0
	addq.l #0x1, %d0
	asl.l #0x3, %d0
	movea.l %a4, %a3
	lea.l 0x6a4(%a3), %a3
	add.l %a3, %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
	addq.w #0x2, %d0
	move.w %d0, -0x2(%a6)
	move.l (%a2), %d0
	addq.l #0x1, %d0
	asl.l #0x3, %d0
	add.l %a3, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	addq.w #0x2, %d0
	move.w %d0, -0x4(%a6)
	move.l -0x4(%a6), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %a4, -(%a7)
	movea.l %a4, %a0
	movea.l (%a0), %a0
	movea.l 0x28(%a0), %a0
	jsr (%a0)
	moveq #0,%d0
	move.l %d0, %d4
L1153c:
	cmpi.l #0x3, %d4
	bge.s L1156c
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a4, %a0
	lea.l 0x6bc(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	tst.b (%a0)
	beq.s L11568
	bra.s L1156c
L11568:
	addq.l #0x1, %d4
	bra.s L1153c
L1156c:
	cmpi.l #0x3, %d4
	bne.s L11584
	move.l #0x107, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L11592
L11584:
	move.l #0x107, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L11592:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CSearch..DisplayMatching:			| 0x115a0
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	movea.l %a3, %a2
	lea.l 0x642(%a2), %a2
	movea.l (%a2), %a0
	move.l %d0, 0x72(%a0)
	movea.l %a3, %a0
	lea.l 0x4d6(%a0), %a0
	move.l %a0, -(%a7)
	movea.l (%a2), %a2
	move.l 0x5e(%a2), -(%a7)
	pea.l JT.PrepareName(%a5)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CMatch..StartMatching(%a5)
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x24c(%a0)
	move.l %a0, -(%a7)
	jsr JT.CText..StartText(%a5)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSearch..ReadBlock:			| 0x115ee
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l %d5, -(%a7)
	move.l %d4, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	movea.l %a3, %a0
	move.l 0x642(%a0), -(%a7)
	jsr JT.CMatch..ReadOneBlock(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x250(%a0)
	moveq #0,%d0
	move.l %d0, %d6
L11628:
	move.l %d6, %d3
	moveq #4,%d0
	cmp.l %d0, %d3
	bge.s L11654
	move.l %d4, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a2
	lea.l 0x230(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.w 0x2(%a0), %d0
	asl.l #0x2, %d3
	add.l %a2, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.w %d0, 0x2(%a0)
	addq.l #0x1, %d6
	bra.s L11628
L11654:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CSearch..DoIdle:			| 0x11662
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l %a2, -(%a7)
	jsr JT.CKeyboard..DoIdle(%a5)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSearch..DrawSelection:			| 0x1167c
	link.w %a6, #0xfffc
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l %d4, %d0
	beq.s L116a2
	move.l %d5, %d0
	asl.l #0x1, %d0
	addi.l #0x1f5, %d0
	move.l %d0, %d6
	bra.s L116ae
L116a2:
	move.l %d5, %d0
	asl.l #0x1, %d0
	addi.l #0x1f4, %d0
	move.l %d0, %d6
L116ae:
	move.l %d6, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..CreatePort(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L116c0
	bra.s L1170a
L116c0:
	move.l %d5, %d3
	asl.l #0x3, %d3
	movea.l %a3, %a2
	lea.l 0x6a4(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w 0x2(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %d5, %d0
	asl.l #0x3, %d0
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l G.2f38(%a5), %a0
	movea.l 0x31c(%a0), %a2
	moveq #18,%d0
	move.l %a2, -0x4(%a6)
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	movea.l %a3, %a0
	move.l 0x384(%a0), -(%a7)
	movea.l -0x4(%a6), %a0
	move.l %a0, -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
L1170a:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CSearch..DrawSelectText:			| 0x11718
	link.w %a6, #0xffc0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	movea.l %a3, %a2
	move.l 0x7d6(%a2), %d0
	move.l %d4, %d3
	cmp.l %d3, %d0
	bne.s L11742
	move.l %d3, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CSearch..DrawSelection(%pc)
	bra.s L1174c
L11742:
	move.l %d4, -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr CSearch..DrawSelection(%pc)
L1174c:
	move.l %d4, %d3
	asl.l #0x3, %d3
	movea.l %a3, %a2
	lea.l 0x6a4(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.w 0x4(%a0), %d0
	ext.l %d0
	move.l %d4, %d1
	asl.l #0x3, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	move.w (%a0), %d1
	ext.l %d1
	sub.l %d1, %d0
	moveq #-12,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	pea.l -0x40(%a6)
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x30, %d0
	swap %d1
	mulu.w #0x30, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	lea.l 0x6bc(%a0), %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	jsr JT.ReduceText(%a5)
	lea.l 0xc(%a7), %a7
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %d4, %d0
	asl.l #0x3, %d0
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w 0x2(%a0), %d0
	ext.l %d0
	addq.l #0x4, %d0
	move.l %d0, -(%a7)
	move.l %d4, %d0
	asl.l #0x3, %d0
	add.l %a2, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	addq.l #0x4, %d0
	move.l %d0, -(%a7)
	pea.l -0x40(%a6)
	move.l G.3afc(%a5), -(%a7)
	movea.l %a3, %a0
	move.l 0x384(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
