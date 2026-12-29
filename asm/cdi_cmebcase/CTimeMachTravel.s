CTimeMachTravel..Initialize:			| 0x15ada
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l %a2, %d3
	movea.l %d3, %a0
	move.l %d3, 0x4(%a0)
	movea.l G.34c4(%a5), %a1
	movea.l 0x3ae(%a1), %a1
	movea.l 0xc(%a1), %a1
	move.b 0x1b(%a1), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, 0x10(%a0)
	moveq #0,%d0
	move.l %d0, 0x36(%a0)
	moveq #0,%d0
	move.l %d0, 0x14(%a0)
	pea.l G.37ca(%a5)	| "FTimeMachFuture.RTR"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %d3, %a0
	move.l %d0, 0x496(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	pea.l G.37b6(%a5)	| "STimeMachFuture.RTR"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %a2, %a0
	move.l %d0, 0x49a(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	pea.l G.37a2(%a5)	| "FTimeMachPast.RTR"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %a2, %a0
	move.l %d0, 0x49e(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	pea.l G.3790(%a5)	| "STimeMachPast.RTR"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l %a2, %a0
	move.l %d0, 0x4a2(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CTimeMachTravel..Start:			| 0x15b80
	link.w %a6, #0xfff0
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d0
	move.l %d0, -0x8(%a6)
	movea.l %d0, %a0
	move.l (%a0), %d0
	move.l %d0, %d6
	clr.l -(%a7)
	pea.l -0x8(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	moveq #0,%d0
	movea.l -0x8(%a6), %a0
	move.l %d0, (%a0)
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
	moveq #9,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #9,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	moveq #8,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l %d0, 0x4c(%a0)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l %d0, 0x4c(%a0)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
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
	move.l %d0, -0x10(%a6)
	movea.l %d0, %a0
	clr.b 0x4(%a0)
	clr.b 0x5(%a0)
	clr.b 0x6(%a0)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x101, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x10(%a6)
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
	move.l #0x132, -(%a7)
	move.l #0x11c, -(%a7)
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
	move.l #0x13d, -(%a7)
	move.l #0x145, -(%a7)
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
	move.l #0x13c, -(%a7)
	move.l #0x144, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0xa00, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #15,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #28,%d0
	move.l %d0, -(%a7)
	moveq #28,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateScrollBar(%a5)
	moveq #127,%d0
	move.l %d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a2
	movea.l 0xc(%a2), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.l %d6, %d0
	beq.s L15ec2
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	move.l G.2f40(%a5), -(%a7)
	jsr JT.CFMV..Stop(%a5)
L15ec2:
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_show(%a5)
	addq.w #0x4, %a7
	clr.w %d0
	movea.l %a4, %a2
	move.w %d0, 0x45e(%a2)
	moveq #1,%d0
	move.w %d0, 0x460(%a2)
	moveq #-1,%d0
	move.w %d0, 0x466(%a2)
	clr.w %d0
	move.w %d0, 0x464(%a2)
	moveq #29,%d0
	move.w %d0, 0x468(%a2)
	clr.b 0x34(%a2)
	moveq #0,%d0
	move.l %d0, 0x36(%a2)
	moveq #0,%d0
	move.l %d0, 0x14(%a2)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a3
	movea.l 0xc(%a3), %a0
	move.w 0x10(%a0), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x4d, %d0
	swap %d1
	mulu.w #0x4d, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0xc(%a3), %a0
	add.l 0x4(%a0), %d0
	move.l %d0, 0x46a(%a2)
	move.l %d0, 0x476(%a2)
	moveq #0,%d0
	move.l %d0, %d5
L15f34:
	move.l %d5, %d3
	cmpi.l #0x2d64, %d3
	bge.s L15f4e
	movea.l %a4, %a0
	movea.l 0x46a(%a0), %a0
	adda.l %d3, %a0
	move.b #0x7f, (%a0)
	addq.l #0x1, %d5
	bra.s L15f34
L15f4e:
	moveq #1,%d0
	move.l %d0, %d4
L15f52:
	cmpi.l #0x3, %d4
	bge.w L15fda
	move.l #0x2d64, -(%a7)
	movea.l %a4, %a2
	move.l 0x10(%a2), -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d4, %d1
	asl.l #0x2, %d1
	lea.l 0x46a(%a2), %a2
	add.l %a2, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	tst.l %d0
	bne.s L15f8c
	pea.l G.377e(%a5)	| "No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L15f8c:
	move.l %d4, %d3
	asl.l #0x2, %d3
	movea.l %a4, %a2
	lea.l 0x46a(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), %d0
	move.l %d4, %d1
	asl.l #0x2, %d1
	movea.l %a4, %a0
	lea.l 0x476(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	moveq #0,%d0
	move.l %d0, %d5
L15fb0:
	move.l %d5, %d3
	cmpi.l #0x2d64, %d3
	bge.s L15fd4
	move.l %d4, %d0
	asl.l #0x2, %d0
	movea.l %a4, %a0
	lea.l 0x46a(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	adda.l %d3, %a0
	move.b #0x7f, (%a0)
	addq.l #0x1, %d5
	bra.s L15fb0
L15fd4:
	addq.l #0x1, %d4
	bra.w L15f52
L15fda:
	move.l #0x42494e20, -(%a7)	| 'BIN '
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	movea.l %a4, %a2
	move.l %d0, 0x48e(%a2)
	move.l #0x42494e20, -(%a7)	| 'BIN '
	move.l #0x101, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, 0x492(%a2)
	lea.l G.1c82(%a5), %a0
	move.l %a0, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, %d4
L16018:
	cmpi.l #0x380, %d4
	bge.s L16032
	movea.l -0xc(%a6), %a0
	addq.l #0x4, -0xc(%a6)
	move.l #0x10000000, (%a0)
	addq.l #0x1, %d4
	bra.s L16018
L16032:
	move.l #0x78000402, G.1c6a(%a5)
	moveq #77,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #112,%d0
	move.l %d0, -(%a7)
	moveq #8,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a2
	move.l 0x10(%a2), %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	clr.w -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..SetAnimStart(%pc)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..LoadOneFrame(%pc)
	move.l #0x49464620, -(%a7)	| 'IFF '
	move.l #0x3e8, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x4(%a6)
	move.b 0x34(%a2), %d1
	ext.w %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..LinkFrame(%pc)
	move.l -0x4(%a6), %d0
	beq.s L160d2
	move.l #0x2d46, -(%a7)
	move.b 0x34(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x46a(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	moveq #30,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
L160d2:
	move.l #0x80, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CTimeMachTravel..Close:			| 0x160fe
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..StopAnim(%pc)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	move.l #0x80, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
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
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l %d0, 0x4c(%a0)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l %d0, 0x4c(%a0)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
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

CTimeMachTravel..DoCommand:			| 0x161c6
	link.w %a6, #0xfff4
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l %d4, %d0
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L16230
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L16230
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L16236
	cmpi.l #0x10b, %d0
	beq.s L1625e
	cmpi.l #0x11b, %d0
	beq.w L162a4
	cmpi.l #0x11c, %d0
	beq.w L1632e
	cmpi.l #0x117, %d0
	beq.w L163b8
	moveq #15,%d1
	cmp.l %d1, %d0
	beq.w L163ea
	cmpi.l #0x145, %d0
	beq.w L164d2
	cmpi.l #0x144, %d0
	beq.w L1657c
	bra.w L1662a
L16230:
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..Close(%pc)
L16236:
	move.l #0x117, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	move.l %d4, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L1662a
L1625e:
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..Close(%pc)
	movea.l %a3, %a0
	move.w 0x468(%a0), %d0
	move.w %d0, -0xc(%a6)
	clr.w %d0
	move.w %d0, -0xa(%a6)
	movea.l G.34c4(%a5), %a0
	move.l 0x3e2(%a0), -(%a7)
	pea.l -0xc(%a6)
	moveq #4,%d0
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
	bra.w L1662a
L162a4:
	movea.l %a3, %a0
	move.w 0x460(%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.s L162ea
	movea.l %a3, %a0
	tst.l 0x36(%a0)
	beq.s L162dc
	movea.l %a3, %a0
	tst.w 0x45e(%a0)
	bne.s L1631c
	moveq #1,%d0
	movea.l %a3, %a2
	move.w %d0, 0x45e(%a2)
	move.w 0x466(%a2), %d3
	asr.w #0x1, %d3
	move.w %d3, 0x466(%a2)
	move.w %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..PlayAnim(%pc)
	bra.s L1631c
L162dc:
	movea.l %a3, %a2
	move.w 0x466(%a2), -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..PlayAnim(%pc)
	bra.s L1631c
L162ea:
	movea.l %a3, %a0
	tst.l 0x36(%a0)
	beq.s L16316
	movea.l %a3, %a2
	move.w 0x466(%a2), %d0
	movea.l %a2, %a0
	lea.l 0x45e(%a2), %a2
	move.w (%a2), %d1
	ext.l %d1
	move.l %a2, -0x8(%a6)
	movea.l %a0, %a2
	asl.w %d1, %d0
	move.w %d0, 0x466(%a2)
	clr.w %d0
	movea.l -0x8(%a6), %a0
	move.w %d0, (%a0)
L16316:
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..ReverseAnim(%pc)
L1631c:
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.w L1662a
L1632e:
	movea.l %a3, %a0
	move.w 0x460(%a0), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L16374
	movea.l %a3, %a0
	tst.l 0x36(%a0)
	beq.s L16366
	movea.l %a3, %a0
	tst.w 0x45e(%a0)
	bne.s L163a6
	move.w %d1, %d0
	movea.l %a3, %a2
	move.w %d0, 0x45e(%a2)
	move.w 0x466(%a2), %d3
	asr.w #0x1, %d3
	move.w %d3, 0x466(%a2)
	move.w %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..PlayAnim(%pc)
	bra.s L163a6
L16366:
	movea.l %a3, %a2
	move.w 0x466(%a2), -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..PlayAnim(%pc)
	bra.s L163a6
L16374:
	movea.l %a3, %a0
	tst.l 0x36(%a0)
	beq.s L163a0
	movea.l %a3, %a2
	move.w 0x466(%a2), %d0
	movea.l %a2, %a0
	lea.l 0x45e(%a2), %a2
	move.w (%a2), %d1
	ext.l %d1
	move.l %a2, -0x4(%a6)
	movea.l %a0, %a2
	asl.w %d1, %d0
	move.w %d0, 0x466(%a2)
	clr.w %d0
	movea.l -0x4(%a6), %a0
	move.w %d0, (%a0)
L163a0:
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..ReverseAnim(%pc)
L163a6:
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.w L1662a
L163b8:
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..StopAnim(%pc)
	movea.l %a3, %a0
	move.w 0x466(%a0), %d0
	movea.l %a0, %a2
	lea.l 0x45e(%a2), %a2
	move.w (%a2), %d1
	ext.l %d1
	asl.w %d1, %d0
	move.w %d0, 0x466(%a0)
	clr.w %d0
	move.w %d0, (%a2)
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.w L1662a
L163ea:
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..StopAnim(%pc)
	move.l #0xa00, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..GetCtlValue(%a5)
	movea.l %a3, %a0
	move.w %d0, 0x468(%a0)
	tst.w %d0
	bne.s L1642e
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0x468(%a0)
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L1644a
L1642e:
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L1644a:
	movea.l %a3, %a0
	move.w 0x468(%a0), %d0
	moveq #28,%d1
	cmp.w %d1, %d0
	blt.s L1647c
	move.w %d1, %d0
	movea.l %a3, %a0
	move.w %d0, 0x468(%a0)
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L16498
L1647c:
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L16498:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x45e(%a2)
	moveq #1,%d0
	move.w %d0, 0x460(%a2)
	move.w 0x468(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..GetFrameID(%pc)
	subq.w #0x8, %d0
	move.w %d0, 0x466(%a2)
	move.w %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..SetAnimStart(%pc)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..LoadOneFrame(%pc)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..DisplayTimePeriod(%pc)
	bra.w L1662a
L164d2:
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..StopAnim(%pc)
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0x45e(%a0)
	moveq #1,%d0
	move.w %d0, 0x460(%a0)
	subq.w #0x1, 0x468(%a0)
	move.w 0x468(%a0), %d0
	bgt.s L16516
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0x468(%a0)
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L16532
L16516:
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L16532:
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	movea.l %a3, %a2
	move.w 0x468(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..GetFrameID(%pc)
	subq.w #0x8, %d0
	move.w %d0, 0x466(%a2)
	move.w %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..SetAnimStart(%pc)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..LoadOneFrame(%pc)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..DisplayTimePeriod(%pc)
	bra.w L1662a
L1657c:
	movea.l %a3, %a0
	addq.w #0x1, 0x468(%a0)
	move.w 0x468(%a0), %d0
	moveq #28,%d1
	cmp.w %d1, %d0
	blt.s L165b2
	move.w %d1, %d0
	movea.l %a3, %a0
	move.w %d0, 0x468(%a0)
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L165ce
L165b2:
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L165ce:
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..StopAnim(%pc)
	movea.l %a3, %a0
	move.w 0x468(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr CTimeMachTravel..GetFrameID(%pc)
	subq.w #0x8, %d0
	movea.l %a3, %a0
	move.w %d0, 0x466(%a0)
	move.w %d0, -(%a7)
	move.l %a0, -(%a7)
	jsr CTimeMachTravel..SetAnimStart(%pc)
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..LoadOneFrame(%pc)
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..DisplayTimePeriod(%pc)
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0x45e(%a0)
	moveq #1,%d0
	move.w %d0, 0x460(%a0)
L1662a:
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CTimeMachTravel..DoIdle:			| 0x16636
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l %a3, -(%a7)
	jsr JT.CDiscAnimation..IsAnimationFinished(%a5)
	tst.l %d0
	bne.s L16656
	move.l %a3, -(%a7)
	jsr JT.CDiscAnimation..EorReceived(%a5)
	tst.l %d0
	beq.s L1666c
L16656:
	move.l #0x117, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	bra.w L167c8
L1666c:
	move.l %a3, -(%a7)
	jsr JT.CDiscAnimation..TriggerReceived(%a5)
	tst.l %d0
	beq.w L167c8
	movea.l %a3, %a2
	addq.b #0x1, 0x34(%a2)
	move.b 0x34(%a2), %d0
	moveq #2,%d1
	cmp.b %d1, %d0
	ble.s L1668c
	clr.b 0x34(%a2)
L1668c:
	movea.l %a3, %a2
	move.b 0x34(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..LinkFrame(%pc)
	move.b 0x34(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.b 0x34(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x46a(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	move.l #0x2d64, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CDiscAnimation..SetAnimationPcl(%a5)
	movea.l %a3, %a0
	move.w 0x460(%a0), %d0
	add.w %d0, 0x466(%a0)
	movea.l %a0, %a2
	lea.l 0x464(%a2), %a2
	addq.w #0x1, (%a2)
	move.w (%a2), %d0
	moveq #2,%d1
	cmp.w %d1, %d0
	ble.s L166e6
	clr.w %d0
	move.w %d0, (%a2)
L166e6:
	movea.l %a3, %a2
	move.w 0x466(%a2), -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..GetTimePeriod(%pc)
	move.w %d0, %d3
	move.w 0x468(%a2), %d1
	cmp.w %d0, %d1
	beq.w L167c8
	movea.l %a3, %a2
	lea.l 0x468(%a2), %a2
	move.w %d3, (%a2)
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..DisplayTimePeriod(%pc)
	move.w (%a2), %d0
	moveq #28,%d1
	cmp.w %d1, %d0
	blt.s L1674e
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L167c8
L1674e:
	movea.l %a3, %a0
	tst.w 0x468(%a0)
	bne.s L16790
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L167c8
L16790:
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x13d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x13c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
L167c8:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CTimeMachTravel..DoClick:			| 0x167d4
	link.w %a6, #0xfff8
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x10(%a6), %d4
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L16804
	move.l #0xcf, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L16942(%pc)
L16804:
	move.l #0x117, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	move.l #0xbd, -(%a7)
	move.l #0x12c, -(%a7)
	moveq #77,%d0
	move.l %d0, -(%a7)
	moveq #47,%d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	jsr JT.SetRect(%a5)
	lea.l 0x14(%a7), %a7
	pea.l -0x8(%a6)
	move.l 0x14(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L1684c
	jmp L16942(%pc)
L1684c:
	moveq #0,%d0
	move.l %d0, %d5
L16850:
	movea.l %a3, %a2
	move.b 0x34(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x476(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	move.b 0x2(%a0), %d0
	ext.w %d0
	ext.l %d0
	cmp.l %d5, %d0
	ble.w L16942
	move.l %d5, %d3
	asl.l #0x3, %d3
	movea.l %a3, %a2
	move.b 0x34(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x476(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	addq.w #0x6, %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	move.w 0x6(%a0), %d0
	ext.l %d0
	moveq #77,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %d5, %d0
	asl.l #0x3, %d0
	movea.l %a3, %a0
	move.b 0x34(%a0), %d1
	ext.w %d1
	ext.l %d1
	asl.l #0x2, %d1
	add.l %a2, %d1
	movea.l %d1, %a1
	movea.l (%a1), %a1
	addq.w #0x6, %a1
	add.l %a1, %d0
	movea.l %d0, %a1
	move.w 0x4(%a1), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %d5, %d0
	asl.l #0x3, %d0
	move.b 0x34(%a0), %d1
	ext.w %d1
	ext.l %d1
	asl.l #0x2, %d1
	add.l %a2, %d1
	movea.l %d1, %a1
	movea.l (%a1), %a1
	addq.w #0x6, %a1
	add.l %a1, %d0
	movea.l %d0, %a1
	move.w 0x2(%a1), %d0
	ext.l %d0
	moveq #77,%d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l %d5, %d0
	asl.l #0x3, %d0
	move.b 0x34(%a0), %d1
	ext.w %d1
	ext.l %d1
	asl.l #0x2, %d1
	add.l %a2, %d1
	movea.l %d1, %a0
	movea.l (%a0), %a0
	addq.w #0x6, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	jsr JT.SetRect(%a5)
	lea.l 0x14(%a7), %a7
	pea.l -0x8(%a6)
	move.l 0x14(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.s L1693c
	move.l #0x10b, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	bra.s L16942
L1693c:
	addq.l #0x1, %d5
	bra.w L16850
L16942:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CTimeMachTravel..DisplayTimePeriod:			| 0x16950
	link.w %a6, #0xfff8
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	lea.l G.3776(%a5), %a0
	lea.l -0x8(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.l #0x54455854, -(%a7)	| 'TEXT'
	movea.l %a3, %a0
	move.w 0x468(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	movea.l %d0, %a4
	tst.l %d0
	bne.s L1698a
	jmp L16a14(%pc)
L1698a:
	moveq #101,%d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.w -0x4(%a6), %d0
	ext.l %d0
	move.w -0x8(%a6), %d1
	ext.l %d1
	sub.l %d1, %d0
	movea.l %d0, %a2
	move.l G.3afc(%a5), -(%a7)
	move.l %a4, -(%a7)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	move.l %d0, %d1
	move.l %a2, %d0
	sub.l %d1, %d0
	asr.l #0x1, %d0
	move.w -0x8(%a6), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, %d3
	moveq #1,%d1
	move.l %d1, -(%a7)
	move.w -0x6(%a6), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	move.l G.3afc(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	move.l #0xa00, -(%a7)
	movea.l %a3, %a0
	move.w 0x468(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
L16a14:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CTimeMachTravel..GetFrameID:			| 0x16a20
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	bne.s L16a3a
	move.w #0x4d1, %d0
	bra.s L16a5c
L16a3a:
	moveq #29,%d0
	sub.l %d3, %d0
	move.l %d0, %d1
	mulu.w #0x16, %d0
	swap %d1
	mulu.w #0x16, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a2, %a0
	add.l 0x492(%a0), %d0
	movea.l %d0, %a0
	move.w 0x14(%a0), %d0
L16a5c:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CTimeMachTravel..GetTimePeriod:			| 0x16a68
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.w 0xc(%a6), %d4
	movea.l %a3, %a2
	tst.w 0x45e(%a2)
	bne.s L16a88
	move.l 0x492(%a2), %d0
	movea.l %d0, %a4
	bra.s L16a90
L16a88:
	movea.l %a3, %a0
	move.l 0x48e(%a0), %d0
	movea.l %d0, %a4
L16a90:
	moveq #0,%d0
	move.l %d0, %d5
L16a94:
	cmpi.l #0x1c, %d5
	bge.s L16aea
	move.l %d5, %d3
	move.l %d3, %d0
	mulu.w #0x16, %d3
	swap %d0
	mulu.w #0x16, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	add.l %a4, %d3
	movea.l %d3, %a0
	move.w 0x14(%a0), %d0
	move.w %d4, %d3
	cmp.w %d3, %d0
	bgt.s L16ae6
	move.l %d5, %d0
	addq.l #0x1, %d0
	move.l %d0, %d1
	mulu.w #0x16, %d0
	swap %d1
	mulu.w #0x16, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l %a4, %d0
	movea.l %d0, %a0
	move.w 0x14(%a0), %d0
	cmp.w %d3, %d0
	ble.s L16ae6
	moveq #28,%d0
	sub.w %d5, %d0
	bra.s L16afa
L16ae6:
	addq.l #0x1, %d5
	bra.s L16a94
L16aea:
	movea.l %a4, %a0
	move.w 0x14(%a0), %d0
	cmp.w %d4, %d0
	blt.s L16af8
	moveq #28,%d0
	bra.s L16afa
L16af8:
	clr.w %d0
L16afa:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x6, %a7
	jmp (%a0)

CTimeMachTravel..GetFrameInfo:			| 0x16b06
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.w 0x10(%a6), %d5
	movea.l 0xc(%a6), %a0
	move.w %d5, (%a0)
	movea.l %a4, %a0
	move.w 0x460(%a0), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L16b56
	move.w %d5, %d3
	move.w %d3, %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x5, %d0
	swap %d1
	mulu.w #0x5, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0xc(%a6), %a2
	move.l %d0, 0x4(%a2)
	ext.l %d3
	divs.w #0x3, %d3
	swap %d3
	move.w %d3, 0x2(%a2)
	bra.s L16ba4
L16b56:
	move.l #0x508, %d3
	movea.l %a4, %a2
	lea.l 0x45e(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	asr.l %d0, %d3
	move.w %d5, %d4
	ext.l %d4
	sub.l %d4, %d3
	subq.l #0x1, %d3
	move.l %d3, %d0
	mulu.w #0x5, %d3
	swap %d0
	mulu.w #0x5, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l 0xc(%a6), %a3
	move.l %d3, 0x4(%a3)
	move.l #0x508, %d0
	move.w (%a2), %d1
	ext.l %d1
	asr.l %d1, %d0
	sub.l %d4, %d0
	subq.l #0x1, %d0
	moveq #3,%d1
	jsr JT.LMODT(%a5)
	move.w %d0, 0x2(%a3)
L16ba4:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xa(%a7), %a7
	jmp (%a0)

CTimeMachTravel..SetAnimStart:			| 0x16bb2
	link.w %a6, #0xfff4
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.w 0xc(%a6), %d4
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..StopAnim(%pc)
	move.w %d4, -(%a7)
	pea.l -0xc(%a6)
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..GetFrameInfo(%pc)
	movea.l %a3, %a0
	move.w 0x460(%a0), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L16bfe
	movea.l %a3, %a2
	tst.w 0x45e(%a2)
	bne.s L16bf2
	move.l 0x49a(%a2), %d0
	move.l %d0, 0xc(%a2)
	bra.s L16c1a
L16bf2:
	movea.l %a3, %a2
	move.l 0x496(%a2), %d0
	move.l %d0, 0xc(%a2)
	bra.s L16c1a
L16bfe:
	movea.l %a3, %a2
	tst.w 0x45e(%a2)
	bne.s L16c10
	move.l 0x4a2(%a2), %d0
	move.l %d0, 0xc(%a2)
	bra.s L16c1a
L16c10:
	movea.l %a3, %a2
	move.l 0x49e(%a2), %d0
	move.l %d0, 0xc(%a2)
L16c1a:
	movea.l %a3, %a2
	move.l 0xc(%a2), -(%a7)
	move.l -0x8(%a6), -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CDiscAnimation..ResetAnimationPcb(%a5)
	move.w -0xa(%a6), %d0
	ext.l %d0
	subq.l #0x1, %d0
	move.l %d0, -0x4(%a6)
	tst.l %d0
	bpl.s L16c4e
	moveq #2,%d0
	move.l %d0, -0x4(%a6)
L16c4e:
	movea.l %a3, %a0
	move.b 0x34(%a0), %d0
	ext.w %d0
	ext.l %d0
	cmp.l -0x4(%a6), %d0
	beq.s L16cda
	movea.l %a3, %a2
	move.w 0x466(%a2), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	beq.s L16c9c
	move.l #0x2d64, -(%a7)
	move.l -0x4(%a6), %d0
	asl.l #0x2, %d0
	lea.l 0x46a(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	movea.l %a3, %a0
	move.b 0x34(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L16cc8
L16c9c:
	moveq #0,%d0
	move.l %d0, %d5
	move.l -0x4(%a6), %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	lea.l 0x46a(%a0), %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), %d0
	movea.l %d0, %a4
L16cb4:
	cmpi.l #0x2d64, %d5
	bge.s L16cc8
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b #0x7f, (%a0)
	addq.l #0x1, %d5
	bra.s L16cb4
L16cc8:
	move.l -0x4(%a6), -(%a7)
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..LinkFrame(%pc)
	movea.l %a3, %a0
	move.b -0x1(%a6), 0x34(%a0)
L16cda:
	moveq #0,%d0
	move.l %d0, -0x4(%a6)
L16ce0:
	move.l -0x4(%a6), %d3
	moveq #3,%d0
	cmp.l %d0, %d3
	bge.s L16d0c
	move.l %d3, -(%a7)
	asl.l #0x2, %d3
	movea.l %a3, %a2
	lea.l 0x46a(%a2), %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l (%a0), -(%a7)
	move.l #0x2d64, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CDiscAnimation..SetAnimationPcl(%a5)
	addq.l #0x1, -0x4(%a6)
	bra.s L16ce0
L16d0c:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x36(%a2)
	moveq #0,%d0
	move.l %d0, 0x14(%a2)
	clr.b 0x42(%a2)
	clr.b 0x43(%a2)
	move.w %d4, 0x466(%a2)
	move.w -0xa(%a6), 0x464(%a2)
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x6, %a7
	jmp (%a0)

CTimeMachTravel..LoadOneFrame:			| 0x16d38
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.w 0x50(%a2), %d0
	ext.l %d0
	move.l %d0, %d3
	clr.w %d1
	move.w %d1, 0x50(%a2)
	not.l %d0
	and.l %d0, 0x4c(%a2)
	moveq #1,%d0
	move.l %d0, 0x36(%a2)
	moveq #1,%d0
	move.l %d0, 0x14(%a2)
	move.l 0xc(%a2), -(%a7)
	moveq #68,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SS_Play(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L16d88
	pea.l G.376e(%a5)	| "error in ss_play\015"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L16d88:
	move.l %a3, -(%a7)
	jsr JT.CDiscAnimation..TriggerReceived(%a5)
	tst.l %d0
	bne.s L16d94
	bra.s L16d88
L16d94:
	move.l %a3, -(%a7)
	jsr CTimeMachTravel..StopAnim(%pc)
	movea.l %a3, %a0
	clr.b 0x42(%a0)
	clr.b 0x43(%a0)
	addq.b #0x1, 0x34(%a0)
	move.b 0x34(%a0), %d0
	moveq #2,%d1
	cmp.b %d1, %d0
	ble.s L16db6
	clr.b 0x34(%a0)
L16db6:
	movea.l %a3, %a2
	move.b 0x34(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..LinkFrame(%pc)
	move.b 0x34(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.b 0x34(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	lea.l 0x46a(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	move.l #0x2d64, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CDiscAnimation..SetAnimationPcl(%a5)
	movea.l %a3, %a2
	lea.l 0x464(%a2), %a2
	addq.w #0x1, (%a2)
	move.w (%a2), %d0
	moveq #2,%d1
	cmp.w %d1, %d0
	ble.s L16e06
	clr.w %d0
	move.w %d0, (%a2)
L16e06:
	movea.l %a3, %a2
	move.w 0x460(%a2), %d0
	add.w %d0, 0x466(%a2)
	clr.w %d0
	move.w %d0, 0x44(%a2)
	moveq #1,%d0
	move.l %d0, 0x48(%a2)
	move.w %d3, 0x50(%a2)
	move.l %d3, %d0
	or.l %d0, 0x4c(%a2)
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CTimeMachTravel..PlayAnim:			| 0x16e32
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.w 0xc(%a6), %d3
	move.w %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr CTimeMachTravel..SetAnimStart(%pc)
	moveq #1,%d0
	movea.l %a2, %a0
	move.l %d0, 0x36(%a0)
	moveq #1,%d0
	move.l %d0, 0x14(%a0)
	move.l 0xc(%a0), -(%a7)
	moveq #68,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SS_Play(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L16e7a
	pea.l G.376e(%a5)	| "error in ss_play\015"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L16e7a:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x6, %a7
	jmp (%a0)

CTimeMachTravel..ReverseAnim:			| 0x16e86
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	lea.l 0x460(%a2), %a2
	move.w (%a2), %d0
	neg.w %d0
	move.w %d0, (%a2)
	movea.l %a3, %a0
	move.w 0x466(%a0), -(%a7)
	move.l %a0, -(%a7)
	jsr CTimeMachTravel..PlayAnim(%pc)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CTimeMachTravel..StopAnim:			| 0x16eb6
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l %a3, -(%a7)
	jsr JT.CDiscAnimation..IsAnimationFinished(%a5)
	tst.l %d0
	bne.s L16f00
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x48(%a0)
L16ed4:
	movea.l %a3, %a0
	move.w 0x44(%a0), %d0
	ext.l %d0
	andi.l #0x100, %d0
	bne.s L16ee6
	bra.s L16ed4
L16ee6:
	movea.l %a3, %a0
	move.w 0x44(%a0), %d0
	ext.l %d0
	andi.l #0x8000, %d0
	beq.s L16f00
	pea.l G.376e(%a5)	| "error in ss_play\015"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L16f00:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x36(%a2)
	moveq #0,%d0
	move.l %d0, 0x14(%a2)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CTimeMachTravel..LinkFrame:			| 0x16f1a
	link.w %a6, #0xfffc
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a2
	lea.l 0x46a(%a2), %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	movea.l (%a0), %a0
	moveq #30,%d0
	adda.l %d0, %a0
	movea.l %a0, %a4
	move.l %a4, %d0
	andi.l #0xffffff, %d0
	addi.l #0x40000000, %d0
	move.l %d0, -0x4(%a6)
	moveq #77,%d0
	move.l %d0, -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l -0x4(%a6)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.l 0x10(%a0), %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
