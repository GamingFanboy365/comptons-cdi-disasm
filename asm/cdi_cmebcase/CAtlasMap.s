CAtlasMap..Initialize:			| 0x056c4
	link.w %a6, #0xfff4
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	moveq #28,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	movea.l %a4, %a2
	move.l %d0, 0x7c(%a2)
	moveq #28,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, 0x80(%a2)
	moveq #28,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, 0x88(%a2)
	moveq #28,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, 0x84(%a2)
	move.l #0xec, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.s L0572a
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a3
	movea.l %d0, %a0
	move.l %a3, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a3, (%a0)
L0572a:
	move.l -0xc(%a6), %d0
	move.l %d0, 0x70(%a2)
	pea.l G.3fb8(%a5)	| "ATLAS.DAT"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l 0x70(%a2), %a0
	move.l %d0, 0x4(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	moveq #0,%d0
	movea.l %a4, %a2
	move.l %d0, 0x160e(%a2)
	moveq #0,%d0
	move.l %d0, 0x1612(%a2)
	moveq #0,%d0
	move.l %d0, 0x1616(%a2)
	moveq #1,%d0
	move.l %d0, 0x66(%a2)
	moveq #0,%d0
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CAtlasMap..Start:			| 0x05774
	link.w %a6, #0xfff4
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), -0x4(%a6)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	move.l %a4, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x30(%a0), %a0
	jsr (%a0)
	moveq #13,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #13,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, G.3ad8(%a5)
	movea.l G.34c4(%a5), %a0
	move.l 0x3ae(%a0), %d0
	movea.l %a4, %a0
	move.l %d0, 0x1600(%a0)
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
	move.l %d0, -0xc(%a6)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransparency(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x101, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0xc(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d1
	ext.w %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	move.l #0x2710, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a4, %a0
	move.l %d0, 0x6c(%a0)
	tst.l %d0
	bne.s L058ba
	pea.l G.3fae(%a5)	| "CAtlasMap: no mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L058ba:
	movea.l %a4, %a2
	movea.l 0x70(%a2), %a0
	move.l 0x4(%a0), -(%a7)
	move.l 0x70(%a2), -(%a7)
	jsr JT.CMapDataFile..IDataFile(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L058dc
	pea.l G.3f9c(%a5)	| "CAtlasMap: can't open file"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L058dc:
	movea.l -0x4(%a6), %a2
	move.l 0x28(%a2), %d0
	movea.l %a4, %a3
	lea.l 0x160e(%a3), %a3
	move.l %d0, (%a3)
	move.l 0x24(%a2), %d0
	movea.l %a4, %a0
	move.l %d0, 0x1612(%a0)
	move.l #0x12c, -(%a7)
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x190, -(%a7)
	move.l (%a3), %d0
	neg.l %d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l 0x2c(%a2), %d0
	movea.l %a4, %a0
	move.l %d0, 0x1616(%a0)
	move.l %a0, -(%a7)
	jsr CAtlasMap..MapInit(%pc)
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
	movea.l %a4, %a0
	move.l 0x70(%a0), -(%a7)
	clr.w -(%a7)
	moveq #2,%d0
	move.w %d0, -(%a7)
	move.l 0x7c(%a0), -(%a7)
	jsr JT.CMapData..IData(%a5)
	movea.l %a4, %a0
	move.l 0x70(%a0), -(%a7)
	clr.w -(%a7)
	moveq #3,%d0
	move.w %d0, -(%a7)
	move.l 0x80(%a0), -(%a7)
	jsr JT.CMapData..IData(%a5)
	movea.l %a4, %a0
	move.l 0x70(%a0), -(%a7)
	moveq #1,%d0
	move.w %d0, -(%a7)
	moveq #4,%d0
	move.w %d0, -(%a7)
	move.l 0x84(%a0), -(%a7)
	jsr JT.CMapData..IData(%a5)
	movea.l %a4, %a0
	move.l 0x70(%a0), -(%a7)
	moveq #1,%d0
	move.w %d0, -(%a7)
	moveq #5,%d0
	move.w %d0, -(%a7)
	move.l 0x88(%a0), -(%a7)
	jsr JT.CMapData..IData(%a5)
	movea.l %a4, %a0
	lea.l 0x90(%a0), %a0
	move.l %a0, -(%a7)
	movea.l %a4, %a0
	move.l 0x70(%a0), -(%a7)
	move.l %a0, -(%a7)
	jsr JT.CAtlasMap..ILabData(%a5)
	movea.l %a4, %a0
	movea.l 0x70(%a0), %a1
	movea.l 0xd4(%a1), %a1
	movea.l 0x70(%a0), %a2
	adda.l 0x28(%a2), %a1
	movea.l 0x70(%a0), %a2
	suba.l 0xdc(%a2), %a1
	move.l %a1, -0x8(%a6)
	move.l %a1, 0xa2(%a0)
	movea.l 0x70(%a0), %a1
	move.l 0x2c(%a1), %d0
	moveq #6,%d1
	jsr JT.ULDIVT(%a5)
	movea.l %a4, %a0
	move.w %d0, 0xa6(%a0)
	movea.l 0x70(%a0), %a1
	movea.l 0xd0(%a1), %a1
	movea.l 0x70(%a0), %a2
	adda.l 0xc4(%a2), %a1
	movea.l 0x70(%a0), %a2
	suba.l 0xd8(%a2), %a1
	move.l %a1, G.3f22(%a5)
	moveq #-1,%d0
	move.w %d0, 0x6a(%a0)
	move.w #0x138, -(%a7)
	move.w #0x92, -(%a7)
	move.l %a0, -(%a7)
	jsr CAtlasMap..SetMapRect(%pc)
	moveq #1,%d0
	movea.l %a4, %a0
	move.l %d0, 0x161e(%a0)
	move.w 0x24(%a0), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.w 0x28(%a0), %d1
	ext.l %d1
	move.w 0x24(%a0), %d2
	ext.l %d2
	sub.l %d2, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.w 0x22(%a0), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.w 0x26(%a0), %d1
	ext.l %d1
	move.w 0x22(%a0), %d2
	ext.l %d2
	sub.l %d2, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.pt_pos(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a4, %a0
	move.w 0x24(%a0), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.w 0x28(%a0), %d1
	ext.l %d1
	move.w 0x24(%a0), %d2
	ext.l %d2
	sub.l %d2, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.w 0x22(%a0), %d0
	ext.l %d0
	asl.l #0x1, %d0
	move.w 0x26(%a0), %d1
	ext.l %d1
	move.w 0x22(%a0), %d2
	ext.l %d2
	sub.l %d2, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_pos(%a5)
	lea.l 0xc(%a7), %a7
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CAtlasMap..Close:			| 0x05acc
	link.w %a6, #0xfff8
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	clr.w %d0
	move.w %d0, -0x8(%a6)
	clr.w %d0
	move.w %d0, -0x6(%a6)
	movea.l G.34c4(%a5), %a2
	lea.l 0x3ae(%a2), %a2
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	move.w 0xc(%a0), %d0
	move.w %d0, -0x4(%a6)
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	move.w 0xe(%a0), %d0
	move.w %d0, -0x2(%a6)
	pea.l -0x8(%a6)
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.CGrafport..SetClip(%a5)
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
	move.l %a3, -(%a7)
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

CAtlasMap..DoCommand:			| 0x05b64
	link.w %a6, #0xffec
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l %d4, %d0
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L05bf2
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L05c4e
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L05c4e
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L05c54
	cmpi.l #0x110, %d0
	beq.w L05c6a
	cmpi.l #0x121, %d0
	beq.w L05cd2
	cmpi.l #0x122, %d0
	beq.w L05d20
	cmpi.l #0x143, %d0
	beq.w L05d66
	cmpi.l #0x142, %d0
	beq.w L05dbe
	cmpi.l #0x141, %d0
	beq.w L05e16
	cmpi.l #0x140, %d0
	beq.w L05e74
	cmpi.l #0x3e8, %d0
	beq.w L05ed0
	cmpi.l #0x7d0, %d0
	beq.w L05efa
	bra.w L05f24
L05bf2:
	movea.l %a3, %a2
	movea.l 0x70(%a2), %a0
	move.l 0x4(%a0), %d0
	move.l %d0, -0x10(%a6)
	move.l 0x1612(%a2), %d0
	move.l %d0, -0xc(%a6)
	move.l 0x160e(%a2), %d0
	move.l %d0, -0x8(%a6)
	move.l 0x1616(%a2), %d0
	move.l %d0, -0x4(%a6)
	movea.l G.34c4(%a5), %a0
	move.l 0x3c6(%a0), -(%a7)
	pea.l -0x10(%a6)
	moveq #16,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	move.l %a2, -(%a7)
	jsr CAtlasMap..Close(%pc)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L05f24
L05c4e:
	move.l %a3, -(%a7)
	jsr CAtlasMap..Close(%pc)
L05c54:
	move.l %d4, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L05f24
L05c6a:
	clr.l -(%a7)
	pea.l -0x14(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l %a3, %a2
	move.l 0x1612(%a2), %d0
	movea.l -0x14(%a6), %a0
	move.l %d0, 0x24(%a0)
	move.l 0x160e(%a2), %d0
	movea.l -0x14(%a6), %a0
	move.l %d0, 0x28(%a0)
	move.l 0x1616(%a2), %d0
	movea.l -0x14(%a6), %a0
	move.l %d0, 0x2c(%a0)
	movea.l G.34c4(%a5), %a0
	move.l 0x3f2(%a0), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	move.l %a2, -(%a7)
	jsr CAtlasMap..Close(%pc)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L05f24
L05cd2:
	movea.l %a3, %a2
	lea.l 0x1616(%a2), %a2
	addq.l #0x1, (%a2)
	move.l (%a2), %d0
	moveq #7,%d1
	cmp.l %d1, %d0
	ble.s L05ce6
	moveq #0,%d0
	bra.s L05ce8
L05ce6:
	moveq #1,%d0
L05ce8:
	move.l %d0, %d0
	movea.l %a3, %a0
	move.l %d0, 0x161e(%a0)
	move.l (%a2), %d0
	moveq #7,%d1
	cmp.l %d1, %d0
	blt.s L05d0e
	moveq #7,%d0
	movea.l %a3, %a0
	move.l %d0, 0x1616(%a0)
	move.l #0x136, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L05d0e:
	move.l #0x137, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.w L05f24
L05d20:
	movea.l %a3, %a2
	lea.l 0x1616(%a2), %a2
	subq.l #0x1, (%a2)
	move.l (%a2), %d0
	bpl.s L05d30
	moveq #0,%d0
	bra.s L05d32
L05d30:
	moveq #1,%d0
L05d32:
	move.l %d0, %d0
	movea.l %a3, %a0
	move.l %d0, 0x161e(%a0)
	move.l (%a2), %d0
	bgt.s L05d54
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x1616(%a0)
	move.l #0x137, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L05d54:
	move.l #0x136, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.w L05f24
L05d66:
	movea.l %a3, %a0
	move.l 0x1612(%a0), %d0
	cmpi.l #0xffffb9b0, %d0
	bne.s L05d78
	bra.w L05f24
L05d78:
	movea.l %a3, %a2
	lea.l 0x1612(%a2), %a2
	movea.l %a3, %a0
	move.l 0x1616(%a0), %d0
	asl.l #0x1, %d0
	lea.l G.3f80(%a5), %a0
	move.w (%a0, %d0.w), %d0
	ext.l %d0
	sub.l %d0, (%a2)
	move.l (%a2), %d0
	move.l #0xffffb9b0, %d3
	cmp.l %d3, %d0
	bge.s L05da0
	move.l %d3, (%a2)
L05da0:
	move.l #0x12c, -(%a7)
	movea.l %a3, %a2
	move.l 0x1612(%a2), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	moveq #1,%d0
	move.l %d0, 0x161e(%a2)
	bra.w L05f24
L05dbe:
	movea.l %a3, %a0
	move.l 0x1612(%a0), %d0
	cmpi.l #0x4650, %d0
	bne.s L05dd0
	bra.w L05f24
L05dd0:
	movea.l %a3, %a2
	lea.l 0x1612(%a2), %a2
	movea.l %a3, %a0
	move.l 0x1616(%a0), %d0
	asl.l #0x1, %d0
	lea.l G.3f80(%a5), %a0
	move.w (%a0, %d0.w), %d0
	ext.l %d0
	add.l %d0, (%a2)
	move.l (%a2), %d0
	move.l #0x4650, %d3
	cmp.l %d3, %d0
	ble.s L05df8
	move.l %d3, (%a2)
L05df8:
	move.l #0x12c, -(%a7)
	movea.l %a3, %a2
	move.l 0x1612(%a2), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	moveq #1,%d0
	move.l %d0, 0x161e(%a2)
	bra.w L05f24
L05e16:
	movea.l %a3, %a0
	move.l 0x160e(%a0), %d0
	cmpi.l #0xffffdcd8, %d0
	bne.s L05e28
	bra.w L05f24
L05e28:
	movea.l %a3, %a2
	lea.l 0x160e(%a2), %a2
	movea.l %a3, %a0
	move.l 0x1616(%a0), %d0
	asl.l #0x1, %d0
	lea.l G.3f80(%a5), %a0
	move.w (%a0, %d0.w), %d0
	ext.l %d0
	asr.l #0x1, %d0
	sub.l %d0, (%a2)
	move.l (%a2), %d0
	move.l #0xffffdcd8, %d3
	cmp.l %d3, %d0
	bge.s L05e52
	move.l %d3, (%a2)
L05e52:
	move.l #0x190, -(%a7)
	movea.l %a3, %a2
	move.l 0x160e(%a2), %d0
	neg.l %d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	moveq #1,%d0
	move.l %d0, 0x161e(%a2)
	bra.w L05f24
L05e74:
	movea.l %a3, %a0
	move.l 0x160e(%a0), %d0
	cmpi.l #0x2328, %d0
	bne.s L05e86
	bra.w L05f24
L05e86:
	movea.l %a3, %a2
	lea.l 0x160e(%a2), %a2
	movea.l %a3, %a0
	move.l 0x1616(%a0), %d0
	asl.l #0x1, %d0
	lea.l G.3f80(%a5), %a0
	move.w (%a0, %d0.w), %d0
	ext.l %d0
	asr.l #0x1, %d0
	add.l %d0, (%a2)
	move.l (%a2), %d0
	move.l #0x2328, %d3
	cmp.l %d3, %d0
	ble.s L05eb0
	move.l %d3, (%a2)
L05eb0:
	move.l #0x190, -(%a7)
	movea.l %a3, %a2
	move.l 0x160e(%a2), %d0
	neg.l %d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	moveq #1,%d0
	move.l %d0, 0x161e(%a2)
	bra.s L05f24
L05ed0:
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..GetCtlValue(%a5)
	move.l %d0, %d6
	movea.l %a3, %a0
	move.l 0x1612(%a0), %d1
	cmp.l %d0, %d1
	bne.s L05eec
	bra.s L05f24
L05eec:
	movea.l %a3, %a2
	move.l %d6, 0x1612(%a2)
	moveq #1,%d0
	move.l %d0, 0x161e(%a2)
	bra.s L05f24
L05efa:
	move.l #0x190, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..GetCtlValue(%a5)
	neg.l %d0
	move.l %d0, %d5
	movea.l %a3, %a0
	move.l 0x160e(%a0), %d1
	cmp.l %d0, %d1
	bne.s L05f18
	bra.s L05f24
L05f18:
	movea.l %a3, %a2
	move.l %d5, 0x160e(%a2)
	moveq #1,%d0
	move.l %d0, 0x161e(%a2)
L05f24:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CAtlasMap..SetInfo:			| 0x05f30
	link.w %a6, #0xfffc
	movem.l %d3/%a2, -(%a7)
	move.l G.3f6a(%a5), %d0
	move.l %d0, -0x4(%a6)
	movea.l 0x8(%a6), %a0
	moveq #58,%d1
	adda.l %d1, %a0
	move.l %a0, -(%a7)
	move.w 0xc(%a6), -(%a7)
	move.w 0xe(%a6), -(%a7)
	move.w 0xe(%a6), -(%a7)
	jsr JT.IDataPoint(%a5)
	move.l 0x8(%a6), -(%a7)
	jsr CAtlasMap..MapWidth(%pc)
	ext.l %d0
	asr.l #0x1, %d0
	movea.l 0x8(%a6), %a0
	move.w %d0, 0x4e(%a0)
	move.l 0x8(%a6), -(%a7)
	jsr CAtlasMap..MapHeight(%pc)
	ext.l %d0
	asr.l #0x1, %d0
	movea.l 0x8(%a6), %a0
	move.w %d0, 0x50(%a0)
	movea.l 0x8(%a6), %a0
	move.w 0x10(%a6), 0x1c(%a0)
	movea.l 0x8(%a6), %a2
	move.w 0x1c(%a2), %d0
	ext.l %d0
	move.l %d0, %d3
	move.l %d0, %d1
	mulu.w #0x64, %d0
	swap %d1
	mulu.w #0x64, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	moveq #100,%d1
	jsr JT.LDIVT(%a5)
	move.l %d0, %d3
	move.w %d3, 0x1e(%a2)
	move.l %d0, %d1
	jsr JT.ULMULT(%a5)
	move.l %d0, %d3
	move.l #0xfa0, %d0
	movea.l 0x8(%a6), %a2
	sub.l 0xc(%a2), %d0
	move.l %d3, %d1
	jsr JT.ULMULT(%a5)
	move.l #0x2710, %d1
	jsr JT.LDIVT(%a5)
	add.l 0xc(%a2), %d0
	move.l %d0, 0x10(%a2)
	movea.l 0x8(%a6), %a2
	move.l 0x10(%a2), %d0
	asr.l #0x5, %d0
	move.l 0x10(%a2), %d1
	asr.l #0x2, %d1
	add.l 0x10(%a2), %d1
	add.l %d1, %d0
	move.l %d0, 0x14(%a2)
	movea.l 0x8(%a6), %a2
	move.w 0x1c(%a2), -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CAtlasMap..ZoomToLevel(%a5)
	movea.l 0x8(%a6), %a0
	move.w %d0, 0x20(%a0)
	movea.l 0x8(%a6), %a2
	move.w 0x20(%a2), %d0
	moveq #7,%d1
	cmp.w %d1, %d0
	bge.s L0602a
	move.w 0x20(%a2), %d0
	ext.l %d0
	bra.s L0602c
L0602a:
	moveq #7,%d0
L0602c:
	moveq #1,%d1
	cmp.l %d1, %d0
	bge.s L06036
	moveq #1,%d0
	bra.s L0604a
L06036:
	move.w 0x20(%a2), %d0
	moveq #7,%d1
	cmp.w %d1, %d0
	bge.s L06048
	move.w 0x20(%a2), %d0
	ext.l %d0
	bra.s L0604a
L06048:
	moveq #7,%d0
L0604a:
	move.w %d0, 0x20(%a2)
	movea.l 0x8(%a6), %a2
	move.l 0x10(%a2), %d0
	move.l 0x10(%a2), %d1
	jsr JT.ULMULT(%a5)
	move.l %d0, 0x18(%a2)
	movea.l 0x8(%a6), %a2
	move.l 0x4e(%a2), -(%a7)
	move.l -0x4(%a6), -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CAtlasMap..PointDistance(%a5)
	movea.l 0x8(%a6), %a2
	move.l 0x18(%a2), %d1
	cmp.l %d1, %d0
	bgt.s L06084
	moveq #0,%d0
	bra.s L06086
L06084:
	moveq #1,%d0
L06086:
	move.l %d0, %d0
	move.l %d0, 0x5a(%a2)
	movea.l 0x8(%a6), %a0
	move.l 0x12(%a6), 0x5e(%a0)
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x12(%a7), %a7
	jmp (%a0)

CAtlasMap..SetMapRect:			| 0x060a4
	link.w %a6, #0xfff8
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.w 0xc(%a6), %d3
	move.w 0xe(%a6), %d4
	move.l #0x44415441, -(%a7)	| 'DATA'
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	movea.l %d0, %a4
	movea.l %a4, %a0
	addq.w #0x2, %a4
	move.w (%a0), %d0
	movea.l %a3, %a2
	move.w %d0, 0x22(%a2)
	movea.l %a4, %a0
	addq.w #0x2, %a4
	move.w (%a0), %d0
	move.w %d0, 0x24(%a2)
	movea.l %a4, %a0
	addq.w #0x2, %a4
	move.w (%a0), %d0
	move.w %d0, 0x26(%a2)
	movea.l %a4, %a0
	addq.w #0x2, %a4
	move.w (%a0), %d0
	move.w %d0, 0x28(%a2)
	clr.w %d0
	move.w %d0, 0x2a(%a2)
	clr.w %d0
	move.w %d0, 0x2c(%a2)
	move.w 0x26(%a2), %d0
	sub.w 0x22(%a2), %d0
	move.w %d0, 0x2e(%a2)
	move.w 0x28(%a2), %d0
	sub.w 0x24(%a2), %d0
	move.w %d0, 0x30(%a2)
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.w 0x24(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	subq.l #0x2, %d0
	move.w 0x26(%a2), %d1
	ext.l %d1
	move.w 0x22(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	subq.l #0x2, %d1
	cmp.l %d1, %d0
	bge.s L06152
	move.w 0x28(%a2), %d0
	ext.l %d0
	move.w 0x24(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	subq.l #0x2, %d0
	bra.s L06162
L06152:
	move.w 0x26(%a2), %d0
	ext.l %d0
	move.w 0x22(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	subq.l #0x2, %d0
L06162:
	asr.l #0x1, %d0
	move.l %d0, 0xc(%a2)
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CAtlasMap..MapWidth:			| 0x06174
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.w 0x26(%a2), %d0
	sub.w 0x22(%a2), %d0
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CAtlasMap..MapHeight:			| 0x06196
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.w 0x28(%a2), %d0
	sub.w 0x24(%a2), %d0
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CAtlasMap..DoMap:			| 0x061b8
	link.w %a6, #0xffc8
	movem.l %d3-%d7/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l 0x14(%a6), %d6
	move.l 0x18(%a6), %d7
	move.w %d6, -0x2c(%a6)
	move.w %d5, -0x2a(%a6)
	move.l %d7, %d0
	asl.l #0x1, %d0
	lea.l G.3f66(%a5), %a0
	move.w (%a0, %d0.w), %d0
	move.w %d0, -0x28(%a6)
	move.l %d4, -0x26(%a6)
	moveq #0,%d0
	move.l %d0, -0x22(%a6)
	lea.l -0x1e(%a6), %a0
	move.l -(%a0), -(%a7)
	move.l -(%a0), -(%a7)
	move.l -(%a0), -(%a7)
	move.w -(%a0), -(%a7)
	move.l %a3, -(%a7)
	jsr CAtlasMap..SetInfo(%pc)
	clr.w %d0
	move.w %d0, -0x38(%a6)
L0620e:
	move.w -0x38(%a6), %d3
	moveq #7,%d0
	cmp.w %d0, %d3
	bge.s L06232
	moveq #0,%d0
	move.w %d3, %d1
	ext.l %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	lea.l 0xa8(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.w #0x1, -0x38(%a6)
	bra.s L0620e
L06232:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0xd0(%a2)
	clr.w %d0
	move.w %d0, 0x12d6(%a2)
	clr.w %d0
	move.w %d0, 0x12d2(%a2)
	moveq #-1,%d0
	move.w %d0, 0x12d4(%a2)
	move.w 0x22(%a2), %d0
	move.w %d0, -0x34(%a6)
	move.w 0x26(%a2), %d0
	move.w %d0, -0x30(%a6)
	move.w 0x24(%a2), %d0
	move.w %d0, -0x32(%a6)
	move.w 0x28(%a2), %d0
	addq.w #0x1, %d0
	move.w %d0, -0x2e(%a6)
	pea.l -0x34(%a6)
	movea.l 0x1600(%a2), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.CGrafport..SetClip(%a5)
	tst.l 0x5a(%a2)
	beq.s L062ce
	moveq #19,%d0
	move.l %d0, -(%a7)
	pea.l -0x34(%a6)
	movea.l %a3, %a2
	lea.l 0x1600(%a2), %a2
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	pea.l -0x34(%a6)
	movea.l %a3, %a0
	move.w 0x4e(%a0), -(%a7)
	move.w 0x50(%a0), -(%a7)
	move.l 0x14(%a0), %d0
	move.w %d0, -(%a7)
	move.l 0x10(%a0), %d0
	move.w %d0, -(%a7)
	moveq #18,%d0
	move.b %d0, -(%a7)
	moveq #16,%d0
	move.b %d0, -(%a7)
	jsr JT.FillCircle(%a5)
	bra.s L062e8
L062ce:
	moveq #18,%d0
	move.l %d0, -(%a7)
	pea.l -0x34(%a6)
	movea.l %a3, %a0
	movea.l 0x1600(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
L062e8:
	move.l %a3, -(%a7)
	jsr JT.CAtlasMap..SetLLWind(%a5)
	moveq #0,%d0
	movea.l %a3, %a2
	lea.l 0x161a(%a2), %a2
	move.l %d0, (%a2)
	move.l %a3, -(%a7)
	jsr JT.CAtlasMap..Draw(%a5)
	tst.l (%a2)
	bne.s L0630a
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x161e(%a0)
L0630a:
	movem.l (%a7)+, %d3-%d7/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

SetFontColor:			| 0x06318
	link.w %a6, #0xfff0
	movem.l %d3-%d7, -(%a7)
	move.l 0x8(%a6), %d4
	move.l 0xc(%a6), %d5
	move.l 0x10(%a6), %d6
	move.l 0x14(%a6), %d7
	moveq #0,%d0
	move.l %d0, -0x10(%a6)
L06336:
	cmpi.l #0xa, -0x10(%a6)
	bge.s L063b6
	move.l %d5, %d3
	move.l %d3, %d0
	sub.l 0x18(%a6), %d0
	move.l -0x10(%a6), %d1
	jsr JT.ULMULT(%a5)
	moveq #10,%d1
	jsr JT.LDIVT(%a5)
	sub.l %d0, %d3
	move.l %d3, -0xc(%a6)
	move.l %d6, %d3
	move.l %d3, %d0
	sub.l 0x1c(%a6), %d0
	move.l -0x10(%a6), %d1
	jsr JT.ULMULT(%a5)
	moveq #10,%d1
	jsr JT.LDIVT(%a5)
	sub.l %d0, %d3
	move.l %d3, -0x8(%a6)
	move.l %d7, %d3
	move.l %d3, %d0
	sub.l 0x20(%a6), %d0
	move.l -0x10(%a6), %d1
	jsr JT.ULMULT(%a5)
	moveq #10,%d1
	jsr JT.LDIVT(%a5)
	sub.l %d0, %d3
	move.l %d3, -0x4(%a6)
	move.l %d4, %d0
	add.l -0x10(%a6), %d0
	move.l %d0, -(%a7)
	move.l -0xc(%a6), -(%a7)
	move.l -0x8(%a6), -(%a7)
	move.l -0x4(%a6), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	addq.l #0x1, -0x10(%a6)
	bra.s L06336
L063b6:
	movem.l (%a7)+, %d3-%d7
	unlk %a6
	rts

CAtlasMap..MapInit:			| 0x063be
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x7, %d0
	move.l %d0, %d3
	moveq #16,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	moveq #100,%d0
	move.l %d0, -(%a7)
	moveq #100,%d0
	move.l %d0, -(%a7)
	moveq #100,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	move.l %d3, %d0
	moveq #17,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l #0xdc, -(%a7)
	move.l #0xdc, -(%a7)
	move.l #0xdc, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	move.l %d3, %d0
	moveq #18,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l #0xf0, -(%a7)
	move.l #0xf0, -(%a7)
	move.l #0xaa, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	move.l %d3, %d0
	moveq #19,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l #0x96, -(%a7)
	move.l #0x96, -(%a7)
	move.l #0xf0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	move.l %d3, %d0
	moveq #20,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l #0x9b, -(%a7)
	move.l #0xd7, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	move.l %d3, %d0
	moveq #21,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	move.l %d3, %d0
	moveq #22,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	moveq #75,%d0
	move.l %d0, -(%a7)
	move.l #0xa2, -(%a7)
	move.l #0x91, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	move.l %d3, %d0
	moveq #24,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	move.l %d3, %d0
	moveq #23,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l #0xb4, -(%a7)
	move.l #0xb4, -(%a7)
	move.l #0xb4, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l %d3, %d0
	moveq #60,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	jsr SetFontColor(%pc)
	lea.l 0x1c(%a7), %a7
	moveq #20,%d0
	move.l %d0, -(%a7)
	moveq #60,%d0
	move.l %d0, -(%a7)
	move.l #0xc8, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l #0xff, -(%a7)
	move.l %d3, %d0
	moveq #70,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	jsr SetFontColor(%pc)
	lea.l 0x1c(%a7), %a7
	move.l #0xc8, -(%a7)
	moveq #60,%d0
	move.l %d0, -(%a7)
	moveq #60,%d0
	move.l %d0, -(%a7)
	move.l #0xff, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %d3, %d0
	moveq #80,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	jsr SetFontColor(%pc)
	lea.l 0x1c(%a7), %a7
	moveq #60,%d0
	move.l %d0, -(%a7)
	moveq #60,%d0
	move.l %d0, -(%a7)
	moveq #60,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %d3, %d0
	moveq #90,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	jsr SetFontColor(%pc)
	lea.l 0x1c(%a7), %a7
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
	move.l #0x135, -(%a7)
	move.l #0x110, -(%a7)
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
	move.l #0x136, -(%a7)
	move.l #0x121, -(%a7)
	clr.l -(%a7)
	movea.l %a3, %a2
	lea.l 0x1616(%a2), %a2
	move.l (%a2), %d0
	moveq #7,%d1
	cmp.l %d1, %d0
	blt.s L06696
	moveq #0,%d0
	bra.s L06698
L06696:
	moveq #1,%d0
L06698:
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x137, -(%a7)
	move.l #0x122, -(%a7)
	clr.l -(%a7)
	tst.l (%a2)
	bne.s L066c8
	moveq #0,%d0
	bra.s L066ca
L066c8:
	moveq #1,%d0
L066ca:
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x12c, -(%a7)
	move.l #0x143, -(%a7)
	move.l #0x142, -(%a7)
	move.l #0x3e8, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateScrollBar(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x190, -(%a7)
	move.l #0x140, -(%a7)
	move.l #0x141, -(%a7)
	move.l #0x7d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateScrollBar(%a5)
	move.l #0x12c, -(%a7)
	move.l #0xffffb9b0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlMin(%a5)
	move.l #0x190, -(%a7)
	move.l #0xffffdcd8, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlMin(%a5)
	move.l #0x12c, -(%a7)
	move.l #0x4650, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlMax(%a5)
	move.l #0x190, -(%a7)
	move.l #0x2328, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlMax(%a5)
	move.l #0x12c, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x190, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CAtlasMap..DoIdle:			| 0x067c4
	link.w %a6, #0xffd4
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a0
	tst.l 0x161e(%a0)
	beq.s L067f6
	movea.l %a4, %a2
	move.l 0x1616(%a2), -(%a7)
	move.l 0x160e(%a2), -(%a7)
	move.l 0x1612(%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CAtlasMap..DoMap(%pc)
	moveq #-1,%d0
	move.w %d0, 0x6a(%a2)
L067f6:
	movea.l %a4, %a2
	movea.l 0x1600(%a2), %a3
	movea.l 0xc(%a3), %a0
	move.w 0x12(%a0), %d0
	move.w %d0, -0x18(%a6)
	movea.l 0xc(%a3), %a0
	move.w 0x14(%a0), %d0
	move.w %d0, -0x16(%a6)
	pea.l -0x2c(%a6)
	jsr JT.GetPtr(%a5)
	addq.w #0x4, %a7
	moveq #-1,%d0
	move.l %d0, %d6
	moveq #0,%d0
	move.l %d0, %d7
	lea.l 0xd2(%a2), %a2
	move.l %a2, -0x20(%a6)
L0682e:
	movea.l %a4, %a0
	move.w 0x12d2(%a0), %d0
	ext.l %d0
	cmp.l %d7, %d0
	ble.w L068bc
	movea.l -0x20(%a6), %a0
	tst.w 0x10(%a0)
	bne.s L06848
	bra.s L068b0
L06848:
	movea.l -0x20(%a6), %a0
	addq.w #0x4, %a0
	lea.l -0x28(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	movea.l %a4, %a2
	move.w 0x2a(%a2), %d0
	cmp.w -0x28(%a6), %d0
	bgt.s L06880
	move.w 0x2e(%a2), %d0
	cmp.w -0x24(%a6), %d0
	blt.s L06880
	move.w 0x2c(%a2), %d0
	cmp.w -0x26(%a6), %d0
	bgt.s L06880
	move.w 0x30(%a2), %d0
	cmp.w -0x22(%a6), %d0
	bge.s L06882
L06880:
	bra.s L068b0
L06882:
	move.w -0x18(%a6), %d3
	add.w %d3, -0x28(%a6)
	add.w %d3, -0x24(%a6)
	move.w -0x16(%a6), %d3
	add.w %d3, -0x26(%a6)
	add.w %d3, -0x22(%a6)
	pea.l -0x28(%a6)
	move.l -0x2c(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.s L068b0
	move.l %d7, %d6
	bra.s L068bc
L068b0:
	addq.l #0x1, %d7
	moveq #18,%d0
	add.l %d0, -0x20(%a6)
	bra.w L0682e
L068bc:
	movea.l %a4, %a0
	move.w 0x6a(%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	beq.s L06944
	movea.l %a4, %a0
	move.w 0x6a(%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	beq.s L06926
	movea.l %a4, %a2
	move.w 0x6a(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x12, %d0
	swap %d1
	mulu.w #0x12, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	lea.l 0xd2(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	addq.w #0x4, %a0
	lea.l -0x8(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.w -0x18(%a6), %d3
	add.w %d3, -0x8(%a6)
	add.w %d3, -0x4(%a6)
	move.w -0x16(%a6), %d3
	add.w %d3, -0x6(%a6)
	add.w %d3, -0x2(%a6)
	pea.l -0x8(%a6)
	clr.l -(%a7)
	clr.b -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CAtlasMap..HiliteLabel(%a5)
L06926:
	cmpi.l #0xffffffff, %d6
	beq.s L0693e
	pea.l -0x28(%a6)
	clr.l -(%a7)
	moveq #1,%d0
	move.b %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CAtlasMap..HiliteLabel(%a5)
L0693e:
	movea.l %a4, %a0
	move.w %d6, 0x6a(%a0)
L06944:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CAtlasMap..DoClick:			| 0x06950
	link.w %a6, #0xffac
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0x10(%a6), %d3
	movea.l %a4, %a0
	moveq #34,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0x14(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L0697a
	jmp L06b26(%pc)
L0697a:
	movea.l 0xc(%a6), %a0
	move.b 0x8(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.s L0698c
	jmp L06b26(%pc)
L0698c:
	movea.l %a4, %a2
	lea.l 0x1666(%a2), %a2
	clr.b (%a2)
	movea.l 0xc(%a6), %a3
	move.w 0x4(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x6(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x54(%a6)
	pea.l -0x50(%a6)
	move.l %a2, -(%a7)
	pea.l -0x8(%a6)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CAtlasMap..XYToLatLon(%a5)
	move.l %d0, %d4
	moveq #-2,%d1
	cmp.l %d1, %d0
	bne.s L069cc
	jmp L06b26(%pc)
L069cc:
	cmpi.l #0xffffffff, %d4
	beq.w L06ade
	movea.l %a4, %a0
	tst.b 0x1666(%a0)
	beq.w L06ade
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L069fc
	move.l #0x4b4, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L06b26(%pc)
L069fc:
	move.l %a4, -(%a7)
	jsr CAtlasMap..SetKeyMap(%pc)
	clr.l -(%a7)
	pea.l -0x4(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l %a4, %a0
	move.l 0x1612(%a0), %d0
	movea.l -0x4(%a6), %a1
	move.l %d0, 0x24(%a1)
	move.l 0x160e(%a0), %d0
	movea.l -0x4(%a6), %a1
	move.l %d0, 0x28(%a1)
	move.l 0x1616(%a0), %d0
	movea.l -0x4(%a6), %a0
	move.l %d0, 0x2c(%a0)
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L06a54
	move.l #0x4b4, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L06b26(%pc)
L06a54:
	movea.l -0x8(%a6), %a0
	tst.l (%a0)
	beq.s L06a6a
	movea.l G.34c4(%a5), %a0
	movea.l 0x3d2(%a0), %a0
	move.l 0x4fa(%a0), %d0
	bpl.s L06a6e
L06a6a:
	jmp L06b26(%pc)
L06a6e:
	moveq #54,%d0
	move.l %d0, -(%a7)
	pea.l -0x4c(%a6)
	move.l -0x8(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.w -0x18(%a6), %d0
	ext.l %d0
	move.l %d0, -0x16(%a6)
	clr.w %d0
	move.w %d0, -0x12(%a6)
	moveq #-1,%d0
	move.w %d0, -0xe(%a6)
	moveq #-1,%d0
	move.w %d0, -0x10(%a6)
	movea.l G.34c4(%a5), %a2
	lea.l 0x3d2(%a2), %a2
	movea.l (%a2), %a0
	move.l 0x4fa(%a0), %d0
	move.l %d0, -0xc(%a6)
	move.l (%a2), -(%a7)
	pea.l -0x4c(%a6)
	moveq #68,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	move.l %a4, -(%a7)
	jsr CAtlasMap..Close(%pc)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.s L06b26
L06ade:
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L06aea
	bra.s L06b26
L06aea:
	movea.l %a4, %a2
	move.l -0x54(%a6), 0x160e(%a2)
	move.l -0x50(%a6), 0x1612(%a2)
	move.l #0x12c, -(%a7)
	move.l -0x50(%a6), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x190, -(%a7)
	move.l -0x54(%a6), %d0
	neg.l %d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	moveq #1,%d0
	move.l %d0, 0x161e(%a2)
L06b26:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CAtlasMap..SetKeyMap:			| 0x06b34
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CAtlasMap..SaveArea:			| 0x06b48
	link.w %a6, #0xfffc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	move.l 0x18(%a6), %d6
	movea.l 0x1c(%a6), %a3
	movea.l %a3, %a0
	move.l 0x4(%a0), %d0
	movea.l %d0, %a4
	movea.l %a2, %a0
	move.l 0x6c(%a0), %d0
	move.l %d0, -0x4(%a6)
	move.l %d4, %d0
	move.l %d3, %d1
	jsr JT.ULMULT(%a5)
	cmpi.l #0x2710, %d0
	ble.s L06b8c
	bra.s L06bd6
L06b8c:
	movea.l %a2, %a0
	move.l 0x6c(%a0), %d0
	move.l %d0, -0x4(%a6)
	movea.l %a3, %a0
	move.w 0x10(%a0), %d0
	ext.l %d0
	move.l %d5, %d1
	jsr JT.ULMULT(%a5)
	add.l %d6, %d0
	adda.l %d0, %a4
	moveq #0,%d0
	move.l %d0, %d7
L06bac:
	move.l %d7, %d0
	cmp.l %d3, %d0
	bge.s L06bd6
	move.l %d4, -(%a7)
	move.l -0x4(%a6), -(%a7)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a3, %a0
	move.w 0x10(%a0), %d0
	ext.l %d0
	adda.l %d0, %a4
	move.l %d4, %d0
	add.l %d0, -0x4(%a6)
	addq.l #0x1, %d7
	bra.s L06bac
L06bd6:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x18(%a7), %a7
	jmp (%a0)

CAtlasMap..RestoreSavedArea:			| 0x06be4
	link.w %a6, #0xfffc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	move.l 0x18(%a6), %d6
	movea.l 0x1c(%a6), %a3
	movea.l %a2, %a0
	move.l 0x6c(%a0), %d0
	movea.l %d0, %a4
	movea.l %a3, %a0
	move.l 0x4(%a0), %d0
	move.l %d0, -0x4(%a6)
	move.l %d4, %d0
	move.l %d3, %d1
	jsr JT.ULMULT(%a5)
	cmpi.l #0x2710, %d0
	ble.s L06c28
	bra.s L06c6a
L06c28:
	movea.l %a3, %a0
	move.w 0x10(%a0), %d0
	ext.l %d0
	move.l %d5, %d1
	jsr JT.ULMULT(%a5)
	add.l %d6, %d0
	add.l %d0, -0x4(%a6)
	moveq #0,%d0
	move.l %d0, %d7
L06c40:
	move.l %d7, %d0
	cmp.l %d3, %d0
	bge.s L06c6a
	move.l %d4, -(%a7)
	move.l -0x4(%a6), -(%a7)
	move.l %a4, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a3, %a0
	move.w 0x10(%a0), %d0
	ext.l %d0
	add.l %d0, -0x4(%a6)
	move.l %d4, %d0
	adda.l %d0, %a4
	addq.l #0x1, %d7
	bra.s L06c40
L06c6a:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x18(%a7), %a7
	jmp (%a0)
