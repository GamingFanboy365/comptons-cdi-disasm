CContent..Initialize:			| 0x093c0
	link.w %a6, #0xffe4
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	lea.l G.3de6(%a5), %a0
	lea.l -0x1c(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l G.3dde(%a5), %a0
	lea.l -0x14(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.l 0x18(%a6), -(%a7)
	move.l 0x14(%a6), -(%a7)
	move.l 0x10(%a6), -(%a7)
	pea.l -0x14(%a6)
	pea.l -0x1c(%a6)
	move.l %a4, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CKeyboard..IKeyboard(%a5)
	lea.l -0x1c(%a6), %a0
	movea.l %a3, %a1
	lea.l 0x626(%a1), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	lea.l -0x14(%a6), %a0
	movea.l %a3, %a1
	lea.l 0x62e(%a1), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.s L0944a
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a2, (%a0)
L0944a:
	move.l -0xc(%a6), %d0
	movea.l %a3, %a2
	lea.l 0x636(%a2), %a2
	move.l %d0, (%a2)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	move.w -0x10(%a6), %d0
	ext.l %d0
	move.w -0x14(%a6), %d1
	ext.l %d1
	sub.l %d1, %d0
	subq.l #0x4, %d0
	movea.l (%a2), %a0
	move.l %d0, 0x6e(%a0)
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x63e(%a0)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CContent..Start:			| 0x0948c
	link.w %a6, #0xfff8
	movem.l %a2-%a4, -(%a7)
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
	moveq #4,%d0
	movea.l G.34c4(%a5), %a0
	move.w %d0, 0x40e(%a0)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CBureaucrat..LoadResourceSegment(%a5)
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
	move.l %d0, -0x8(%a6)
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..DoTransition(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetSResource(%a5)
	move.l %d0, -0x8(%a6)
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
	move.l #0x106, -(%a7)
	move.l #0x124, -(%a7)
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
	move.l #0x10d, -(%a7)
	move.l #0x125, -(%a7)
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
	move.l #0x10a, -(%a7)
	move.l #0x126, -(%a7)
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
	move.l #0x109, -(%a7)
	move.l #0x127, -(%a7)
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
	move.l #0x10b, -(%a7)
	move.l #0x128, -(%a7)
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
	move.l #0x10c, -(%a7)
	move.l #0x129, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..CreateButton(%a5)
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
	clr.l -(%a7)
	pea.l -0x4(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l -0x4(%a6), %a0
	move.l (%a0), %d0
	addi.l #0x124, %d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CContent..Close:			| 0x097a0
	link.w %a6, #0xfffc
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	clr.l -(%a7)
	pea.l -0x4(%a6)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	movea.l %a3, %a2
	move.l 0x63a(%a2), %d0
	subq.l #0x1, %d0
	movea.l -0x4(%a6), %a0
	move.l %d0, (%a0)
	move.l 0x636(%a2), -(%a7)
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

CContent..DoCommand:			| 0x09826
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L098b6
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L098b6
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L098b6
	cmpi.l #0x111, %d0
	beq.s L098b6
	cmpi.l #0x112, %d0
	beq.s L098b6
	cmpi.l #0x115, %d0
	beq.s L098b6
	cmpi.l #0x113, %d0
	beq.s L098b6
	cmpi.l #0x114, %d0
	beq.s L098b6
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L098bc
	cmpi.l #0x124, %d0
	beq.s L098d2
	cmpi.l #0x125, %d0
	beq.w L09998
	cmpi.l #0x126, %d0
	beq.w L09a5e
	cmpi.l #0x127, %d0
	beq.w L09b24
	cmpi.l #0x128, %d0
	beq.w L09bea
	cmpi.l #0x129, %d0
	beq.w L09cb0
	bra.w L09d74
L098b6:
	move.l %a3, -(%a7)
	jsr CContent..Close(%pc)
L098bc:
	move.l %d3, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.w L09d7c
L098d2:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x63e(%a2)
	moveq #1,%d0
	move.l %d0, 0x63a(%a2)
	move.l #0x106, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10d, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10a, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x109, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10b, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10c, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	lea.l 0x636(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3d2(%a0), %a0
	move.l 0x4fa(%a0), %d0
	movea.l (%a2), %a0
	move.l %d0, 0x4(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	move.l #0x400, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..AllocateBlocks(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L09988
	pea.l G.3dd6(%a5)	| "No memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L09988:
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x3c(%a0), %a0
	jsr (%a0)
	bra.w L09d7c
L09998:
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x63e(%a2)
	moveq #2,%d0
	move.l %d0, 0x63a(%a2)
	move.l #0x106, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10d, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10a, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x109, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10b, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10c, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	lea.l 0x636(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3f6(%a0), %a0
	move.l 0xc(%a0), %d0
	movea.l (%a2), %a0
	move.l %d0, 0x4(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	move.l #0x400, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..AllocateBlocks(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L09a4e
	pea.l G.3dd6(%a5)	| "No memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L09a4e:
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x3c(%a0), %a0
	jsr (%a0)
	bra.w L09d7c
L09a5e:
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x63e(%a2)
	moveq #3,%d0
	move.l %d0, 0x63a(%a2)
	move.l #0x106, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10d, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10a, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x109, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10b, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10c, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	lea.l 0x636(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3fa(%a0), %a0
	move.l 0xc(%a0), %d0
	movea.l (%a2), %a0
	move.l %d0, 0x4(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	move.l #0x400, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..AllocateBlocks(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L09b14
	pea.l G.3dd6(%a5)	| "No memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L09b14:
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x3c(%a0), %a0
	jsr (%a0)
	bra.w L09d7c
L09b24:
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x63e(%a2)
	moveq #4,%d0
	move.l %d0, 0x63a(%a2)
	move.l #0x106, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10d, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10a, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x109, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10b, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10c, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	lea.l 0x636(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3fe(%a0), %a0
	move.l 0xc(%a0), %d0
	movea.l (%a2), %a0
	move.l %d0, 0x4(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	move.l #0x400, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..AllocateBlocks(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L09bda
	pea.l G.3dd6(%a5)	| "No memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L09bda:
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x3c(%a0), %a0
	jsr (%a0)
	bra.w L09d7c
L09bea:
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x63e(%a2)
	moveq #5,%d0
	move.l %d0, 0x63a(%a2)
	move.l #0x106, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10d, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10a, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x109, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10b, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10c, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	lea.l 0x636(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x402(%a0), %a0
	move.l 0x62(%a0), %d0
	movea.l (%a2), %a0
	move.l %d0, 0x4(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	move.l #0x400, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..AllocateBlocks(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L09ca0
	pea.l G.3dd6(%a5)	| "No memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L09ca0:
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x3c(%a0), %a0
	jsr (%a0)
	bra.w L09d7c
L09cb0:
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x63e(%a2)
	moveq #6,%d0
	move.l %d0, 0x63a(%a2)
	move.l #0x106, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10d, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10a, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x109, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10b, -(%a7)
	clr.l -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	move.l #0x10c, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..SetCtlValue(%a5)
	lea.l 0x636(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CMatch..UnloadHeader(%a5)
	movea.l G.34c4(%a5), %a0
	movea.l 0x428(%a0), %a0
	move.l 0xc(%a0), %d0
	movea.l (%a2), %a0
	move.l %d0, 0x4(%a0)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
	move.l #0x400, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..AllocateBlocks(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L09d66
	pea.l G.3dd6(%a5)	| "No memory"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L09d66:
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a0
	movea.l 0x3c(%a0), %a0
	jsr (%a0)
	bra.s L09d7c
L09d74:
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr JT.CKeyboard..DoCommand(%a5)
L09d7c:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CContent..DoClick:			| 0x09d88
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L09da8
	bra.s L09db6
L09da8:
	move.l 0x14(%a6), -(%a7)
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CKeyboard..DoClick(%a5)
L09db6:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CContent..DisplayMatching:			| 0x09dc4
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	moveq #0,%d0
	movea.l %a3, %a2
	lea.l 0x636(%a2), %a2
	movea.l (%a2), %a0
	move.l %d0, 0x72(%a0)
	movea.l %a3, %a0
	lea.l 0x4d6(%a0), %a0
	move.l %a0, -(%a7)
	movea.l (%a2), %a2
	move.l 0x5e(%a2), -(%a7)
	pea.l JT.PrepareName(%a5)
	movea.l %a3, %a0
	move.l 0x63e(%a0), -(%a7)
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

CContent..ReadBlock:			| 0x09e16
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
	move.l 0x636(%a0), -(%a7)
	jsr JT.CMatch..ReadOneBlock(%a5)
	movea.l %a3, %a0
	move.l %d0, 0x250(%a0)
	moveq #0,%d0
	move.l %d0, %d6
L09e50:
	move.l %d6, %d3
	moveq #4,%d0
	cmp.l %d0, %d3
	bge.s L09e7c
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
	bra.s L09e50
L09e7c:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CContent..ListSelection:			| 0x09e8a
	link.w %a6, #0xfbb4
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0x10(%a6), %a4
	move.l 0x14(%a6), %d3
	movea.l G.34c4(%a5), %a0
	tst.l 0x36a(%a0)
	beq.s L09eba
	move.l #0x3ed, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	jsr JT.CME..PlayHelpMsg(%a5)
	jmp L0a112(%pc)
L09eba:
	movea.l %a4, %a0
	tst.b (%a0)
	bne.s L09f3a
	addq.w #0x1, %a4
	movea.l %a4, %a0
	addq.w #0x1, %a4
	move.b (%a0), %d0
	ext.w %d0
	ext.l %d0
	andi.l #0xff, %d0
	move.l %d0, %d4
	moveq #127,%d1
	cmp.l %d1, %d0
	bne.s L09ede
	jmp L0a112(%pc)
L09ede:
	cmpi.l #0x89, %d4
	bne.s L09f26
	moveq #6,%d0
	move.l %d0, -(%a7)
	pea.l -0x4c(%a6)
	movea.l %a4, %a2
	addq.w #0x2, %a2
	move.l %a2, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	pea.l -0x44c(%a6)
	pea.l -0x4c(%a6)
	movea.l %a3, %a0
	move.l 0x636(%a0), -(%a7)
	jsr JT.CMatch..GetObject(%a5)
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	move.l %a4, -(%a7)
	pea.l -0x24c(%a6)
	jsr JT.strcpy(%a5)
	addq.w #0x8, %a7
	bra.s L09f40
L09f26:
	cmpi.l #0x7f, %d4
	ble.s L09eba
	move.l %a4, -(%a7)
	jsr JT.GetShort(%a5)
	addq.w #0x4, %a7
	adda.l %d0, %a4
	bra.s L09eba
L09f3a:
	addq.w #0x1, %a4
	bra.w L09eba
L09f40:
	move.l %a3, -(%a7)
	jsr CContent..Close(%pc)
	movea.l %a3, %a0
	move.l 0x63a(%a0), %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L09f7e
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L09fe4
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.w L0a034
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.w L0a064
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.w L0a094
	moveq #6,%d1
	cmp.l %d1, %d0
	beq.w L0a0c2
	bra.w L0a112
L09f7e:
	moveq #54,%d0
	move.l %d0, -(%a7)
	pea.l -0x44(%a6)
	pea.l -0x44c(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.w -0x10(%a6), %d0
	ext.l %d0
	move.l %d0, -0xe(%a6)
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
	bra.w L0a112
L09fe4:
	moveq #-1,%d0
	move.w %d0, -0x24c(%a6)
	clr.w %d0
	move.w %d0, -0x24a(%a6)
	moveq #82,%d0
	move.l %d0, -(%a7)
	pea.l -0x248(%a6)
	pea.l -0x44c(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	move.l 0x3f6(%a0), -(%a7)
	pea.l -0x24c(%a6)
	moveq #86,%d0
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
	bra.w L0a112
L0a034:
	movea.l G.34c4(%a5), %a0
	move.l 0x3fa(%a0), -(%a7)
	pea.l -0x44c(%a6)
	moveq #48,%d0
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
	bra.w L0a112
L0a064:
	movea.l G.34c4(%a5), %a0
	move.l 0x3fe(%a0), -(%a7)
	pea.l -0x44c(%a6)
	moveq #48,%d0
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
	bra.w L0a112
L0a094:
	movea.l G.34c4(%a5), %a0
	move.l 0x402(%a0), -(%a7)
	pea.l -0x44c(%a6)
	moveq #56,%d0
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
	bra.s L0a112
L0a0c2:
	moveq #-1,%d0
	move.w %d0, -0x24c(%a6)
	clr.w %d0
	move.w %d0, -0x24a(%a6)
	move.l #0x82, -(%a7)
	pea.l -0x248(%a6)
	pea.l -0x44c(%a6)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l G.34c4(%a5), %a0
	move.l 0x428(%a0), -(%a7)
	pea.l -0x24c(%a6)
	move.l #0x86, -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l G.34c4(%a5), -(%a7)
	movea.l G.34c4(%a5), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
L0a112:
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)
