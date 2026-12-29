CVideoPlay..Initialize:			| 0x187ce
	link.w %a6, #0xffec
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	pea.l G.3650(%a5)	| "MOVIES"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %a4, %a2
	move.l %d0, 0xc(%a2)
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr __nw(%pc)
	move.l %d0, -0x14(%a6)
	tst.l %d0
	beq.s L18812
	move.l %d0, -0xc(%a6)
	move.l %d0, -0x8(%a6)
	lea.l G.338e(%a5), %a3
	movea.l %d0, %a0
	move.l %a3, (%a0)
	movea.l -0xc(%a6), %a0
	move.l %a3, (%a0)
L18812:
	move.l -0x14(%a6), %d0
	move.l %d0, 0x14(%a2)
	clr.l -(%a7)
	move.l 0xc(%a2), -(%a7)
	move.l 0x14(%a2), -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	moveq #16,%d0
	move.l %d0, 0xa2(%a2)
	clr.b 0xa0(%a2)
	moveq #30,%d0
	move.l %d0, -(%a7)
	jsr __nw(%pc)
	move.l %d0, -0x10(%a6)
	tst.l %d0
	beq.s L1884e
	move.l %d0, -0x4(%a6)
	lea.l G.2f3c(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
L1884e:
	move.l -0x10(%a6), %d0
	move.l %d0, 0x9c(%a2)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CVideoPlay..Start:			| 0x18864
	link.w %a6, #0xffe8
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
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
	moveq #16,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	movea.l %a3, %a0
	move.l 0xa2(%a0), -(%a7)
	move.l %a0, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x98(%a0)
	tst.l %d0
	bne.s L188d6
	pea.l G.3648(%a5)	| "CVideo: no mem"
	jsr PanicExit(%pc)
	addq.w #0x4, %a7
L188d6:
	movea.l G.022a(%a5), %a2
	move.w 0x5a(%a2), %d0
	muls.w 0x5c(%a2), %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	bne.s L18900
	pea.l G.3648(%a5)	| "CVideo: no mem"
	jsr PanicExit(%pc)
	addq.w #0x4, %a7
L18900:
	movea.l G.022a(%a5), %a2
	move.w 0x5a(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l -0xc(%a6), -(%a7)
	movea.l %a3, %a2
	lea.l 0x9c(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CGrafport..Create(%a5)
	move.l #0x44415441, -(%a7)	| 'DATA'
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x10(%a6)
	moveq #124,%d0
	movea.l %a3, %a0
	move.w %d0, 0x90(%a0)
	addi.w #0x88, %d0
	move.w %d0, 0x94(%a0)
	moveq #43,%d0
	move.w %d0, 0x92(%a0)
	moveq #90,%d1
	add.w %d1, %d0
	move.w %d0, 0x96(%a0)
	moveq #1,%d0
	move.l %d0, G.3658(%a5)
	moveq #0,%d0
	move.l %d0, G.3654(%a5)
	movea.l G.34c4(%a5), %a1
	movea.l 0x3b2(%a1), %a1
	move.l 0xc(%a1), %d0
	movea.l G.2f44(%a5), %a1
	move.l %d0, 0x1c(%a1)
	movea.l G.34c4(%a5), %a1
	movea.l 0x3ae(%a1), %a1
	movea.l 0xc(%a1), %a1
	move.l 0x4(%a1), -(%a7)
	move.l G.2f44(%a5), -(%a7)
	movea.l G.2f44(%a5), %a1
	movea.l (%a1), %a1
	movea.l 0x8(%a1), %a1
	jsr (%a1)
	movea.l G.2f44(%a5), %a0
	move.l %a3, 0xc(%a0)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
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
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l (%a2), %a2
	moveq #18,%d0
	move.l %a2, -0x4(%a6)
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	movea.l -0x4(%a6), %a0
	move.l %a0, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x18(%a6)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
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
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetSResource(%a5)
	move.l %d0, -0x18(%a6)
	move.b #0xff, %d3
	movea.l %d0, %a0
	move.b %d3, 0x4(%a0)
	move.b %d3, 0x5(%a0)
	move.b %d3, 0x6(%a0)
	movea.l G.34c4(%a5), %a1
	movea.l 0x3ae(%a1), %a1
	movea.l 0xc(%a1), %a1
	move.b 0x1b(%a1), %d1
	ext.w %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransCol(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x100, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x101, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x102, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x10f, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x105, -(%a7)
	move.l #0x101, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x106, -(%a7)
	move.l #0x104, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x132, -(%a7)
	move.l #0x11c, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x131, -(%a7)
	move.l #0x11b, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x12e, -(%a7)
	move.l #0x118, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x12d, -(%a7)
	move.l #0x117, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x12c, -(%a7)
	move.l #0x116, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	clr.l -(%a7)
	movea.l %a3, %a0
	move.l 0x14(%a0), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	movea.l %a3, %a0
	movea.l 0x14(%a0), %a1
	movea.l 0x8(%a1), %a1
	move.l 0x3e(%a1), %d0
	move.l %d0, 0x10(%a0)
	move.l %a4, %d0
	move.l %d0, -0x8(%a6)
	move.l 0x10(%a0), %d1
	movea.l G.2f44(%a5), %a1
	move.l %d1, 0x14(%a1)
	move.l 0xc(%a0), %d1
	movea.l G.2f44(%a5), %a0
	move.l %d1, 0x10(%a0)
	tst.l %d0
	beq.s L18d00
	moveq #2,%d0
	movea.l -0x8(%a6), %a2
	move.w %d0, 0x2e(%a2)
	move.w #0x88, 0x28(%a2)
	moveq #90,%d0
	move.w %d0, 0x2a(%a2)
L18d00:
	move.l -0x8(%a6), -(%a7)
	move.l %a3, -(%a7)
	jsr CVideoPlay..GotoMovie(%pc)
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVideoPlay..Close:			| 0x18d16
	link.w %a6, #0xfffc
	movem.l %a2-%a4, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a2
	movea.l 0xc(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0x9c(%a2), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	move.l 0x14(%a2), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
	movea.l G.34c4(%a5), %a3
	movea.l 0x3b2(%a3), %a4
	move.l 0xc(%a4), -(%a7)
	move.l 0xc(%a4), -(%a7)
	lea.l 0x90(%a2), %a2
	move.l %a2, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CME..CloseFrame(%a5)
	move.l G.2f44(%a5), -(%a7)
	jsr JT.CMovie..CloseMovie(%a5)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l %d0, 0x4c(%a0)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l %d0, 0x4c(%a0)
	clr.w %d0
	move.w %d0, G.0222(%a5)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisposeControls(%a5)
	move.l 0x8(%a6), -(%a7)
	jsr JT.CBureaucrat..FreeResource(%a5)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideoPlay..GotoMovie:			| 0x18dda
	link.w %a6, #0xfef4
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l G.2f40(%a5), %d0
	beq.s L18e14
	move.l G.2f40(%a5), -(%a7)
	jsr JT.CFMV..Stop(%a5)
	movea.l G.2f40(%a5), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.mv_release(%a5)
	addq.w #0x4, %a7
	movea.l G.2f40(%a5), %a0
	move.l 0x10(%a0), -(%a7)
	jsr JT.ma_release(%a5)
	addq.w #0x4, %a7
L18e14:
	clr.l -(%a7)
	pea.l -0x10c(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	moveq #48,%d0
	move.l %d0, -(%a7)
	move.l -0x10c(%a6), -(%a7)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #48,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	moveq #28,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_show(%a5)
	addq.w #0x4, %a7
	moveq #101,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	lea.l 0x90(%a0), %a0
	move.l %a0, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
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
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l %d0, 0x4c(%a0)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l %d0, 0x4c(%a0)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	pea.l -0x108(%a6)
	movea.l %a3, %a0
	moveq #28,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	movea.l %a3, %a0
	move.l 0x14(%a0), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	move.l %d0, -0x10c(%a6)
	tst.l %d0
	beq.s L18f06
	move.l -0x10c(%a6), -(%a7)
	pea.l -0x108(%a6)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	bra.s L18f0a
L18f06:
	clr.b -0x108(%a6)
L18f0a:
	pea.l -0x108(%a6)
	movea.l %a3, %a2
	moveq #80,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	movea.l %a3, %a0
	moveq #80,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	movea.l %a3, %a0
	lea.l 0x90(%a0), %a0
	move.l %a0, -(%a7)
	move.l %a3, -(%a7)
	jsr CVideoPlay..DisplayText(%pc)
	move.l %a3, -(%a7)
	jsr CVideoPlay..UpdateButtons(%pc)
	movea.l %a3, %a0
	move.l 0xc(%a0), -(%a7)
	move.l 0x10(%a0), -(%a7)
	move.l 0x32(%a0), %d0
	move.w 0x42(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	movea.l %a3, %a0
	move.l 0xc(%a0), -(%a7)
	move.l 0x98(%a0), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l #0x800, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	moveq #1,%d0
	move.l %d0, G.3658(%a5)
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVideoPlay..DoCommand:			| 0x18fa4
	link.w %a6, #0xff2c
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	jsr JT.GetTicks(%a5)
	movea.l G.3018(%a5), %a0
	move.l %d0, 0xc(%a0)
	move.l %d3, %d0
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L19028
	cmpi.l #0x104, %d0
	beq.w L19074
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L19168
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L19168
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L19190
	cmpi.l #0x11c, %d0
	beq.w L191e0
	cmpi.l #0x11b, %d0
	beq.w L19230
	cmpi.l #0x117, %d0
	beq.w L19280
	cmpi.l #0x118, %d0
	beq.w L192c0
	cmpi.l #0x116, %d0
	beq.w L192cc
	moveq #-1,%d1
	cmp.l %d1, %d0
	beq.w L1937e
	bra.w L193c2
L19028:
	movea.l %a3, %a2
	move.l 0xc(%a2), %d0
	move.l %d0, -0x9c(%a6)
	moveq #28,%d0
	adda.l %d0, %a2
	lea.l -0x98(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.w (%a2), (%a0)
	movea.l G.34c4(%a5), %a0
	move.l 0x3c6(%a0), -(%a7)
	pea.l -0x9c(%a6)
	moveq #16,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	move.l %a3, -(%a7)
	jsr CVideoPlay..Close(%pc)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L193c2
L19074:
	movea.l %a3, %a0
	move.l 0x98(%a0), %d0
	move.l %d0, -0x4c(%a6)
	movea.l %d0, %a0
	move.w 0xc(%a0), %d1
	ext.l %d1
	add.l %d0, %d1
	move.l %d1, -0x50(%a6)
	moveq #0,%d0
	move.l %d0, %d4
L19090:
	movea.l -0x50(%a6), %a0
	tst.b (%a0)
	bne.s L190fa
	addq.l #0x1, -0x50(%a6)
	movea.l -0x50(%a6), %a0
	addq.l #0x1, -0x50(%a6)
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, %d5
	moveq #127,%d1
	cmp.l %d1, %d0
	bne.s L190ba
	bra.s L19100
L190ba:
	cmpi.l #0x83, %d5
	bne.s L190e0
	moveq #1,%d0
	move.l %d0, %d4
	moveq #60,%d0
	move.l %d0, -(%a7)
	pea.l -0x8c(%a6)
	movea.l -0x50(%a6), %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L19100
L190e0:
	cmpi.l #0x7f, %d5
	bge.s L190ea
	bra.s L19090
L190ea:
	move.l -0x50(%a6), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	add.l %d0, -0x50(%a6)
	bra.s L19090
L190fa:
	addq.l #0x1, -0x50(%a6)
	bra.s L19090
L19100:
	move.l %d4, %d0
	beq.w L193c2
	move.l %a3, -(%a7)
	jsr CVideoPlay..Close(%pc)
	moveq #60,%d0
	move.l %d0, -(%a7)
	pea.l -0x44(%a6)
	pea.l -0x8c(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #-1,%d0
	move.w %d0, -0x8(%a6)
	movea.l G.34c4(%a5), %a2
	lea.l 0x3d2(%a2), %a2
	movea.l (%a2), %a0
	move.l 0x4fa(%a0), %d0
	move.l %d0, -0x4(%a6)
	moveq #-1,%d0
	move.w %d0, -0x6(%a6)
	move.l (%a2), -(%a7)
	pea.l -0x44(%a6)
	moveq #68,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L193c2
L19168:
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f44(%a5), -(%a7)
	jsr JT.CMovie..StopMovie(%a5)
	move.l %a3, -(%a7)
	jsr CVideoPlay..Close(%pc)
	move.l %d3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L193c2
L19190:
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	movea.l G.2f44(%a5), %a0
	tst.l 0x2c(%a0)
	beq.s L191ca
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f44(%a5), -(%a7)
	jsr JT.CMovie..StopMovie(%a5)
	move.l G.2f44(%a5), -(%a7)
	jsr JT.CMovie..GetFirstFrame(%a5)
L191ca:
	move.l %d3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L193c2
L191e0:
	movea.l %a3, %a2
	moveq #28,%d0
	adda.l %d0, %a2
	lea.l -0xa4(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.w (%a2), (%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f44(%a5), -(%a7)
	jsr JT.CMovie..StopMovie(%a5)
	clr.l -(%a7)
	pea.l -0xa4(%a6)
	movea.l %a3, %a0
	move.l 0x14(%a0), -(%a7)
	jsr JT.CMatch..GetPrevious(%a5)
	tst.l %d0
	beq.w L193c2
	pea.l -0xd4(%a6)
	pea.l -0xa4(%a6)
	movea.l %a3, %a2
	move.l 0x14(%a2), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	pea.l -0xd4(%a6)
	move.l %a2, -(%a7)
	jsr CVideoPlay..GotoMovie(%pc)
	bra.w L193c2
L19230:
	movea.l %a3, %a2
	moveq #28,%d0
	adda.l %d0, %a2
	lea.l -0xa4(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.w (%a2), (%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f44(%a5), -(%a7)
	jsr JT.CMovie..StopMovie(%a5)
	clr.l -(%a7)
	pea.l -0xa4(%a6)
	movea.l %a3, %a0
	move.l 0x14(%a0), -(%a7)
	jsr JT.CMatch..GetNext(%a5)
	tst.l %d0
	beq.w L193c2
	pea.l -0xd4(%a6)
	pea.l -0xa4(%a6)
	movea.l %a3, %a2
	move.l 0x14(%a2), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	pea.l -0xd4(%a6)
	move.l %a2, -(%a7)
	jsr CVideoPlay..GotoMovie(%pc)
	bra.w L193c2
L19280:
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	jsr JT.GetTicks(%a5)
	movea.l G.3018(%a5), %a0
	move.l %d0, 0xc(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f44(%a5), -(%a7)
	jsr JT.CMovie..StopMovie(%a5)
	move.l G.2f44(%a5), -(%a7)
	jsr JT.CMovie..GetFirstFrame(%a5)
	bra.w L193c2
L192c0:
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f44(%a5), -(%a7)
	jsr JT.CMovie..StopMovie(%a5)
L192cc:
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x12e, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l G.3658(%a5), %d0
	beq.s L19370
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l %d0, 0x4c(%a0)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l %d0, 0x4c(%a0)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	clr.l -(%a7)
	movea.l %a3, %a2
	lea.l 0x90(%a2), %a2
	move.l %a2, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a3, %a0
	moveq #28,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l %a2, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f44(%a5), -(%a7)
	jsr JT.CMovie..GotoMovie(%a5)
	moveq #0,%d0
	move.l %d0, G.3658(%a5)
L19370:
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f44(%a5), -(%a7)
	jsr JT.CMovie..PlayMovie(%a5)
	bra.s L193c2
L1937e:
	jsr JT.GetTicks(%a5)
	movea.l G.3018(%a5), %a0
	move.l %d0, 0xc(%a0)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..ShowControls(%a5)
	move.l %a3, -(%a7)
	jsr CVideoPlay..UpdateButtons(%pc)
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x12e, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L193c2:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVideoPlay..DoIdle:			| 0x193ce
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l G.2f44(%a5), -(%a7)
	movea.l G.2f44(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x20(%a0), %a0
	jsr (%a0)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideoPlay..Signal:			| 0x193f2
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l %d3, -(%a7)
	move.l G.2f44(%a5), -(%a7)
	movea.l G.2f44(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0xc(%a0), %a0
	jsr (%a0)
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVideoPlay..UpdateButtons:			| 0x19420
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	moveq #28,%d0
	adda.l %d0, %a2
	movea.l %a2, %a4
	movea.l %a3, %a0
	moveq #28,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	movea.l %a3, %a0
	move.l 0x14(%a0), -(%a7)
	jsr JT.CMatch..HasNext(%a5)
	tst.l %d0
	beq.s L1945a
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L19468
L1945a:
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L19468:
	movea.l %a3, %a2
	moveq #28,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	movea.l %a3, %a0
	move.l 0x14(%a0), -(%a7)
	jsr JT.CMatch..HasPrevious(%a5)
	tst.l %d0
	beq.s L1948e
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L1949c
L1948e:
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L1949c:
	movea.l %a4, %a0
	move.b 0x1f(%a0), %d0
	ext.w %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	beq.s L194bc
	move.l #0x106, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L194ca
L194bc:
	move.l #0x106, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L194ca:
	move.l #0x12e, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l G.2f40(%a5), %d0
	beq.s L19524
	move.l G.2f40(%a5), -(%a7)
	jsr JT.CFMV..IsPlayFinished(%a5)
	tst.l %d0
	beq.s L19508
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L19524
L19508:
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L19524:
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..RefreshControls(%a5)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CVideoPlay..DoClick:			| 0x19538
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L19558
	bra.s L19578
L19558:
	move.l G.2f44(%a5), -(%a7)
	jsr JT.CMovie..IsMovieFinished(%a5)
	tst.l %d0
	beq.s L19566
	bra.s L19578
L19566:
	move.l #0x117, -(%a7)
	move.l %a2, -(%a7)
	movea.l %a2, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
L19578:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CVideoPlay..DisplayText:			| 0x19586
	link.w %a6, #0xfef0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l 0xc(%a6), %a2
	move.w 0x4(%a2), %d0
	ext.l %d0
	move.w (%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, %d3
	moveq #0,%d0
	move.l %d0, %d4
	moveq #0,%d0
	move.l %d0, %d5
	move.w 0x2(%a2), %d0
	ext.l %d0
	moveq #10,%d1
	add.l %d1, %d0
	move.l %d0, %d6
	move.l 0x10(%a6), -0x110(%a6)
	moveq #101,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	lea.l 0x90(%a0), %a0
	move.l %a0, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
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
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	lea.l -0x108(%a6), %a0
	move.l %a0, -0x10c(%a6)
L19624:
	movea.l -0x110(%a6), %a0
	tst.b (%a0)
	beq.w L196fc
	movea.l -0x110(%a6), %a0
	move.b (%a0), %d0
	moveq #32,%d1
	cmp.b %d1, %d0
	bne.s L19646
	move.l -0x110(%a6), -0x8(%a6)
	move.l -0x10c(%a6), -0x4(%a6)
L19646:
	move.l G.3afc(%a5), -(%a7)
	movea.l -0x110(%a6), %a0
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr JT.GCharWidth(%a5)
	addq.w #0x8, %a7
	add.l %d0, %d5
	movea.l -0x110(%a6), %a0
	addq.l #0x1, -0x110(%a6)
	move.b (%a0), %d0
	movea.l -0x10c(%a6), %a0
	addq.l #0x1, -0x10c(%a6)
	move.b %d0, (%a0)
	move.l %d5, %d0
	cmp.l %d3, %d0
	ble.s L19624
	moveq #0,%d0
	move.l %d0, %d5
	movea.l -0x8(%a6), %a0
	addq.w #0x1, %a0
	move.l %a0, -0x110(%a6)
	move.l -0x4(%a6), %d0
	move.l %d0, -0x10c(%a6)
	movea.l %d0, %a0
	clr.b (%a0)
	movea.l 0xc(%a6), %a2
	move.w 0x4(%a2), %d0
	ext.l %d0
	move.w (%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	movea.l %d0, %a3
	move.l G.3afc(%a5), -(%a7)
	pea.l -0x108(%a6)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	move.l %d0, %d1
	move.l %a3, %d0
	sub.l %d1, %d0
	bpl.s L196bc
	addq.l #0x1, %d0
L196bc:
	asr.l #0x1, %d0
	move.w (%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, %d7
	moveq #1,%d1
	move.l %d1, -(%a7)
	move.l %d6, -(%a7)
	move.l %d0, -(%a7)
	pea.l -0x108(%a6)
	move.l G.3afc(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	lea.l -0x108(%a6), %a0
	move.l %a0, -0x10c(%a6)
	addi.l #0xe, %d6
	bra.w L19624
L196fc:
	movea.l -0x10c(%a6), %a0
	clr.b (%a0)
	pea.l -0x108(%a6)
	jsr JT.strlen(%a5)
	addq.w #0x4, %a7
	tst.l %d0
	beq.s L19768
	movea.l 0xc(%a6), %a2
	move.w 0x4(%a2), %d0
	ext.l %d0
	move.w (%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	movea.l %d0, %a3
	move.l G.3afc(%a5), -(%a7)
	pea.l -0x108(%a6)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	move.l %d0, %d1
	move.l %a3, %d0
	sub.l %d1, %d0
	bpl.s L1973a
	addq.l #0x1, %d0
L1973a:
	asr.l #0x1, %d0
	move.w (%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, %d7
	moveq #1,%d1
	move.l %d1, -(%a7)
	move.l %d6, -(%a7)
	move.l %d0, -(%a7)
	pea.l -0x108(%a6)
	move.l G.3afc(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
L19768:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)
