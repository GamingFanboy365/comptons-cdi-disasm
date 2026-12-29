CMovie..IMovie:			| 0x2701c
	link.w %a6, #0xfff0
	movem.l %d3/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x18(%a6), %d3
	movea.l %a3, %a2
	move.l 0x1c(%a6), 0xc(%a2)
	move.l %d3, 0x10(%a2)
	moveq #0,%d0
	move.l %d0, 0x2c(%a2)
	move.l 0x14(%a6), 0x1c(%a2)
	move.l 0x10(%a6), %d0
	beq.s L2705e
	movea.l %a3, %a2
	move.l 0x10(%a6), 0x20(%a2)
	moveq #0,%d0
	move.l %d0, 0x30(%a2)
	bra.s L27094
L2705e:
	moveq #30,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x10(%a6)
	tst.l %d0
	beq.s L2707a
	move.l %d0, -0x8(%a6)
	lea.l G.2f3c(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
L2707a:
	move.l -0x10(%a6), %d0
	movea.l %a3, %a0
	move.l %d0, 0x20(%a0)
	tst.l %d0
	bne.s L2708c
	moveq #-1,%d0
	bra.s L270e2
L2708c:
	moveq #1,%d0
	movea.l %a3, %a0
	move.l %d0, 0x30(%a0)
L27094:
	move.l %a4, %d0
	beq.s L270a6
	movea.l %a3, %a2
	move.l %a4, 0x24(%a2)
	moveq #0,%d0
	move.l %d0, 0x34(%a2)
	bra.s L270dc
L270a6:
	moveq #30,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0xc(%a6)
	tst.l %d0
	beq.s L270c2
	move.l %d0, -0x4(%a6)
	lea.l G.2f3c(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
L270c2:
	move.l -0xc(%a6), %d0
	movea.l %a3, %a0
	move.l %d0, 0x24(%a0)
	tst.l %d0
	bne.s L270d4
	moveq #-1,%d0
	bra.s L270e2
L270d4:
	moveq #1,%d0
	movea.l %a3, %a0
	move.l %d0, 0x34(%a0)
L270dc:
	move.l %a3, G.2f44(%a5)
	moveq #0,%d0
L270e2:
	movem.l (%a7)+, %d3/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x18(%a7), %a7
	jmp (%a0)

CMovie..Signal:			| 0x270f0
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	cmpi.l #0x3ef, %d3
	bne.s L27132
	movea.l %a2, %a0
	move.w 0x5e(%a0), %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	beq.s L2711e
	movea.l %a2, %a0
	addq.b #0x1, 0x5c(%a0)
	bra.s L27132
L2711e:
	movea.l %a2, %a0
	move.w 0x5e(%a0), %d0
	ext.l %d0
	moveq #16,%d1
	and.l %d1, %d0
	beq.s L27132
	movea.l %a2, %a0
	addq.b #0x1, 0x5d(%a0)
L27132:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMovie..Start:			| 0x2713e
	link.w %a6, #0xfffc
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr CMemory..MarkMem(%pc)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr CMemory..MarkMem(%pc)
	moveq #84,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr CMemory..BankMalloc(%pc)
	movea.l %a3, %a0
	move.l %d0, 0x78(%a0)
	tst.l %d0
	bne.s L27186
	pea.l G.300c(%a5)	| "CMovie: no mem for PCL's"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L27186:
	moveq #12,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr CMemory..BankMalloc(%pc)
	movea.l %a3, %a0
	move.l %d0, 0x7c(%a0)
	tst.l %d0
	bne.s L271a8
	pea.l G.2ff2(%a5)	| "CMovie: no mem for CIL's"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L271a8:
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CMovie..ResetMoviePcb(%pc)
	clr.w %d0
	movea.l %a3, %a0
	move.w %d0, 0x5a(%a0)
	move.w %d0, 0x56(%a0)
	move.l %a4, %d0
	move.l %d0, -0x4(%a6)
	movea.l G.30b4(%a5), %a2
	movea.l 0x4(%a2), %a0
	movea.l %d0, %a1
	cmpa.l %a1, %a0
	bhi.s L271e6
	movea.l 0x4(%a2), %a0
	adda.l 0x10c(%a2), %a0
	cmpa.l %a1, %a0
	bcs.s L271e6
	moveq #0,%d0
	move.l %d0, G.3010(%a5)
	bra.s L271ec
L271e6:
	moveq #1,%d0
	move.l %d0, G.3010(%a5)
L271ec:
	move.l #0x2d64, %d5
	moveq #0,%d0
	move.l %d0, %d4
L271f6:
	cmpi.l #0x2, %d4
	bge.s L2722e
	move.l %d5, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr CMemory..BankMalloc(%pc)
	move.l %d4, %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	moveq #64,%d2
	adda.l %d2, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	tst.l %d0
	bne.s L2722a
	pea.l G.2fd8(%a5)	| "CMovie: no mem for load buff"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L2722a:
	addq.l #0x1, %d4
	bra.s L271f6
L2722e:
	moveq #0,%d0
	move.l %d0, %d4
L27232:
	move.l %d4, %d0
	cmp.l %d5, %d0
	bge.s L2724e
	movea.l %a3, %a2
	movea.l 0x40(%a2), %a0
	adda.l %d4, %a0
	clr.b (%a0)
	movea.l 0x44(%a2), %a0
	adda.l %d4, %a0
	clr.b (%a0)
	addq.l #0x1, %d4
	bra.s L27232
L2724e:
	moveq #0,%d0
	move.l %d0, %d4
L27252:
	cmpi.l #0x2, %d4
	bge.s L272aa
	move.l %d4, %d3
	asl.l #0x2, %d3
	movea.l %a3, %a2
	moveq #48,%d0
	adda.l %d0, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	tst.l (%a0)
	beq.s L272a6
	move.l #0x180, -(%a7)
	moveq #120,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.3010(%a5), -(%a7)
	moveq #8,%d0
	move.l %d0, -(%a7)
	move.l %d4, %d0
	move.l #0xb400, %d1
	jsr JT.ULMULT(%a5)
	add.l -0x4(%a6), %d0
	move.l %d0, -(%a7)
	move.l %d4, %d0
	asl.l #0x2, %d0
	movea.l %a3, %a0
	moveq #32,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr CGrafport..Create(%pc)
L272a6:
	addq.l #0x1, %d4
	bra.s L27252
L272aa:
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x3c(%a2)
	moveq #0,%d0
	move.l %d0, 0xc(%a2)
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMovie..BuildMovieLcts:			| 0x272cc
	link.w %a6, #0xfff4
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	lea.l G.1c82(%a5), %a0
	movea.l %a0, %a4
	lea.l G.29a2(%a5), %a0
	move.l %a0, -0xc(%a6)
	lea.l G.1aa2(%a5), %a0
	move.l %a0, -0x8(%a6)
	move.l G.3010(%a5), %d0
	bne.s L272fc
	move.l #0xc0002315, %d7
	bra.s L27302
L272fc:
	move.l #0xc0001523, %d7
L27302:
	moveq #0,%d0
	move.l %d0, %d6
L27306:
	cmpi.l #0x78, %d6
	bge.s L2737a
	move.l %d6, %d3
	move.l %d3, %d4
	mulu.w #0x180, %d3
	swap %d4
	mulu.w #0x180, %d4
	swap %d4
	clr.w %d4
	add.l %d4, %d3
	movea.l %a3, %a2
	movea.l 0x20(%a2), %a0
	move.l %d3, -0x4(%a6)
	add.l 0x4(%a0), %d3
	andi.l #0xffffff, %d3
	ori.l #0x40000000, %d3
	move.l %d6, %d0
	asl.l #0x2, %d0
	add.l %a4, %d0
	movea.l %d0, %a0
	move.l %d3, (%a0)
	move.l -0x4(%a6), %d0
	movea.l 0x24(%a2), %a0
	add.l 0x4(%a0), %d0
	andi.l #0xffffff, %d0
	ori.l #0x40000000, %d0
	move.l %d6, %d1
	asl.l #0x2, %d1
	add.l -0xc(%a6), %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	move.l %d6, %d0
	asl.l #0x2, %d0
	add.l -0x8(%a6), %d0
	movea.l %d0, %a0
	move.l %d7, (%a0)
	addq.l #0x1, %d6
	bra.s L27306
L2737a:
	movea.l %a3, %a2
	move.w 0x4e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	moveq #120,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	clr.l -(%a7)
	move.l G.3010(%a5), %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.w 0x4e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	moveq #120,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l -0xc(%a6), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.3010(%a5), %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	moveq #0,%d0
	move.l %d0, %d6
L273e4:
	cmpi.l #0x78, %d6
	bge.s L2741a
	move.l G.3010(%a5), %d0
	beq.s L273fa
	move.l #0xcb000000, %d0
	bra.s L27400
L273fa:
	move.l #0xca000000, %d0
L27400:
	addi.l #0x808000, %d0
	addi.l #0x80, %d0
	move.l %d6, %d1
	asl.l #0x2, %d1
	add.l %a4, %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d6
	bra.s L273e4
L2741a:
	movea.l %a3, %a2
	move.w 0x4e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	moveq #120,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	clr.l -(%a7)
	move.l G.3010(%a5), %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.w 0x4e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	moveq #120,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.3010(%a5), %d0
	asl.l #0x2, %d0
	movea.l G.022a(%a5), %a0
	moveq #106,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.w 0x4e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	moveq #120,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l -0x8(%a6), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x6a(%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.w 0x4e(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	moveq #120,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l -0x8(%a6), -(%a7)
	clr.l -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x6a(%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CMovie..GotoMovie:			| 0x274d8
	link.w %a6, #0xfef4
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d4
	movea.l 0x14(%a6), %a2
	move.w #0x88, 0x28(%a2)
	moveq #90,%d0
	move.w %d0, 0x2a(%a2)
	moveq #2,%d0
	move.w %d0, 0x2e(%a2)
	moveq #48,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a3
	lea.l 0x80(%a3), %a3
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l %d4, -(%a7)
	move.l %a4, -(%a7)
	jsr CMovie..StopMovie(%pc)
	move.l 0x10(%a6), %d0
	beq.s L27558
	moveq #8,%d0
	move.l %d0, -(%a7)
	movea.l %a4, %a2
	moveq #76,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.l 0x10(%a6), -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	movea.l %a4, %a0
	move.w 0x4c(%a0), %d0
	ext.l %d0
	divs.w #0x2, %d0
	swap %d0
	ext.l %d0
	move.l %d0, %d7
	move.w %d7, %d3
	sub.w %d3, 0x4c(%a0)
	sub.w %d3, 0x50(%a0)
	bra.s L27596
L27558:
	movea.l %a4, %a2
	move.w #0xc8, 0x52(%a2)
	move.w 0x52(%a2), %d0
	movea.l 0x14(%a6), %a3
	sub.w 0x2a(%a3), %d0
	move.w %d0, 0x4e(%a2)
	movea.l G.022a(%a5), %a0
	move.w 0x5a(%a0), %d0
	ext.l %d0
	move.w 0x28(%a3), %d1
	ext.l %d1
	sub.l %d1, %d0
	asr.l #0x1, %d0
	move.w %d0, 0x4c(%a2)
	move.w 0x4c(%a2), %d0
	add.w 0x28(%a3), %d0
	subq.w #0x4, %d0
	move.w %d0, 0x50(%a2)
L27596:
	move.l %a4, -(%a7)
	jsr CMovie..BuildMovieLcts(%pc)
	clr.w %d0
	move.w %d0, -0xc(%a6)
	clr.w %d0
	move.w %d0, -0xa(%a6)
	move.w #0x180, -0x8(%a6)
	moveq #120,%d0
	move.w %d0, -0x6(%a6)
	clr.l -(%a7)
	pea.l -0xc(%a6)
	movea.l %a4, %a0
	move.l 0x20(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	clr.l -(%a7)
	pea.l -0xc(%a6)
	movea.l %a4, %a0
	move.l 0x24(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.l %a4, -(%a7)
	jsr CMovie..GetFirstFrame(%pc)
	move.l %d4, G.3014(%a5)
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CMovie..GetFirstFrame:			| 0x275f4
	link.w %a6, #0xfff8
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	clr.w %d0
	move.w %d0, -0x8(%a6)
	clr.w %d0
	move.w %d0, -0x6(%a6)
	move.w #0x180, -0x4(%a6)
	moveq #120,%d0
	move.w %d0, -0x2(%a6)
	movea.l %a4, %a2
	move.l 0x10(%a2), -(%a7)
	move.l 0x14(%a2), -(%a7)
	move.w 0xac(%a2), %d0
	ext.l %d0
	add.l 0x96(%a2), %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l 0x10(%a2), -(%a7)
	move.l 0x40(%a2), -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	move.l #0x914, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	tst.w 0xae(%a2)
	beq.s L276c6
	move.l #0x180, -(%a7)
	movea.l %a4, %a2
	move.w 0x4c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l 0x20(%a2), %a0
	move.l 0x4(%a0), -(%a7)
	lea.l 0xaa(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a3
	lea.l 0xa8(%a3), %a3
	move.w (%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	move.l 0x40(%a0), -(%a7)
	jsr JT.DeCompressDyuv(%a5)
	lea.l 0x18(%a7), %a7
	move.l #0x180, -(%a7)
	movea.l %a4, %a0
	move.w 0x4c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l 0x24(%a0), %a1
	move.l 0x4(%a1), -(%a7)
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w (%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l 0x40(%a0), -(%a7)
	jsr JT.DeCompressDyuv(%a5)
	lea.l 0x18(%a7), %a7
	bra.s L27732
L276c6:
	move.l #0x180, -(%a7)
	movea.l %a4, %a2
	move.w 0x4c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l 0x20(%a2), %a0
	move.l 0x4(%a0), -(%a7)
	lea.l 0xaa(%a2), %a2
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a3
	lea.l 0xa8(%a3), %a3
	move.w (%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l %a4, %a0
	move.l 0x40(%a0), -(%a7)
	jsr JT.DeCompressBWToDyuv(%a5)
	lea.l 0x18(%a7), %a7
	move.l #0x180, -(%a7)
	movea.l %a4, %a0
	move.w 0x4c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l 0x24(%a0), %a1
	move.l 0x4(%a1), -(%a7)
	move.w (%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w (%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l 0x40(%a0), -(%a7)
	jsr JT.DeCompressBWToDyuv(%a5)
	lea.l 0x18(%a7), %a7
L27732:
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CMovie..CloseMovie:			| 0x2773e
	link.w %a6, #0xfff8
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l G.3014(%a5), -(%a7)
	move.l %a2, -(%a7)
	jsr CMovie..StopMovie(%pc)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr CMemory..ReleaseMarkedMem(%pc)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr CMemory..ReleaseMarkedMem(%pc)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CMovie..DoCommand:			| 0x27772
	link.w %a6, #0xffec
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l %d4, %d0
	cmpi.l #0x117, %d0
	beq.s L277aa
	cmpi.l #0x116, %d0
	beq.s L277d8
	cmpi.l #0x101, %d0
	beq.s L277e6
	cmpi.l #0x102, %d0
	beq.w L27888
	bra.w L2788e
L277aa:
	move.l G.3014(%a5), -(%a7)
	move.l %a3, -(%a7)
	jsr CMovie..StopMovie(%pc)
	movea.l %a3, %a0
	tst.l 0xc(%a0)
	beq.w L2788e
	move.l #0x117, -(%a7)
	move.l 0xc(%a0), -(%a7)
	movea.l 0xc(%a0), %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
	bra.w L2788e
L277d8:
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CMovie..PlayMovie(%pc)
	bra.w L2788e
L277e6:
	move.l G.3014(%a5), -(%a7)
	move.l %a3, -(%a7)
	jsr CMovie..StopMovie(%pc)
	lea.l G.1c82(%a5), %a0
	move.l %a0, -0x4(%a6)
	moveq #0,%d0
	move.l %d0, %d6
L277fc:
	cmpi.l #0x78, %d6
	bge.s L2783e
	move.l %d6, %d3
	move.l %d3, %d0
	mulu.w #0x180, %d3
	swap %d0
	mulu.w #0x180, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a3, %a0
	movea.l 0x20(%a0), %a0
	add.l 0x4(%a0), %d3
	andi.l #0xffffff, %d3
	ori.l #0x40000000, %d3
	move.l %d6, %d0
	asl.l #0x2, %d0
	add.l -0x4(%a6), %d0
	movea.l %d0, %a0
	move.l %d3, (%a0)
	addq.l #0x1, %d6
	bra.s L277fc
L2783e:
	movea.l %a3, %a2
	move.l 0x18(%a2), -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	moveq #120,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x6e(%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	move.l 0x18(%a2), -(%a7)
	moveq #7,%d0
	move.l %d0, -(%a7)
	moveq #120,%d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	clr.l -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x6e(%a0), -(%a7)
	jsr JT.LctObj..WriteBlock(%a5)
	bra.s L2788e
L27888:
	move.l %a3, -(%a7)
	jsr CMovie..BuildMovieLcts(%pc)
L2788e:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMovie..DoIdle:			| 0x2789a
	link.w %a6, #0xffe8
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	tst.l 0x2c(%a0)
	bne.s L278b2
	jmp L27a84(%pc)
L278b2:
	movea.l %a3, %a0
	move.w 0x5e(%a0), %d0
	ext.l %d0
	andi.l #0x8000, %d0
	move.l #0x8000, %d1
	cmp.l %d1, %d0
	bne.s L278d4
	pea.l G.2fba(%a5)	| "CMovie: DoIdle() ss_play error"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L278d4:
	move.l %a3, -(%a7)
	jsr CMovie..IsMovieFinished(%pc)
	tst.l %d0
	bne.s L278e8
	move.l %a3, -(%a7)
	jsr CMovie..EorReceived(%pc)
	tst.l %d0
	beq.s L27904
L278e8:
	move.l #0x117, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a3, %a0
	movea.l (%a0), %a1
	movea.l 0x1c(%a1), %a1
	jsr (%a1)
	move.l %a3, -(%a7)
	jsr CMovie..GetFirstFrame(%pc)
	bra.w L27a84
L27904:
	move.l %a3, -(%a7)
	jsr CMovie..TriggerReceived(%pc)
	tst.l %d0
	beq.w L27a84
	movea.l %a3, %a2
	lea.l 0xb0(%a2), %a2
	move.w (%a2), %d3
	ext.l %d3
	move.l %d3, -(%a7)
	asl.l #0x2, %d3
	movea.l %a3, %a0
	moveq #64,%d0
	adda.l %d0, %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	move.l (%a0), -(%a7)
	move.l %a3, -(%a7)
	jsr CMovie..SetMoviePcl(%pc)
	movea.l %a3, %a0
	tst.w 0xae(%a0)
	beq.s L2798a
	move.l #0x180, -(%a7)
	move.w 0x4c(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w (%a2), %d3
	ext.l %d3
	move.l %d3, -0xc(%a6)
	asl.l #0x2, %d3
	moveq #32,%d0
	adda.l %d0, %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.l 0x4(%a0), -(%a7)
	movea.l %a3, %a0
	move.w 0xaa(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0xa8(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l -0xc(%a6), %d0
	asl.l #0x2, %d0
	moveq #64,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.DeCompressDyuv(%a5)
	lea.l 0x18(%a7), %a7
	bra.s L279de
L2798a:
	move.l #0x180, -(%a7)
	movea.l %a3, %a2
	move.w 0x4c(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0xb0(%a2), %d3
	ext.l %d3
	move.l %d3, -0x8(%a6)
	asl.l #0x2, %d3
	moveq #32,%d0
	adda.l %d0, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	movea.l (%a0), %a0
	move.l 0x4(%a0), -(%a7)
	movea.l %a3, %a0
	move.w 0xaa(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0xa8(%a0), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l -0x8(%a6), %d0
	asl.l #0x2, %d0
	moveq #64,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.DeCompressBWToDyuv(%a5)
	lea.l 0x18(%a7), %a7
L279de:
	movea.l %a3, %a0
	tst.l 0x38(%a0)
	beq.w L27a66
	move.l G.3014(%a5), -(%a7)
	move.l %a3, -(%a7)
	jsr CMovie..StopMovie(%pc)
	movea.l %a3, %a0
	moveq #76,%d0
	adda.l %d0, %a0
	lea.l -0x18(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	clr.w %d0
	move.w %d0, -0x16(%a6)
	movea.l %a3, %a0
	move.w 0x52(%a0), %d0
	sub.w 0x4e(%a0), %d0
	move.w %d0, -0x12(%a6)
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x18(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x18(%a6)
	move.w 0xb0(%a0), %d3
	move.w %d3, -0x4(%a6)
	tst.w %d3
	seq.b %d3
	neg.b %d3
	ext.w %d3
	ext.l %d3
	asl.l #0x2, %d3
	moveq #32,%d0
	adda.l %d0, %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	move.l (%a0), -(%a7)
	move.w -0x4(%a6), %d0
	move.w %d0, %d1
	ext.l %d1
	asl.l #0x2, %d1
	movea.l %a3, %a0
	moveq #32,%d0
	adda.l %d0, %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.l (%a0), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	bra.s L27a84
L27a66:
	move.l G.3010(%a5), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SwitchOneLct(%a5)
	movea.l %a3, %a2
	lea.l 0xb0(%a2), %a2
	move.w (%a2), %d0
	seq.b %d0
	neg.b %d0
	ext.w %d0
	ext.l %d0
	move.w %d0, (%a2)
L27a84:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CMovie..ResetMoviePcb:			| 0x27a90
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x5e(%a2)
	move.w #0x3ef, 0x60(%a2)
	moveq #1,%d0
	move.l %d0, 0x62(%a2)
	move.l %d4, 0x66(%a2)
	moveq #4,%d0
	move.w %d0, 0x6a(%a2)
	move.l 0x7c(%a2), %d0
	move.l %d0, 0x6c(%a2)
	move.l 0x7c(%a2), %d0
	move.l %d0, 0x70(%a2)
	move.l 0x7c(%a2), %d0
	move.l %d0, 0x74(%a2)
	moveq #0,%d0
	move.l %d0, %d5
L27ada:
	cmpi.l #0x3, %d5
	bge.w L27bec
	move.l %d5, %d3
	move.l %d3, %d0
	mulu.w #0x1c, %d3
	swap %d0
	mulu.w #0x1c, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a3, %a2
	add.l 0x78(%a2), %d3
	movea.l %d3, %a0
	clr.b (%a0)
	clr.w %d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x78(%a2), %d1
	movea.l %d1, %a0
	move.w %d0, 0x4(%a0)
	moveq #0,%d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x78(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, 0x6(%a0)
	moveq #0,%d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x78(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, 0x12(%a0)
	moveq #0,%d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x78(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, 0x18(%a0)
	moveq #0,%d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x78(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, 0xa(%a0)
	moveq #0,%d0
	move.l %d5, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x78(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, 0xe(%a0)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x78(%a2), %d0
	move.l %d5, %d1
	asl.l #0x2, %d1
	add.l 0x7c(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	addq.l #0x1, %d5
	bra.w L27ada
L27bec:
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMovie..SetMoviePcl:			| 0x27bf8
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x10(%a6), %d4
	move.l %d4, %d3
	move.l %d3, %d0
	mulu.w #0x1c, %d3
	swap %d0
	mulu.w #0x1c, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a3, %a2
	add.l 0x78(%a2), %d3
	movea.l %d3, %a0
	move.l %a4, 0xa(%a0)
	moveq #5,%d0
	move.l %d4, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x78(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, 0xe(%a0)
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x78(%a2), %d0
	movea.l %d0, %a0
	clr.b (%a0)
	moveq #0,%d0
	move.l %d4, %d1
	move.l %d1, %d2
	mulu.w #0x1c, %d1
	swap %d2
	mulu.w #0x1c, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	add.l 0x78(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, 0x18(%a0)
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x1c, %d0
	swap %d1
	mulu.w #0x1c, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	add.l 0x78(%a2), %d0
	move.l %d4, %d1
	asl.l #0x2, %d1
	add.l 0x7c(%a2), %d1
	movea.l %d1, %a0
	move.l %d0, (%a0)
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CMovie..IsMovieFinished:			| 0x27cba
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	tst.l 0x2c(%a0)
	bne.s L27cd2
	moveq #1,%d0
	bra.s L27d00
L27cd2:
	movea.l %a3, %a2
	move.w 0x5e(%a2), %d0
	ext.l %d0
	andi.l #0x100, %d0
	bne.s L27cfa
	move.l %a2, -(%a7)
	jsr CMovie..EorReceived(%pc)
	tst.l %d0
	beq.s L27cfe
	move.w 0x5e(%a2), %d0
	ext.l %d0
	andi.l #0xffff, %d0
	bne.s L27cfe
L27cfa:
	moveq #1,%d0
	bra.s L27d00
L27cfe:
	moveq #0,%d0
L27d00:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CMovie..EorReceived:			| 0x27d0c
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	move.b 0x5c(%a0), %d0
	ble.s L27d28
	movea.l %a2, %a0
	subq.b #0x1, 0x5c(%a0)
	moveq #1,%d0
	bra.s L27d2a
L27d28:
	moveq #0,%d0
L27d2a:
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CMovie..TriggerReceived:			| 0x27d34
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	move.b 0x5d(%a0), %d0
	ble.s L27d50
	movea.l %a2, %a0
	subq.b #0x1, 0x5d(%a0)
	moveq #1,%d0
	bra.s L27d52
L27d50:
	moveq #0,%d0
L27d52:
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CMovie..StopMovie:			| 0x27d5c
	link.w %a6, #0xfff8
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	movea.l %a3, %a0
	tst.l 0x2c(%a0)
	bne.s L27d78
	jmp L27e1e(%pc)
L27d78:
	move.l %a3, -(%a7)
	jsr CMovie..IsMovieFinished(%pc)
	tst.l %d0
	bne.s L27db6
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x62(%a0)
L27d8a:
	movea.l %a3, %a0
	move.w 0x5e(%a0), %d0
	ext.l %d0
	andi.l #0x100, %d0
	bne.s L27d9c
	bra.s L27d8a
L27d9c:
	movea.l %a3, %a0
	move.w 0x5e(%a0), %d0
	ext.l %d0
	andi.l #0x8000, %d0
	beq.s L27db6
	pea.l G.2f9a(%a5)	| "CMovie: StopMovie() ss_play error"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L27db6:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x2c(%a2)
	tst.w 0xb0(%a2)
	beq.s L27dd0
	move.l G.3010(%a5), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SwitchOneLct(%a5)
L27dd0:
	move.l #0x800080, -(%a7)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sc_atten(%a5)
	addq.w #0x8, %a7
	move.l G.3014(%a5), %d0
	beq.s L27e1e
	moveq #25,%d0
	move.l %d0, %d4
L27dea:
	cmpi.l #0x40, %d4
	bge.s L27e1e
	move.l %d4, -(%a7)
	movea.l G.022a(%a5), %a2
	move.b 0x44(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #98,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	moveq #2,%d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	addq.l #0x1, %d4
	bra.s L27dea
L27e1e:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMovie..PlayMovie:			| 0x27e2a
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr CMovie..StopMovie(%pc)
	move.l G.3014(%a5), %d0
	beq.s L27e80
	moveq #64,%d0
	move.l %d0, %d4
L27e4c:
	cmpi.l #0x19, %d4
	blt.s L27e80
	move.l %d4, -(%a7)
	movea.l G.022a(%a5), %a2
	move.b 0x44(%a2), %d0
	ext.w %d0
	ext.l %d0
	asl.l #0x2, %d0
	moveq #98,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l (%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	moveq #2,%d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	subq.l #0x1, %d4
	bra.s L27e4c
L27e80:
	clr.l -(%a7)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sc_atten(%a5)
	addq.w #0x8, %a7
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0xb0(%a2)
	clr.b 0x5c(%a2)
	clr.b 0x5d(%a2)
	move.l 0x10(%a2), -(%a7)
	move.l 0x14(%a2), -(%a7)
	move.w 0xac(%a2), %d0
	ext.l %d0
	add.l 0x96(%a2), %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	moveq #7,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CMovie..ResetMoviePcb(%pc)
	clr.l -(%a7)
	move.l 0x40(%a2), -(%a7)
	move.l %a2, -(%a7)
	jsr CMovie..SetMoviePcl(%pc)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l 0x44(%a2), -(%a7)
	move.l %a2, -(%a7)
	jsr CMovie..SetMoviePcl(%pc)
	clr.b 0x5c(%a2)
	clr.b 0x5d(%a2)
	move.l 0x10(%a2), -(%a7)
	moveq #94,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SS_Play(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L27efe
	bra.s L27f1a
L27efe:
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x2c(%a2)
	move.l %d3, %d0
	beq.s L27f12
	moveq #0,%d0
	move.l %d0, 0x38(%a2)
	bra.s L27f1a
L27f12:
	moveq #1,%d0
	movea.l %a3, %a0
	move.l %d0, 0x38(%a0)
L27f1a:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
