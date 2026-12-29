CPicture..IPicture:			| 0x0dfc6
	link.w %a6, #0xffec
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a2
	move.l 0x14(%a6), 0x4(%a2)
	pea.l G.3abe(%a5)	| "PICTURES"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	move.l %d0, 0xc(%a2)
	moveq #0,%d0
	move.l %d0, 0x10(%a2)
	move.l 0x10(%a6), 0xaa(%a2)
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x14(%a6)
	tst.l %d0
	beq.s L0e01c
	move.l %d0, -0xc(%a6)
	move.l %d0, -0x8(%a6)
	lea.l G.338e(%a5), %a3
	movea.l %d0, %a0
	move.l %a3, (%a0)
	movea.l -0xc(%a6), %a0
	move.l %a3, (%a0)
L0e01c:
	move.l -0x14(%a6), %d0
	move.l %d0, 0x20(%a2)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l 0x20(%a2), -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	move.l 0xc(%a6), 0x24(%a2)
	moveq #0,%d0
	move.l %d0, 0x18(%a2)
	moveq #0,%d0
	move.l %d0, 0xba(%a2)
	moveq #30,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x10(%a6)
	tst.l %d0
	beq.s L0e05e
	move.l %d0, -0x4(%a6)
	lea.l G.2f3c(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
L0e05e:
	move.l -0x10(%a6), %d0
	move.l %d0, 0x148(%a2)
	moveq #0,%d0
	move.l %d0, 0x14c(%a2)
	moveq #1,%d0
	move.w %d0, 0xe6(%a2)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CPicture..Start:			| 0x0e080
	link.w %a6, #0xffc8
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	lea.l G.3ab4(%a5), %a0
	lea.l -0x30(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	movea.l G.022a(%a5), %a2
	move.w 0x5a(%a2), %d0
	move.w %d0, -0x2c(%a6)
	move.w 0x5c(%a2), %d0
	move.w %d0, -0x2a(%a6)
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
	moveq #17,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	movea.l %a3, %a0
	tst.w 0xe6(%a0)
	bne.s L0e10a
	moveq #15,%d0
	movea.l %a3, %a2
	move.w %d0, 0x156(%a2)
	moveq #18,%d0
	move.w %d0, 0x154(%a2)
	moveq #18,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	moveq #4,%d0
	move.w %d0, G.3ac0(%a5)
	bra.s L0e128
L0e10a:
	moveq #40,%d0
	movea.l %a3, %a2
	move.w %d0, 0x156(%a2)
	moveq #73,%d0
	move.w %d0, 0x154(%a2)
	moveq #15,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
	moveq #2,%d0
	move.w %d0, G.3ac0(%a5)
L0e128:
	move.l #0x17d48, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a3, %a0
	move.l %d0, 0xf0(%a0)
	tst.l %d0
	beq.s L0e164
	movea.l G.022a(%a5), %a2
	move.w 0x5a(%a2), %d0
	muls.w 0x5c(%a2), %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x28(%a6)
	tst.l %d0
	bne.s L0e16e
L0e164:
	pea.l G.3aac(%a5)	| "CPicture: no mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0e16e:
	movea.l G.022a(%a5), %a2
	move.w 0x5a(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	move.l -0x28(%a6), -(%a7)
	movea.l %a3, %a2
	lea.l 0x148(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CGrafport..Create(%a5)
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
	pea.l -0x30(%a6)
	move.l (%a2), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x34(%a6)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr CME..DoTransition(%pc)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	move.l #0x100, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x34(%a6)
	movea.l %a3, %a2
	lea.l 0xaa(%a2), %a2
	movea.l (%a2), %a0
	move.b 0x1b(%a0), %d1
	ext.w %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	clr.l -(%a7)
	movea.l (%a2), %a2
	moveq #18,%d0
	move.l %a2, -0x4(%a6)
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	movea.l -0x4(%a6), %a0
	move.l %a0, -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	moveq #1,%d0
	move.l %d0, %d5
L0e272:
	move.l %d5, %d3
	moveq #15,%d0
	cmp.l %d0, %d3
	bge.s L0e28a
	moveq #0,%d0
	asl.l #0x2, %d3
	lea.l G.3afc(%a5), %a0
	move.l %d0, (%a0, %d3.w)
	addq.l #0x1, %d5
	bra.s L0e272
L0e28a:
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, G.3ae8(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d1, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, G.3ae4(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d3, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, G.3af0(%a5)
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d6, -(%a7)
	pea.l -0x1c(%a6)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResInfo(%a5)
	move.l -0x10(%a6), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x28(%a6)
	tst.l %d0
	bne.s L0e30c
	pea.l G.3a9a(%a5)	| "No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0e30c:
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l #0x7d6, -(%a7)
	move.l -0x28(%a6), -(%a7)
	clr.l -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..LoadResource(%a5)
	move.l %d0, G.3ae0(%a5)
	moveq #-1,%d0
	movea.l %a3, %a2
	move.w %d0, 0xe4(%a2)
	move.w #0xbe, 0xd4(%a2)
	move.l 0xc(%a2), %d0
	movea.l 0x20(%a2), %a0
	move.l %d0, 0x4(%a0)
	clr.l -(%a7)
	move.l 0x20(%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	move.l 0xc(%a2), -(%a7)
	clr.l -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x38(%a6)
	movea.l %d0, %a0
	move.l 0x3e(%a0), %d0
	move.l %d0, 0x14(%a2)
	move.l #0x2ee0, %d0
	move.l %d0, %d4
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, 0xe8(%a2)
	tst.l %d0
	beq.s L0e39a
	move.l %d4, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, 0xec(%a2)
	tst.l %d0
	bne.s L0e3a4
L0e39a:
	pea.l G.3a92(%a5)	| "CPicture: Cannot allocate memory for the scrollTable. Exit.\015"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0e3a4:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0xae(%a2)
	clr.l -(%a7)
	pea.l -0x28(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l -0x28(%a6), %a0
	move.w (%a0), %d0
	move.w %d0, 0x150(%a2)
	movea.l -0x28(%a6), %a0
	move.w 0x2(%a0), %d0
	move.w %d0, 0x152(%a2)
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
	moveq #1,%d0
	move.l %d0, -(%a7)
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
	move.l #0x131, -(%a7)
	move.l #0x144, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	tst.w 0xe6(%a2)
	bne.s L0e59a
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
L0e59a:
	move.l #0x80, -(%a7)
	clr.l -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransCol(%a5)
	movea.l %a3, %a0
	move.w 0xe6(%a0), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L0e602
	movea.l %a3, %a0
	move.w 0x152(%a0), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x52, %d0
	swap %d1
	mulu.w #0x52, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l -0x28(%a6), %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	move.l %d0, -0x24(%a6)
	moveq #0,%d0
	move.l %d0, -0x20(%a6)
	bra.s L0e618
L0e602:
	movea.l -0x28(%a6), %a2
	moveq #52,%d0
	adda.l %d0, %a2
	move.l %a2, -0x24(%a6)
	movea.l -0x28(%a6), %a0
	addq.w #0x4, %a0
	move.l %a0, -0x20(%a6)
L0e618:
	moveq #8,%d0
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l %d0, 0x4c(%a0)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	move.l -0x24(%a6), -(%a7)
	move.l -0x20(%a6), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr CPicture..GotoPicture(%pc)
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CPicture..GotoPicture:			| 0x0e64c
	link.w %a6, #0xffe4
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l G.0226(%a5), -(%a7)
	clr.l -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	movea.l G.0226(%a5), %a0
	move.l 0x24(%a0), -(%a7)
	move.l 0x20(%a0), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
	moveq #82,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a2
	moveq #40,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.l 0x18(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l 0x14(%a6), %d0
	beq.s L0e6bc
	moveq #48,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	moveq #122,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0x14(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
L0e6bc:
	movea.l 0x18(%a6), %a0
	tst.b 0x4b(%a0)
	bne.s L0e6d6
	movea.l %a4, %a2
	move.l 0xc(%a2), %d0
	move.l %d0, %d5
	move.l 0x14(%a2), %d0
	move.l %d0, %d6
	bra.s L0e6e4
L0e6d6:
	movea.l %a4, %a2
	move.l 0x10(%a2), %d0
	move.l %d0, %d5
	move.l 0x18(%a2), %d0
	move.l %d0, %d6
L0e6e4:
	move.l %d5, -(%a7)
	move.l %d6, -(%a7)
	movea.l %a4, %a2
	move.l 0x3e(%a2), -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l 0x42(%a2), %d0
	move.l %d0, %d1
	mulu.w #0x914, %d0
	swap %d1
	mulu.w #0x914, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	cmpi.l #0x17d48, %d0
	ble.w L0e7e0
	moveq #42,%d0
	movea.l %a4, %a2
	move.l %d0, 0x42(%a2)
	move.l #0x17d48, %d0
	move.w 0x5c(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d0, 0x62(%a2)
	move.l %d5, -(%a7)
	move.l 0xf0(%a2), -(%a7)
	move.l 0x42(%a2), -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	move.b 0x6e(%a2), %d0
	moveq #8,%d1
	cmp.b %d1, %d0
	bne.s L0e7ae
	movea.l %a4, %a2
	movea.l 0xf0(%a2), %a3
	move.l %a3, -0x4(%a6)
	adda.l #0x17d48, %a3
	move.l %a3, -0x10(%a6)
	movea.l -0x4(%a6), %a0
	move.w 0x5c(%a2), %d0
	ext.l %d0
	adda.l %d0, %a0
	move.l %a0, -0x14(%a6)
	moveq #0,%d0
	move.l %d0, %d7
L0e77c:
	move.l -0x14(%a6), %d0
	cmp.l -0x10(%a6), %d0
	bge.s L0e7a6
	movea.l -0x14(%a6), %a0
	addq.l #0x1, -0x14(%a6)
	move.b (%a0), %d0
	cmpi.b #0x80, %d0
	bcs.s L0e77c
	movea.l -0x14(%a6), %a0
	addq.l #0x1, -0x14(%a6)
	tst.b (%a0)
	bne.s L0e77c
	addq.l #0x1, %d7
	bra.s L0e77c
L0e7a6:
	movea.l %a4, %a0
	move.w %d7, 0x52(%a0)
	bra.s L0e7fc
L0e7ae:
	movea.l %a4, %a2
	move.w 0x52(%a2), %d0
	ext.l %d0
	move.l #0x17d48, %d1
	jsr JT.ULMULT(%a5)
	move.l 0x42(%a2), %d1
	move.l %d1, %d2
	mulu.w #0x914, %d1
	swap %d2
	mulu.w #0x914, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	jsr JT.LDIVT(%a5)
	move.w %d0, 0x52(%a2)
	bra.s L0e7fc
L0e7e0:
	move.l %d5, -(%a7)
	movea.l %a4, %a2
	move.l 0xf0(%a2), -(%a7)
	move.l 0x42(%a2), -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
L0e7fc:
	movea.l G.022a(%a5), %a0
	move.w 0x5a(%a0), %d0
	ext.l %d0
	movea.l %a4, %a2
	move.w 0x50(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	asr.l #0x1, %d0
	lea.l 0xc2(%a2), %a2
	move.w %d0, (%a2)
	tst.w %d0
	bpl.s L0e820
	clr.w %d0
	move.w %d0, (%a2)
L0e820:
	movea.l %a4, %a2
	move.w 0xc2(%a2), %d0
	add.w 0x50(%a2), %d0
	move.w %d0, 0xc6(%a2)
	move.w 0xd4(%a2), %d0
	ext.l %d0
	move.w 0x52(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	asr.l #0x1, %d0
	lea.l 0xc4(%a2), %a2
	move.w %d0, (%a2)
	moveq #0,%d0
	movea.l %a4, %a0
	move.l %d0, 0xba(%a0)
	move.w (%a2), %d0
	moveq #25,%d1
	cmp.w %d1, %d0
	bge.s L0e858
	move.w %d1, %d0
	move.w %d0, (%a2)
L0e858:
	movea.l %a4, %a2
	move.w 0xc4(%a2), %d0
	add.w 0x52(%a2), %d0
	move.w %d0, 0xc8(%a2)
	move.w 0xd4(%a2), %d1
	cmp.w %d1, %d0
	ble.s L0e87e
	movea.l %a4, %a2
	move.w 0xd4(%a2), %d0
	move.w %d0, 0xc8(%a2)
	moveq #1,%d0
	move.l %d0, 0xba(%a2)
L0e87e:
	movea.l %a4, %a2
	move.b 0x6e(%a2), %d0
	ext.w %d0
	move.w %d0, 0xd2(%a2)
	move.w %d4, 0xda(%a2)
	move.w %d3, 0xdc(%a2)
	moveq #0,%d0
	move.l %d0, 0xbe(%a2)
	move.l %a2, -(%a7)
	jsr CPicture..RefreshPicture(%pc)
	movea.l 0x24(%a2), %a0
	move.l %a2, 0xc(%a0)
	tst.l 0xae(%a2)
	bne.s L0e8e0
	movea.l G.34c4(%a5), %a3
	movea.l 0x3b2(%a3), %a0
	move.l 0xc(%a0), -(%a7)
	lea.l 0xc2(%a2), %a2
	move.l %a2, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	movea.l %a4, %a0
	move.w 0x156(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x154(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CME..OpenFrame(%pc)
L0e8e0:
	clr.l -(%a7)
	pea.l -0x14(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l %a4, %a2
	move.w 0x152(%a2), %d0
	movea.l -0x14(%a6), %a0
	move.w %d0, 0x2(%a0)
	move.w 0xe6(%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L0e936
	movea.l %a4, %a0
	move.w 0x152(%a0), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x52, %d0
	swap %d1
	mulu.w #0x52, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l -0x14(%a6), %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	move.l %d0, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
	bra.s L0e94c
L0e936:
	movea.l -0x14(%a6), %a2
	moveq #52,%d0
	adda.l %d0, %a2
	move.l %a2, -0xc(%a6)
	movea.l -0x14(%a6), %a0
	addq.w #0x4, %a0
	move.l %a0, -0x8(%a6)
L0e94c:
	moveq #82,%d0
	move.l %d0, -(%a7)
	move.l -0xc(%a6), -(%a7)
	movea.l %a4, %a2
	moveq #40,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l -0x8(%a6), %d0
	beq.s L0e982
	moveq #48,%d0
	move.l %d0, -(%a7)
	move.l -0x8(%a6), -(%a7)
	movea.l %a4, %a0
	moveq #122,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
L0e982:
	move.l %a4, -(%a7)
	jsr CPicture..RefreshButtons(%pc)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CPicture..RefreshPicture:			| 0x0e996
	link.w %a6, #0xfff0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a2
	move.w 0x50(%a2), %d0
	ext.l %d0
	move.l %d0, %d4
	move.w 0x52(%a2), %d1
	ext.l %d1
	move.l %d1, %d5
	clr.w %d2
	move.w %d2, -0x10(%a6)
	movea.l G.022a(%a5), %a3
	move.w 0x5a(%a3), %d2
	move.w %d2, -0xc(%a6)
	clr.w %d2
	move.w %d2, -0xe(%a6)
	move.w 0x5c(%a3), %d2
	move.w %d2, -0xa(%a6)
	moveq #0,%d2
	move.l %d2, 0xae(%a2)
	movea.l G.022a(%a5), %a2
	move.w 0x5a(%a2), %d2
	ext.l %d2
	cmp.l %d0, %d2
	blt.s L0e9f2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	cmp.l %d1, %d0
	bgt.s L0ea0c
L0e9f2:
	moveq #1,%d0
	movea.l %a4, %a2
	move.l %d0, 0xae(%a2)
	movea.l G.022a(%a5), %a0
	move.w 0x5c(%a0), %d0
	ext.l %d0
	move.l %d0, %d5
	moveq #0,%d0
	move.l %d0, 0xba(%a2)
L0ea0c:
	movea.l %a4, %a0
	move.b 0x6e(%a0), %d0
	ext.w %d0
	ext.l %d0
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.s L0ea36
	moveq #8,%d1
	cmp.l %d1, %d0
	beq.s L0ea3a
	moveq #100,%d1
	cmp.l %d1, %d0
	beq.w L0ed38
	moveq #101,%d1
	cmp.l %d1, %d0
	beq.w L0edf6
	bra.w L0eeb0
L0ea36:
	moveq #0,%d0
	move.l %d0, %d7
L0ea3a:
	movea.l %a4, %a2
	lea.l 0xaa(%a2), %a2
	movea.l (%a2), %a0
	move.b #0x4, 0x1c(%a0)
	movea.l (%a2), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	movea.l 0xf0(%a0), %a1
	move.w 0x5a(%a0), %d0
	ext.l %d0
	adda.l %d0, %a1
	move.l %a1, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	movea.l %a4, %a0
	tst.l 0xae(%a0)
	bne.s L0eab0
	movea.l %a4, %a2
	move.w 0xc4(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0xc2(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %d5, -(%a7)
	move.l %d4, -(%a7)
	movea.l 0xf0(%a2), %a0
	move.w 0x5c(%a2), %d0
	ext.l %d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xaa(%a2), -(%a7)
	jsr JT.RL7_Blit(%a5)
	lea.l 0x18(%a7), %a7
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	bra.w L0eeb0
L0eab0:
	movea.l %a4, %a2
	movea.l 0xf0(%a2), %a0
	move.w 0x5c(%a2), %d0
	ext.l %d0
	adda.l %d0, %a0
	move.l %a0, -0x4(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.l 0x4(%a0), %d0
	move.l %d0, -0x8(%a6)
	move.l 0x62(%a2), -(%a7)
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l 0xe8(%a2), -(%a7)
	move.l -0x8(%a6), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l 0x62(%a2), -(%a7)
	move.w 0x52(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x50(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	lea.l 0xf4(%a2), %a2
	move.l %a2, -(%a7)
	jsr JT.CreateRL7View(%a5)
	lea.l 0x1c(%a7), %a7
	movea.l %a4, %a0
	move.l 0xec(%a0), -(%a7)
	move.l -0x4(%a6), -(%a7)
	lea.l 0x11e(%a0), %a0
	move.l %a0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.DuplicateRL7View(%a5)
	lea.l 0x10(%a7), %a7
	movea.l %a4, %a0
	move.w 0x50(%a0), %d0
	ext.l %d0
	movea.l G.34c4(%a5), %a1
	movea.l 0x352(%a1), %a2
	move.w 0x5a(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	ble.s L0eb6c
	move.w 0x50(%a0), %d0
	ext.l %d0
	move.w 0x5a(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	bra.s L0eb6e
L0eb6c:
	moveq #0,%d0
L0eb6e:
	move.w %d0, 0xd6(%a0)
	move.w 0x52(%a0), %d0
	ext.l %d0
	movea.l G.34c4(%a5), %a1
	movea.l 0x352(%a1), %a2
	move.w 0x5c(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	ble.s L0eb9a
	move.w 0x52(%a0), %d0
	ext.l %d0
	move.w 0x5c(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	bra.s L0eb9c
L0eb9a:
	moveq #0,%d0
L0eb9c:
	move.w %d0, 0xd8(%a0)
	moveq #0,%d0
	move.l %d0, %d6
L0eba4:
	movea.l G.34c4(%a5), %a0
	movea.l 0x352(%a0), %a0
	move.w 0x5c(%a0), %d0
	ext.l %d0
	cmp.l %d6, %d0
	ble.s L0ebda
	move.l %d6, %d3
	asl.l #0x2, %d3
	lea.l G.1c82(%a5), %a0
	move.l #0xc0001313, (%a0, %d3.w)
	move.l %d6, %d0
	asl.l #0x2, %d0
	lea.l G.29a2(%a5), %a0
	move.l #0x78000402, (%a0, %d0.w)
	addq.l #0x1, %d6
	bra.s L0eba4
L0ebda:
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	clr.l -(%a7)
	move.l 0x6a(%a2), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l 0x6a(%a2), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	clr.l -(%a7)
	moveq #6,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.29a2(%a5)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #106,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	clr.l -(%a7)
	moveq #6,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.29a2(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #106,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	clr.w %d0
	movea.l %a4, %a2
	move.w %d0, 0xde(%a2)
	moveq #1,%d1
	move.l %d1, -(%a7)
	movea.l G.022a(%a5), %a0
	move.w 0x5c(%a0), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.w 0xdc(%a2), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.w 0xda(%a2), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, %d0
	mulu.w #0x2a, %d1
	swap %d0
	mulu.w #0x2a, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d1
	lea.l 0xf4(%a2), %a2
	add.l %a2, %d1
	move.l %d1, -(%a7)
	jsr JT.DisplayRL7View(%a5)
	lea.l 0x14(%a7), %a7
	movea.l G.022a(%a5), %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x5a(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l %a4, %a2
	lea.l 0xc2(%a2), %a2
	move.l %a2, -(%a7)
	jsr JT.SetRect(%a5)
	lea.l 0x14(%a7), %a7
	clr.l -(%a7)
	move.l %a2, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	bra.w L0eeb0
L0ed38:
	movea.l %a4, %a2
	lea.l 0xaa(%a2), %a2
	movea.l (%a2), %a0
	move.b #0x8, 0x1c(%a0)
	movea.l G.022a(%a5), %a3
	move.w 0x5a(%a3), %d0
	ext.l %d0
	cmp.l %d4, %d0
	bgt.s L0ed5e
	move.w 0x5c(%a3), %d0
	ext.l %d0
	cmp.l %d5, %d0
	ble.s L0ed6e
L0ed5e:
	clr.l -(%a7)
	pea.l -0x10(%a6)
	move.l (%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
L0ed6e:
	move.l #0x180, -(%a7)
	movea.l %a4, %a2
	move.w 0xc2(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0xc4(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x180, %d0
	swap %d1
	mulu.w #0x180, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0xaa(%a2), %a0
	add.l 0x4(%a0), %d0
	move.l %d0, -(%a7)
	move.l %d5, -(%a7)
	move.l %d4, -(%a7)
	movea.l 0xf0(%a2), %a0
	move.w 0x5c(%a2), %d0
	ext.l %d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	jsr JT.DeCompressDyuv(%a5)
	lea.l 0x18(%a7), %a7
	move.b 0x6f(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.b 0x70(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.b 0x71(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	move.l 0x3ae(%a0), -(%a7)
	jsr JT.CViewport..SetDyuv(%a5)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	moveq #0,%d0
	move.l %d0, 0xae(%a2)
	bra.w L0eeb0
L0edf6:
	movea.l %a4, %a2
	lea.l 0xaa(%a2), %a2
	movea.l (%a2), %a0
	move.b #0x8, 0x1c(%a0)
	movea.l G.022a(%a5), %a3
	move.w 0x5a(%a3), %d0
	ext.l %d0
	cmp.l %d4, %d0
	bgt.s L0ee1c
	move.w 0x5c(%a3), %d0
	ext.l %d0
	cmp.l %d5, %d0
	ble.s L0ee2c
L0ee1c:
	clr.l -(%a7)
	pea.l -0x10(%a6)
	move.l (%a2), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
L0ee2c:
	move.l #0x180, -(%a7)
	movea.l %a4, %a2
	move.w 0xc2(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0xc4(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x180, %d0
	swap %d1
	mulu.w #0x180, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0xaa(%a2), %a0
	add.l 0x4(%a0), %d0
	move.l %d0, -(%a7)
	move.l %d5, -(%a7)
	move.l %d4, -(%a7)
	movea.l 0xf0(%a2), %a0
	move.w 0x5c(%a2), %d0
	ext.l %d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	jsr JT.DeCompressBWToDyuv(%a5)
	lea.l 0x18(%a7), %a7
	move.b 0x6f(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.b 0x70(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.b 0x71(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	move.l 0x3ae(%a0), -(%a7)
	jsr JT.CViewport..SetDyuv(%a5)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	moveq #0,%d0
	move.l %d0, 0xae(%a2)
L0eeb0:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CPicture..RefreshButtons:			| 0x0eebc
	link.w %a6, #0xfef8
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	move.w 0xe6(%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L0eedc
	moveq #40,%d0
	adda.l %d0, %a2
	movea.l %a2, %a4
	bra.s L0eee4
L0eedc:
	movea.l %a3, %a0
	moveq #122,%d0
	adda.l %d0, %a0
	movea.l %a0, %a4
L0eee4:
	movea.l %a4, %a2
	lea.l -0x108(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.w (%a2), (%a0)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..RefreshControls(%a5)
	movea.l %a4, %a0
	tst.b 0x1e(%a0)
	beq.w L0efb6
	movea.l %a3, %a0
	move.w 0x150(%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.s L0ef6e
	pea.l -0x108(%a6)
	movea.l %a3, %a0
	move.l 0x20(%a0), -(%a7)
	jsr JT.CMatch..HasNext(%a5)
	tst.l %d0
	beq.s L0ef2e
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L0ef3c
L0ef2e:
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L0ef3c:
	pea.l -0x108(%a6)
	movea.l %a3, %a0
	move.l 0x20(%a0), -(%a7)
	jsr JT.CMatch..HasPrevious(%a5)
	tst.l %d0
	beq.s L0ef5e
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L0efd2
L0ef5e:
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L0efd2
L0ef6e:
	movea.l %a3, %a0
	move.w 0x150(%a0), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	ble.s L0ef98
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L0efd2
L0ef98:
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L0efd2
L0efb6:
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L0efd2:
	movea.l %a3, %a2
	move.w 0xe6(%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L0efe4
	move.w 0x4c(%a2), %d0
	bra.s L0efe8
L0efe4:
	move.w 0x9e(%a2), %d0
L0efe8:
	ext.l %d0
	move.l %d0, %d3
	tst.l %d0
	beq.s L0f000
	move.l #0x105, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L0f00e
L0f000:
	move.l #0x105, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L0f00e:
	movea.l %a4, %a0
	move.b 0x1f(%a0), %d0
	ext.w %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	beq.s L0f02e
	move.l #0x106, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.s L0f03c
L0f02e:
	move.l #0x106, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
L0f03c:
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..RefreshControls(%a5)
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CPicture..DoCommand:			| 0x0f050
	link.w %a6, #0xfe18
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	move.l 0xc(%a6), %d4
	move.l %d4, %d0
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L0f0b6
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L0f0b6
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L0f0d8
	cmpi.l #0x103, %d0
	beq.s L0f0ee
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L0f124
	cmpi.l #0x104, %d0
	beq.w L0f1aa
	cmpi.l #0x144, %d0
	beq.w L0f316
	cmpi.l #0x145, %d0
	beq.w L0f450
	cmpi.l #0x101, %d0
	beq.w L0f588
	cmpi.l #0x102, %d0
	beq.w L0f842
	bra.w L0fd80
L0f0b6:
	movea.l 0x8(%a6), %a2
	tst.l 0x14c(%a2)
	beq.s L0f0d0
	move.l #0x102, -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
L0f0d0:
	move.l 0x8(%a6), -(%a7)
	jsr CPicture..Close(%pc)
L0f0d8:
	move.l %d4, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L0fd80
L0f0ee:
	move.l #0x102, -(%a7)
	move.l 0x8(%a6), -(%a7)
	movea.l 0x8(%a6), %a0
	movea.l (%a0), %a1
	movea.l 0x1c(%a1), %a1
	jsr (%a1)
	move.l 0x8(%a6), -(%a7)
	jsr CPicture..Close(%pc)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L0fd80
L0f124:
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a2), %d0
	move.l %d0, -0x7c(%a6)
	move.w 0xe6(%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L0f148
	moveq #40,%d0
	adda.l %d0, %a2
	lea.l -0x78(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.w (%a2), (%a0)
	bra.s L0f158
L0f148:
	movea.l 0x8(%a6), %a0
	moveq #122,%d0
	adda.l %d0, %a0
	lea.l -0x78(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.w (%a0), (%a1)
L0f158:
	movea.l G.34c4(%a5), %a0
	move.l 0x3c6(%a0), -(%a7)
	pea.l -0x7c(%a6)
	moveq #16,%d0
	move.l %d0, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	movea.l 0x8(%a6), %a2
	tst.l 0x14c(%a2)
	beq.s L0f18a
	move.l #0x102, -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
L0f18a:
	move.l 0x8(%a6), -(%a7)
	jsr CPicture..Close(%pc)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L0fd80
L0f1aa:
	movea.l 0x8(%a6), %a2
	move.w 0xe6(%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L0f1ca
	movea.l 0xf0(%a2), %a0
	move.w 0x4e(%a2), %d0
	ext.l %d0
	adda.l %d0, %a0
	move.l %a0, -0x1d8(%a6)
	bra.s L0f20e
L0f1ca:
	movea.l 0x8(%a6), %a2
	lea.l 0xf0(%a2), %a2
	move.l (%a2), %d0
	move.l %d0, -0x1d8(%a6)
	movea.l 0x8(%a6), %a0
	move.l 0xc(%a0), -(%a7)
	move.l 0x14(%a0), -(%a7)
	move.l 0x90(%a0), -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	movea.l 0x8(%a6), %a0
	move.l 0xc(%a0), -(%a7)
	move.l (%a2), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l #0x900, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
L0f20e:
	movea.l -0x1d8(%a6), %a2
	move.w 0xc(%a2), %d0
	ext.l %d0
	add.l %a2, %d0
	move.l %d0, -0x1dc(%a6)
	moveq #0,%d0
	move.l %d0, %d6
L0f222:
	movea.l -0x1dc(%a6), %a0
	tst.b (%a0)
	bne.s L0f28c
	addq.l #0x1, -0x1dc(%a6)
	movea.l -0x1dc(%a6), %a0
	addq.l #0x1, -0x1dc(%a6)
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, %d7
	moveq #127,%d1
	cmp.l %d1, %d0
	bne.s L0f24c
	bra.s L0f292
L0f24c:
	cmpi.l #0x83, %d7
	bne.s L0f272
	moveq #1,%d0
	move.l %d0, %d6
	moveq #60,%d0
	move.l %d0, -(%a7)
	pea.l -0xb8(%a6)
	movea.l -0x1dc(%a6), %a0
	addq.w #0x2, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L0f292
L0f272:
	cmpi.l #0x7f, %d7
	bge.s L0f27c
	bra.s L0f222
L0f27c:
	move.l -0x1dc(%a6), -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	add.l %d0, -0x1dc(%a6)
	bra.s L0f222
L0f28c:
	addq.l #0x1, -0x1dc(%a6)
	bra.s L0f222
L0f292:
	move.l %d6, %d0
	beq.w L0fd80
	movea.l 0x8(%a6), %a2
	tst.l 0x14c(%a2)
	beq.s L0f2b2
	move.l #0x102, -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
L0f2b2:
	move.l 0x8(%a6), -(%a7)
	jsr CPicture..Close(%pc)
	moveq #60,%d0
	move.l %d0, -(%a7)
	pea.l -0x6c(%a6)
	pea.l -0xb8(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	moveq #-1,%d0
	move.w %d0, -0x30(%a6)
	movea.l G.34c4(%a5), %a2
	lea.l 0x3d2(%a2), %a2
	movea.l (%a2), %a0
	move.l 0x4fa(%a0), %d0
	move.l %d0, -0x2c(%a6)
	moveq #-1,%d0
	move.w %d0, -0x2e(%a6)
	move.l (%a2), -(%a7)
	pea.l -0x6c(%a6)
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
	bra.w L0fd80
L0f316:
	movea.l 0x8(%a6), %a0
	move.w 0x150(%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.w L0f3d6
	movea.l 0x8(%a6), %a2
	move.w 0xe6(%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L0f342
	moveq #40,%d0
	adda.l %d0, %a2
	lea.l -0x1e8(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.w (%a2), (%a0)
	bra.s L0f352
L0f342:
	movea.l 0x8(%a6), %a0
	moveq #122,%d0
	adda.l %d0, %a0
	lea.l -0x1e8(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.w (%a0), (%a1)
L0f352:
	clr.l -(%a7)
	pea.l -0x1e8(%a6)
	movea.l 0x8(%a6), %a0
	move.l 0x20(%a0), -(%a7)
	jsr JT.CMatch..GetNext(%a5)
	tst.l %d0
	beq.s L0f352
	pea.l -0x1c4(%a6)
	pea.l -0x1e8(%a6)
	movea.l 0x8(%a6), %a0
	move.l 0x20(%a0), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	move.l %d0, -0x1e0(%a6)
	tst.l %d0
	bne.s L0f388
	bra.w L0fd80
L0f388:
	move.l 0x8(%a6), -(%a7)
	jsr CPicture..ClosePicture(%pc)
	movea.l 0x8(%a6), %a0
	move.w 0xe6(%a0), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L0f3ae
	moveq #0,%d0
	move.l %d0, -0xc0(%a6)
	lea.l -0x1c4(%a6), %a0
	move.l %a0, -0xc4(%a6)
	bra.s L0f3be
L0f3ae:
	lea.l -0x1c4(%a6), %a0
	move.l %a0, -0xc0(%a6)
	lea.l -0x194(%a6), %a0
	move.l %a0, -0xc4(%a6)
L0f3be:
	move.l -0xc4(%a6), -(%a7)
	move.l -0xc0(%a6), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr CPicture..GotoPicture(%pc)
	bra.w L0fd80
L0f3d6:
	movea.l 0x8(%a6), %a0
	move.w 0x150(%a0), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	ble.w L0fd80
	move.l 0x8(%a6), -(%a7)
	jsr CPicture..ClosePicture(%pc)
	movea.l 0x8(%a6), %a2
	lea.l 0x152(%a2), %a2
	addq.w #0x1, (%a2)
	move.w (%a2), %d0
	movea.l 0x8(%a6), %a0
	move.w 0x150(%a0), %d1
	cmp.w %d1, %d0
	blt.s L0f40a
	clr.w %d0
	move.w %d0, (%a2)
L0f40a:
	clr.l -(%a7)
	pea.l -0x1dc(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l 0x8(%a6), %a2
	move.w 0x152(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x52, %d0
	swap %d1
	mulu.w #0x52, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l -0x1dc(%a6), %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr CPicture..GotoPicture(%pc)
	bra.w L0fd80
L0f450:
	movea.l 0x8(%a6), %a0
	move.w 0x150(%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.w L0f510
	movea.l 0x8(%a6), %a2
	move.w 0xe6(%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L0f47c
	moveq #40,%d0
	adda.l %d0, %a2
	lea.l -0x1e8(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.w (%a2), (%a0)
	bra.s L0f48c
L0f47c:
	movea.l 0x8(%a6), %a0
	moveq #122,%d0
	adda.l %d0, %a0
	lea.l -0x1e8(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.w (%a0), (%a1)
L0f48c:
	clr.l -(%a7)
	pea.l -0x1e8(%a6)
	movea.l 0x8(%a6), %a0
	move.l 0x20(%a0), -(%a7)
	jsr JT.CMatch..GetPrevious(%a5)
	tst.l %d0
	beq.s L0f48c
	pea.l -0x1c4(%a6)
	pea.l -0x1e8(%a6)
	movea.l 0x8(%a6), %a0
	move.l 0x20(%a0), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	move.l %d0, -0x1e0(%a6)
	tst.l %d0
	bne.s L0f4c2
	bra.w L0fd80
L0f4c2:
	move.l 0x8(%a6), -(%a7)
	jsr CPicture..ClosePicture(%pc)
	movea.l 0x8(%a6), %a0
	move.w 0xe6(%a0), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L0f4e8
	moveq #0,%d0
	move.l %d0, -0xc0(%a6)
	lea.l -0x1c4(%a6), %a0
	move.l %a0, -0xc4(%a6)
	bra.s L0f4f8
L0f4e8:
	lea.l -0x1c4(%a6), %a0
	move.l %a0, -0xc0(%a6)
	lea.l -0x194(%a6), %a0
	move.l %a0, -0xc4(%a6)
L0f4f8:
	move.l -0xc4(%a6), -(%a7)
	move.l -0xc0(%a6), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr CPicture..GotoPicture(%pc)
	bra.w L0fd80
L0f510:
	movea.l 0x8(%a6), %a0
	move.w 0x150(%a0), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	ble.w L0fd80
	move.l 0x8(%a6), -(%a7)
	jsr CPicture..ClosePicture(%pc)
	movea.l 0x8(%a6), %a2
	lea.l 0x152(%a2), %a2
	subq.w #0x1, (%a2)
	move.w (%a2), %d0
	bpl.s L0f542
	movea.l 0x8(%a6), %a0
	move.w 0x150(%a0), %d0
	subq.w #0x1, %d0
	move.w %d0, (%a2)
L0f542:
	clr.l -(%a7)
	pea.l -0x1dc(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l 0x8(%a6), %a2
	move.w 0x152(%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x52, %d0
	swap %d1
	mulu.w #0x52, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l -0x1dc(%a6), %a0
	addq.w #0x4, %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr CPicture..GotoPicture(%pc)
	bra.w L0fd80
L0f588:
	moveq #1,%d0
	movea.l 0x8(%a6), %a2
	move.l %d0, 0x14c(%a2)
	move.w 0xe6(%a2), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	bne.s L0f5ae
	movea.l 0xf0(%a2), %a0
	move.w 0x4e(%a2), %d0
	ext.l %d0
	adda.l %d0, %a0
	move.l %a0, -0x1d8(%a6)
	bra.s L0f61e
L0f5ae:
	movea.l G.30b4(%a5), %a0
	move.l 0x110(%a0), %d0
	cmpi.l #0x914, %d0
	bge.s L0f5cc
	moveq #0,%d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x14c(%a0)
	bra.w L0fd80
L0f5cc:
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x1d8(%a6)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a2), -(%a7)
	move.l 0x14(%a2), -(%a7)
	move.l 0x90(%a2), -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l 0xc(%a2), -(%a7)
	move.l -0x1d8(%a6), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
L0f61e:
	pea.l -0x1d4(%a6)
	movea.l 0x8(%a6), %a2
	move.l 0x24(%a2), -(%a7)
	jsr JT.CCaption..GetCaptionRect(%a5)
	lea.l -0x1d4(%a6), %a0
	lea.l -0x1cc(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	subq.w #0x3, -0x1d2(%a6)
	clr.w %d0
	move.w %d0, -0x1d4(%a6)
	movea.l G.022a(%a5), %a3
	move.w 0x5a(%a3), %d0
	move.w %d0, -0x1d0(%a6)
	tst.l 0xae(%a2)
	beq.s L0f660
	move.w 0x5c(%a3), %d0
	move.w %d0, -0x1ce(%a6)
	bra.s L0f664
L0f660:
	addq.w #0x3, -0x1ce(%a6)
L0f664:
	move.w -0x1d2(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x1d4(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x1d4(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0x148(%a2), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	subq.w #0x4, -0x1cc(%a6)
	addq.w #0x4, -0x1c8(%a6)
	move.w G.3ac0(%a5), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x1cc(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a3
	movea.l 0x3b2(%a3), %a0
	move.l 0xc(%a0), -(%a7)
	pea.l -0x1cc(%a6)
	moveq #3,%d0
	move.l %d0, -(%a7)
	move.w 0x156(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x154(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CME..DrawFrame(%pc)
	move.l #0x102, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x106, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	move.l #0x132, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	move.l #0x131, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	tst.w 0xe6(%a2)
	bne.s L0f74e
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
	move.l #0x12e, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DeleteControl(%a5)
L0f74e:
	movea.l 0x8(%a6), %a0
	tst.l 0xae(%a0)
	beq.w L0f808
	clr.w %d0
	movea.l 0x8(%a6), %a2
	lea.l 0xde(%a2), %a2
	move.w %d0, (%a2)
	moveq #1,%d1
	move.l %d1, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x352(%a0), %a0
	move.w 0x5c(%a0), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	movea.l 0x8(%a6), %a3
	lea.l 0xdc(%a3), %a3
	move.w (%a3), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	movea.l 0x8(%a6), %a4
	lea.l 0xda(%a4), %a4
	move.w (%a4), %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, %d0
	mulu.w #0x2a, %d1
	swap %d0
	mulu.w #0x2a, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d1
	move.l %a2, -0x14(%a6)
	movea.l 0x8(%a6), %a2
	lea.l 0xf4(%a2), %a2
	add.l %a2, %d1
	move.l %d1, -(%a7)
	jsr JT.DisplayRL7View(%a5)
	lea.l 0x14(%a7), %a7
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x352(%a0), %a0
	move.w 0x5c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w (%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w (%a4), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l -0x14(%a6), %a0
	move.w (%a0), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x2a, %d0
	swap %d1
	mulu.w #0x2a, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l %a2, %d0
	move.l %d0, -(%a7)
	jsr JT.DisplayRL7View(%a5)
	lea.l 0x14(%a7), %a7
L0f808:
	move.l -0x1d8(%a6), -(%a7)
	movea.l G.34c4(%a5), %a2
	move.l 0x3b2(%a2), -(%a7)
	movea.l 0x3ae(%a2), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l 0x8(%a6), %a0
	move.l 0x24(%a0), -(%a7)
	jsr JT.CCaption..StartCaption(%a5)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..RefreshControls(%a5)
	bra.w L0fd80
L0f842:
	moveq #0,%d0
	movea.l 0x8(%a6), %a2
	move.l %d0, 0x14c(%a2)
	pea.l -0x1d4(%a6)
	move.l 0x24(%a2), -(%a7)
	jsr JT.CCaption..CloseCaption(%a5)
	pea.l -0x1d4(%a6)
	move.l 0x24(%a2), -(%a7)
	jsr JT.CCaption..GetCaptionRect(%a5)
	tst.l 0xae(%a2)
	bne.w L0f92e
	subq.w #0x6, -0x1d2(%a6)
	clr.w %d0
	move.w %d0, -0x1d4(%a6)
	movea.l G.022a(%a5), %a0
	move.w 0x5a(%a0), %d0
	move.w %d0, -0x1d0(%a6)
	addq.w #0x3, -0x1ce(%a6)
	move.w -0x1d2(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x1d4(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x1d4(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0x148(%a2), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	lea.l 0xc2(%a2), %a2
	move.l %a2, -0x10(%a6)
	lea.l -0x1d4(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.l (%a2)+, (%a0)+
	movea.l G.34c4(%a5), %a2
	movea.l 0x3b2(%a2), %a0
	move.l 0xc(%a0), -(%a7)
	pea.l -0x1d4(%a6)
	moveq #3,%d0
	move.l %d0, -(%a7)
	movea.l 0x8(%a6), %a0
	move.w 0x156(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x154(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CME..DrawFrame(%pc)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	movea.l -0x10(%a6), %a0
	lea.l -0x1d4(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	addq.w #0x1, -0x1d2(%a6)
	addq.w #0x1, -0x1d4(%a6)
	clr.l -(%a7)
	pea.l -0x1d4(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	bra.w L0fbda
L0f92e:
	subq.w #0x6, -0x1d2(%a6)
	clr.w %d0
	move.w %d0, -0x1d4(%a6)
	movea.l G.022a(%a5), %a2
	move.w 0x5a(%a2), %d0
	move.w %d0, -0x1d0(%a6)
	move.w 0x5c(%a2), %d0
	move.w %d0, -0x1ce(%a6)
	clr.l -(%a7)
	movea.l 0x8(%a6), %a2
	lea.l 0xc2(%a2), %a2
	move.l %a2, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	lea.l -0x1d4(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.l (%a2)+, (%a0)+
	moveq #0,%d0
	move.l %d0, %d5
L0f978:
	movea.l G.34c4(%a5), %a0
	movea.l 0x352(%a0), %a0
	move.w 0x5c(%a0), %d0
	ext.l %d0
	cmp.l %d5, %d0
	ble.s L0f99e
	move.l %d5, %d0
	asl.l #0x2, %d0
	lea.l G.29a2(%a5), %a0
	move.l #0x78000402, (%a0, %d0.w)
	addq.l #0x1, %d5
	bra.s L0f978
L0f99e:
	clr.l -(%a7)
	moveq #6,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.29a2(%a5)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #106,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	clr.l -(%a7)
	moveq #6,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.29a2(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #106,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	lea.l G.1c82(%a5), %a0
	move.l %a0, -0x20(%a6)
	moveq #0,%d0
	move.l %d0, %d5
L0fa2c:
	movea.l G.022a(%a5), %a0
	move.w 0x5c(%a0), %d0
	ext.l %d0
	cmp.l %d5, %d0
	ble.s L0fa4c
	movea.l -0x20(%a6), %a0
	addq.l #0x4, -0x20(%a6)
	move.l #0xc1800108, (%a0)
	addq.l #0x1, %d5
	bra.s L0fa2c
L0fa4c:
	clr.l -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l 0x6a(%a2), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	clr.l -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a2
	move.w 0x5c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l G.1c82(%a5)
	clr.l -(%a7)
	move.l 0x6a(%a2), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l 0x352(%a0), %a0
	move.w 0x5c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l 0x8(%a6), %a2
	move.w 0xdc(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0xda(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	lea.l 0xde(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x2a, %d0
	swap %d1
	mulu.w #0x2a, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l 0x8(%a6), %a3
	lea.l 0xf4(%a3), %a3
	add.l %a3, %d0
	move.l %d0, -(%a7)
	jsr JT.DisplayRL7View(%a5)
	lea.l 0x14(%a7), %a7
	movea.l 0x8(%a6), %a0
	move.l 0x62(%a0), -(%a7)
	move.w (%a2), %d3
	move.w %d3, -0xc(%a6)
	tst.w %d3
	seq.b %d3
	neg.b %d3
	ext.w %d3
	ext.l %d3
	move.l %d3, %d0
	mulu.w #0x2a, %d3
	swap %d0
	mulu.w #0x2a, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	add.l %a3, %d3
	movea.l %d3, %a0
	move.l (%a0), -(%a7)
	move.w -0xc(%a6), %d0
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, %d0
	mulu.w #0x2a, %d1
	swap %d0
	mulu.w #0x2a, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d1
	add.l %a3, %d1
	movea.l %d1, %a0
	move.l (%a0), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.w (%a2), %d3
	move.w %d3, -0x8(%a6)
	tst.w %d3
	seq.b %d3
	neg.b %d3
	ext.w %d3
	ext.l %d3
	move.l %d3, -0x4(%a6)
	move.l %d3, %d0
	mulu.w #0x2a, %d3
	swap %d0
	mulu.w #0x2a, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	add.l %a3, %d3
	movea.l %d3, %a0
	move.l 0x22(%a0), %d0
	move.l %d0, -0x28(%a6)
	move.l -0x4(%a6), %d1
	move.l %d1, %d2
	mulu.w #0x2a, %d1
	swap %d2
	mulu.w #0x2a, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l %a3, %d1
	movea.l %d1, %a0
	move.l (%a0), %d1
	move.l %d1, -0x24(%a6)
	move.l %d0, -(%a7)
	move.l %d1, -(%a7)
	move.l -0x4(%a6), %d0
	move.l %d0, %d1
	mulu.w #0x2a, %d0
	swap %d1
	mulu.w #0x2a, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l %a3, %d0
	move.l %d0, -(%a7)
	move.w -0x8(%a6), %d0
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, %d0
	mulu.w #0x2a, %d1
	swap %d0
	mulu.w #0x2a, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d1
	add.l %a3, %d1
	move.l %d1, -(%a7)
	jsr JT.DuplicateRL7View(%a5)
	lea.l 0x10(%a7), %a7
L0fbda:
	pea.l -0x1cc(%a6)
	pea.l -0x1d4(%a6)
	movea.l 0x8(%a6), %a0
	lea.l 0xc2(%a0), %a0
	move.l %a0, -(%a7)
	jsr JT.SectRect(%a5)
	lea.l 0xc(%a7), %a7
	tst.l %d0
	beq.s L0fc38
	subq.w #0x5, -0x1ca(%a6)
	addq.w #0x5, -0x1c6(%a6)
	movea.l 0x8(%a6), %a0
	move.w 0xc8(%a0), %d3
	move.w %d3, %d0
	ext.l %d0
	addq.l #0x3, %d0
	move.w -0x1c6(%a6), %d1
	move.w %d1, %d2
	ext.l %d2
	cmp.l %d2, %d0
	bge.s L0fc20
	addq.w #0x3, %d3
	move.w %d3, -0x1c6(%a6)
L0fc20:
	movea.l 0x8(%a6), %a2
	tst.l 0xb2(%a2)
	bne.s L0fc30
	tst.l 0xb6(%a2)
	beq.s L0fc38
L0fc30:
	move.w 0xd4(%a2), %d0
	move.w %d0, -0x1c6(%a6)
L0fc38:
	movea.l 0x8(%a6), %a0
	move.w 0xe6(%a0), %d0
	moveq #1,%d1
	cmp.w %d1, %d0
	beq.s L0fc50
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
L0fc50:
	move.l #0x102, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x106, -(%a7)
	move.l #0x104, -(%a7)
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
	move.l #0x131, -(%a7)
	move.l #0x144, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
	movea.l 0x8(%a6), %a0
	tst.w 0xe6(%a0)
	bne.s L0fd62
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	move.l #0x12e, -(%a7)
	move.l #0x118, -(%a7)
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
L0fd62:
	move.l 0x8(%a6), -(%a7)
	jsr CPicture..RefreshButtons(%pc)
	movea.l 0x8(%a6), %a0
	tst.l 0xba(%a0)
	beq.s L0fd80
	tst.l 0xbe(%a0)
	beq.s L0fd80
	moveq #0,%d0
	move.l %d0, 0xbe(%a0)
L0fd80:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CPicture..DoClick:			| 0x0fd8c
	link.w %a6, #0xfff8
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x10(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L0fdae
	jmp L0fea4(%pc)
L0fdae:
	movea.l %a3, %a0
	tst.l 0xae(%a0)
	beq.w L0fe7a
	movea.l %a3, %a0
	move.w 0xe0(%a0), %d0
	moveq #4,%d1
	cmp.w %d1, %d0
	beq.s L0fdd0
	movea.l %a4, %a0
	move.b 0x8(%a0), %d0
	moveq #1,%d1
	cmp.b %d1, %d0
	bne.s L0fe3c
L0fdd0:
	clr.w %d0
	move.w %d0, -0x8(%a6)
	movea.l %a3, %a2
	move.w 0xd4(%a2), %d0
	move.w %d0, -0x6(%a6)
	move.w #0x180, -0x4(%a6)
	movea.l G.022a(%a5), %a0
	move.w 0x5c(%a0), %d0
	move.w %d0, -0x2(%a6)
	tst.l 0xb2(%a2)
	bne.s L0fe24
	moveq #1,%d0
	movea.l %a3, %a0
	move.l %d0, 0xb2(%a0)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..HideControls(%a5)
	clr.l -(%a7)
	pea.l -0x8(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	bra.s L0fe78
L0fe24:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0xb2(%a2)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..ShowControls(%a5)
	move.l %a2, -(%a7)
	jsr CPicture..RefreshButtons(%pc)
	bra.s L0fe78
L0fe3c:
	movea.l %a3, %a0
	move.w 0xe0(%a0), %d0
	ext.l %d0
	beq.s L0fe5a
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L0fe5a
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L0fe5a
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L0fe5a
	bra.s L0fe70
L0fe5a:
	movea.l %a3, %a2
	lea.l 0xe2(%a2), %a2
	addq.w #0x2, (%a2)
	move.w (%a2), %d0
	moveq #5,%d1
	cmp.w %d1, %d0
	ble.s L0fe78
	move.w %d1, %d0
	move.w %d0, (%a2)
	bra.s L0fe78
L0fe70:
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0xe2(%a0)
L0fe78:
	bra.s L0fea4
L0fe7a:
	movea.l %a3, %a0
	tst.l 0xba(%a0)
	beq.s L0fe96
	movea.l %a3, %a2
	move.w 0xe0(%a2), %d0
	moveq #4,%d1
	cmp.w %d1, %d0
	beq.s L0fe94
	move.l %a2, -(%a7)
	jsr CPicture..ScrollSmallImage(%pc)
L0fe94:
	bra.s L0fea4
L0fe96:
	move.l 0x14(%a6), -(%a7)
	move.l %d3, -(%a7)
	move.l %a4, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CBureaucrat..DoClick(%a5)
L0fea4:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CPicture..DoIdle:			| 0x0feb2
	link.w %a6, #0xffec
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	movea.l %d0, %a4
	movea.l %a3, %a2
	tst.l 0xb2(%a2)
	beq.s L0fed8
	movea.l G.022a(%a5), %a0
	move.w 0x5c(%a0), %d0
	ext.l %d0
	subq.l #0x3, %d0
	bra.s L0fede
L0fed8:
	move.w 0xd4(%a2), %d0
	ext.l %d0
L0fede:
	move.l %d0, %d6
	move.w 0x50(%a2), %d0
	ext.l %d0
	move.l %d0, %d7
	move.w 0x52(%a2), %d0
	ext.l %d0
	move.l %d0, -0xc(%a6)
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	bne.s L0ff08
	tst.l 0xae(%a2)
	bne.s L0ff0c
	tst.l 0xba(%a2)
	bne.s L0ff0c
L0ff08:
	jmp L1028a(%pc)
L0ff0c:
	pea.l -0x14(%a6)
	jsr JT.GetPtr(%a5)
	addq.w #0x4, %a7
	moveq #4,%d0
	movea.l %a3, %a2
	move.w %d0, 0xe0(%a2)
	tst.l 0xae(%a2)
	beq.w L101c4
	cmpi.w #0x28, -0x12(%a6)
	bge.s L0ff48
	movea.l %a3, %a0
	move.w 0xdc(%a0), %d0
	ble.s L0ff48
	lea.l G.0138(%a5), %a0
	movea.l %a0, %a4
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0xe0(%a0)
	bra.w L0ffde
L0ff48:
	cmpi.w #0x158, -0x14(%a6)
	ble.s L0ff72
	movea.l %a3, %a0
	move.w 0xda(%a0), %d0
	ext.l %d0
	addi.l #0x180, %d0
	cmp.l %d7, %d0
	bge.s L0ff72
	lea.l G.0190(%a5), %a0
	movea.l %a0, %a4
	moveq #2,%d0
	movea.l %a3, %a0
	move.w %d0, 0xe0(%a0)
	bra.s L0ffde
L0ff72:
	cmpi.w #0x28, -0x14(%a6)
	bge.s L0ff92
	movea.l %a3, %a0
	move.w 0xda(%a0), %d0
	ble.s L0ff92
	lea.l G.0164(%a5), %a0
	movea.l %a0, %a4
	moveq #1,%d0
	movea.l %a3, %a0
	move.w %d0, 0xe0(%a0)
	bra.s L0ffde
L0ff92:
	move.l %d6, %d0
	moveq #-40,%d1
	add.l %d1, %d0
	move.w -0x12(%a6), %d1
	ext.l %d1
	cmp.l %d1, %d0
	bge.s L0ffcc
	movea.l %a3, %a0
	move.w 0xdc(%a0), %d0
	ext.l %d0
	movea.l G.022a(%a5), %a0
	move.w 0x5c(%a0), %d1
	ext.l %d1
	add.l %d1, %d0
	cmp.l -0xc(%a6), %d0
	bge.s L0ffcc
	lea.l G.010c(%a5), %a0
	movea.l %a0, %a4
	moveq #3,%d0
	movea.l %a3, %a0
	move.w %d0, 0xe0(%a0)
	bra.s L0ffde
L0ffcc:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0xe2(%a2)
	movea.l G.0226(%a5), %a4
	moveq #4,%d0
	move.w %d0, 0xe0(%a2)
L0ffde:
	moveq #0,%d0
	move.l %d0, %d5
	movea.l G.301c(%a5), %a0
	move.l 0x4(%a0), %d0
	move.l %d0, -0x10(%a6)
L0ffee:
	movea.l G.301c(%a5), %a0
	move.w 0xc(%a0), %d0
	ext.l %d0
	cmp.l %d5, %d0
	ble.w L10086
	movea.l -0x10(%a6), %a0
	move.w (%a0), %d0
	moveq #-1,%d1
	cmp.w %d1, %d0
	bne.s L1000c
	bra.s L1007a
L1000c:
	movea.l -0x10(%a6), %a2
	moveq #24,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.l -0x14(%a6), -(%a7)
	jsr JT.PtInRect(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	beq.s L1007a
	movea.l -0x10(%a6), %a0
	tst.b 0x29(%a0)
	beq.s L1007a
	movea.l -0x10(%a6), %a0
	tst.b 0x28(%a0)
	beq.s L1007a
	clr.w %d0
	movea.l %a3, %a2
	lea.l 0xe2(%a2), %a2
	move.w %d0, (%a2)
	move.l G.0226(%a5), %d0
	movea.l %d0, %a4
	moveq #4,%d1
	movea.l %a3, %a0
	move.w %d1, 0xe0(%a0)
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #16,%d1
	move.l %d1, -(%a7)
	moveq #16,%d1
	move.l %d1, -(%a7)
	movea.l %d0, %a0
	move.l 0x24(%a0), -(%a7)
	move.l 0x20(%a0), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
	clr.w %d0
	move.w %d0, (%a2)
	jmp L1028a(%pc)
L1007a:
	addq.l #0x1, %d5
	moveq #66,%d0
	add.l %d0, -0x10(%a6)
	bra.w L0ffee
L10086:
	move.l %a4, %d0
	beq.s L100ac
	move.l %a4, -(%a7)
	clr.l -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	move.l 0x24(%a0), -(%a7)
	move.l 0x20(%a0), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
L100ac:
	jsr JT.GetTicks(%a5)
	movea.l %a3, %a0
	move.l 0x1c(%a0), %d1
	cmp.l %d1, %d0
	ble.w L101c0
	movea.l %a3, %a2
	move.w 0xda(%a2), %d0
	ext.l %d0
	move.l %d0, -0x8(%a6)
	move.w 0xdc(%a2), %d0
	ext.l %d0
	move.l %d0, -0x4(%a6)
	move.w 0xe0(%a2), %d0
	ext.l %d0
	beq.s L100ee
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L10106
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L10122
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L1013a
	bra.s L10154
L100ee:
	movea.l %a3, %a2
	lea.l 0xdc(%a2), %a2
	movea.l %a3, %a0
	move.w 0xe2(%a0), %d0
	sub.w %d0, (%a2)
	move.w (%a2), %d0
	bpl.s L10154
	clr.w %d0
	move.w %d0, (%a2)
	bra.s L10154
L10106:
	movea.l %a3, %a2
	lea.l 0xda(%a2), %a2
	movea.l %a3, %a0
	move.w 0xe2(%a0), %d0
	add.w %d0, (%a2)
	move.w (%a2), %d0
	move.w 0xd6(%a0), %d3
	cmp.w %d3, %d0
	ble.s L10154
	move.w %d3, (%a2)
	bra.s L10154
L10122:
	movea.l %a3, %a2
	lea.l 0xda(%a2), %a2
	movea.l %a3, %a0
	move.w 0xe2(%a0), %d0
	sub.w %d0, (%a2)
	move.w (%a2), %d0
	bpl.s L10154
	clr.w %d0
	move.w %d0, (%a2)
	bra.s L10154
L1013a:
	movea.l %a3, %a2
	lea.l 0xdc(%a2), %a2
	movea.l %a3, %a0
	move.w 0xe2(%a0), %d0
	add.w %d0, (%a2)
	move.w (%a2), %d0
	move.w 0xd8(%a0), %d3
	cmp.w %d3, %d0
	ble.s L10154
	move.w %d3, (%a2)
L10154:
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a0
	move.w 0x5c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a3, %a2
	move.w 0xdc(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0xda(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	lea.l 0xde(%a2), %a2
	move.w (%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, %d1
	mulu.w #0x2a, %d0
	swap %d1
	mulu.w #0x2a, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	lea.l 0xf4(%a0), %a0
	add.l %a0, %d0
	move.l %d0, -(%a7)
	jsr JT.DisplayRL7View(%a5)
	lea.l 0x14(%a7), %a7
	move.w (%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	move.w %d0, (%a2)
	jsr JT.GetTicks(%a5)
	addq.l #0x3, %d0
	movea.l %a3, %a0
	move.l %d0, 0x1c(%a0)
L101c0:
	jmp L1028a(%pc)
L101c4:
	movea.l %a3, %a0
	tst.l 0xba(%a0)
	beq.w L1028a
	movea.l %a3, %a2
	move.w 0xc2(%a2), %d0
	move.w -0x14(%a6), %d3
	cmp.w %d3, %d0
	bgt.w L1025c
	move.w 0xc6(%a2), %d0
	cmp.w %d3, %d0
	blt.s L1025c
	movea.l %a3, %a2
	move.w 0xc4(%a2), %d3
	move.w -0x12(%a6), %d4
	cmp.w %d4, %d3
	bgt.s L1021a
	move.w %d3, %d0
	ext.l %d0
	moveq #16,%d1
	add.l %d1, %d0
	move.w %d4, %d1
	ext.l %d1
	cmp.l %d1, %d0
	blt.s L1021a
	tst.l 0xbe(%a2)
	beq.s L1021a
	lea.l G.0138(%a5), %a0
	movea.l %a0, %a4
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0xe0(%a0)
	bra.s L10268
L1021a:
	movea.l %a3, %a2
	move.w 0xc8(%a2), %d3
	move.w %d3, %d0
	ext.l %d0
	moveq #-16,%d1
	add.l %d1, %d0
	move.w -0x12(%a6), %d4
	move.w %d4, %d1
	ext.l %d1
	cmp.l %d1, %d0
	bgt.s L1024e
	cmp.w %d4, %d3
	blt.s L1024e
	tst.l 0xbe(%a2)
	bne.s L1024e
	lea.l G.010c(%a5), %a0
	movea.l %a0, %a4
	moveq #3,%d0
	movea.l %a3, %a0
	move.w %d0, 0xe0(%a0)
	bra.s L10268
L1024e:
	movea.l G.0226(%a5), %a4
	moveq #4,%d0
	movea.l %a3, %a0
	move.w %d0, 0xe0(%a0)
	bra.s L10268
L1025c:
	movea.l G.0226(%a5), %a4
	moveq #4,%d0
	movea.l %a3, %a0
	move.w %d0, 0xe0(%a0)
L10268:
	move.l %a4, -(%a7)
	clr.l -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	move.l 0x24(%a0), -(%a7)
	move.l 0x20(%a0), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
L1028a:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CPicture..ScrollSmallImage:			| 0x10296
	link.w %a6, #0xfc34
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a2
	move.w 0x52(%a2), %d0
	ext.l %d0
	move.l %d0, -0x4(%a6)
	movea.l 0xaa(%a2), %a3
	move.w 0x10(%a3), %d1
	ext.l %d1
	move.l %d1, -0xc(%a6)
	move.l 0x4(%a3), %d1
	andi.l #0xffffff, %d1
	move.l %d1, -0x8(%a6)
	move.w 0xc8(%a2), %d1
	ext.l %d1
	move.w 0xc4(%a2), %d2
	ext.l %d2
	sub.l %d2, %d1
	sub.l %d1, %d0
	move.l %d0, %d6
	tst.l 0xbe(%a2)
	bne.w L103c4
	moveq #0,%d0
	move.l %d0, %d7
L102e8:
	move.l %d7, %d0
	cmp.l %d6, %d0
	bge.w L103ba
	moveq #0,%d0
	move.l %d0, %d4
L102f4:
	move.l %d4, %d3
	cmp.l -0x4(%a6), %d3
	bge.s L10328
	movea.l %a4, %a0
	move.w 0xc4(%a0), %d0
	ext.l %d0
	add.l %d7, %d0
	add.l %d3, %d0
	move.l -0xc(%a6), %d1
	jsr JT.ULMULT(%a5)
	add.l -0x8(%a6), %d0
	ori.l #0x40000000, %d0
	asl.l #0x2, %d3
	lea.l -0x3cc(%a6), %a0
	move.l %d0, (%a0, %d3.w)
	addq.l #0x1, %d4
	bra.s L102f4
L10328:
	movea.l %a4, %a2
	lea.l 0xc4(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l -0x3cc(%a6)
	clr.l -(%a7)
	movea.l %a4, %a3
	lea.l 0xaa(%a3), %a3
	movea.l (%a3), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	movea.l (%a3), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SwitchOneLct(%a5)
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l -0x3cc(%a6)
	clr.l -(%a7)
	movea.l (%a3), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	addq.l #0x1, %d7
	bra.w L102e8
L103ba:
	movea.l %a4, %a0
	move.w %d6, 0xdc(%a0)
	bra.w L104a2
L103c4:
	move.l %d6, %d7
L103c6:
	cmpi.l #0x0, %d7
	bmi.w L1049a
	moveq #0,%d0
	move.l %d0, %d4
L103d4:
	move.l %d4, %d3
	cmp.l -0x4(%a6), %d3
	bge.s L10408
	movea.l %a4, %a0
	move.w 0xc4(%a0), %d0
	ext.l %d0
	add.l %d7, %d0
	add.l %d3, %d0
	move.l -0xc(%a6), %d1
	jsr JT.ULMULT(%a5)
	add.l -0x8(%a6), %d0
	ori.l #0x40000000, %d0
	asl.l #0x2, %d3
	lea.l -0x3cc(%a6), %a0
	move.l %d0, (%a0, %d3.w)
	addq.l #0x1, %d4
	bra.s L103d4
L10408:
	movea.l %a4, %a2
	lea.l 0xc4(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l -0x3cc(%a6)
	clr.l -(%a7)
	movea.l %a4, %a3
	lea.l 0xaa(%a3), %a3
	movea.l (%a3), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	movea.l (%a3), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SwitchOneLct(%a5)
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	pea.l -0x3cc(%a6)
	clr.l -(%a7)
	movea.l (%a3), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	subq.l #0x1, %d7
	bra.w L103c6
L1049a:
	clr.w %d0
	movea.l %a4, %a0
	move.w %d0, 0xdc(%a0)
L104a2:
	movea.l %a4, %a2
	lea.l 0xbe(%a2), %a2
	move.l (%a2), %d0
	neg.l %d0
	subx.l %d0, %d0
	addq.l #0x1, %d0
	move.l %d0, (%a2)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CPicture..Close:			| 0x104be
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l %a2, -(%a7)
	jsr CPicture..ClosePicture(%pc)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisposeControls(%a5)
	move.l G.0226(%a5), -(%a7)
	clr.l -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	movea.l G.0226(%a5), %a0
	move.l 0x24(%a0), -(%a7)
	move.l 0x20(%a0), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
	movea.l %a2, %a0
	movea.l 0xaa(%a0), %a1
	move.b #0x4, 0x1c(%a1)
	moveq #1,%d0
	movea.l G.34c4(%a5), %a1
	movea.l 0x3ae(%a1), %a1
	move.l %d0, 0x4c(%a1)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	clr.l -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	clr.l -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransCol(%a5)
	clr.l -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l #0xff, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransCol(%a5)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisposeControls(%a5)
	movea.l %a2, %a0
	move.l 0x20(%a0), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
	move.l %a2, -(%a7)
	jsr JT.CBureaucrat..FreeResource(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	clr.l -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CPicture..ClosePicture:			| 0x105c8
	link.w %a6, #0xfff8
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a0
	tst.l 0xae(%a0)
	beq.s L10626
	clr.w %d0
	move.w %d0, -0x6(%a6)
	move.w %d0, -0x8(%a6)
	movea.l G.022a(%a5), %a2
	move.w 0x5a(%a2), %d0
	move.w %d0, -0x4(%a6)
	move.w 0x5c(%a2), %d0
	move.w %d0, -0x2(%a6)
	clr.l -(%a7)
	clr.l -(%a7)
	pea.l -0x8(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l %a4, %a0
	move.l 0x148(%a0), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	bra.s L1064e
L10626:
	movea.l %a4, %a2
	move.l 0x148(%a2), -(%a7)
	movea.l G.34c4(%a5), %a3
	movea.l 0x3b2(%a3), %a0
	move.l 0xc(%a0), -(%a7)
	lea.l 0xc2(%a2), %a2
	move.l %a2, -(%a7)
	moveq #3,%d0
	move.l %d0, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a3, -(%a7)
	jsr CME..CloseFrame(%pc)
L1064e:
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
