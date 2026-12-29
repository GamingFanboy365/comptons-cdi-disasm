CMapDataFile..IDataFile:			| 0x1d10a
	link.w %a6, #0xfff0
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l 0xc(%a6), %d4
	move.l #0x1000, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a4, %a0
	move.l %d0, 0xcc(%a0)
	tst.l %d0
	bne.s L1d13e
	pea.l G.3398(%a5)
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L1d13e:
	moveq #-1,%d0
	movea.l %a4, %a2
	move.l %d0, 0xe0(%a2)
	moveq #0,%d0
	move.l %d0, 0xe4(%a2)
	moveq #0,%d0
	move.l %d0, 0xe8(%a2)
	move.l %d4, 0x4(%a2)
	move.l 0xcc(%a2), -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CMapDataFile..ReadFrom(%pc)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L1d172
	moveq #-1,%d0
	jmp L1d276(%pc)
L1d172:
	move.l #0xc4, %d5
	move.l %d5, -(%a7)
	movea.l %a4, %a2
	addq.w #0x8, %a2
	move.l %a2, -(%a7)
	movea.l %a4, %a2
	lea.l 0xcc(%a2), %a2
	movea.l (%a2), %a0
	moveq #16,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	jsr JT.OS9BlockMove(%a5)
	lea.l 0xc(%a7), %a7
	move.l (%a2), %d3
	move.l %d3, -0x10(%a6)
	move.l %d3, -0x8(%a6)
	movea.l -0x8(%a6), %a0
	addq.w #0x4, %a0
	move.l %a0, -0xc(%a6)
	movea.l %d3, %a1
	move.l (%a1), %d0
	moveq #11,%d1
	asl.l %d1, %d0
	movea.l %a4, %a1
	move.l %d0, 0xdc(%a1)
	move.l (%a0), %d0
	moveq #11,%d1
	asl.l %d1, %d0
	move.l %d0, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a4, %a0
	move.l %d0, 0xd4(%a0)
	tst.l %d0
	bne.s L1d1e0
	pea.l G.3396(%a5)	| "No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L1d1e0:
	movea.l %a4, %a2
	move.l 0xd4(%a2), -(%a7)
	movea.l -0x10(%a6), %a0
	move.l (%a0), -(%a7)
	movea.l -0xc(%a6), %a0
	move.l (%a0), -(%a7)
	move.l %a2, -(%a7)
	jsr CMapDataFile..ReadFrom(%pc)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L1d208
	pea.l G.3396(%a5)	| "No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L1d208:
	movea.l %a4, %a2
	movea.l 0xcc(%a2), %a3
	move.l %a3, -0x4(%a6)
	addq.w #0x8, %a3
	move.l %a3, -0x10(%a6)
	movea.l -0x4(%a6), %a0
	moveq #12,%d0
	adda.l %d0, %a0
	move.l %a0, -0xc(%a6)
	move.l (%a3), %d0
	moveq #11,%d1
	asl.l %d1, %d0
	move.l %d0, 0xd8(%a2)
	move.l (%a0), %d0
	moveq #11,%d1
	asl.l %d1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, 0xd0(%a2)
	tst.l %d0
	bne.s L1d252
	pea.l G.3396(%a5)	| "No mem"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L1d252:
	movea.l %a4, %a2
	move.l 0xd0(%a2), -(%a7)
	movea.l -0x10(%a6), %a0
	move.l (%a0), -(%a7)
	movea.l -0xc(%a6), %a0
	move.l (%a0), -(%a7)
	move.l %a2, -(%a7)
	jsr CMapDataFile..ReadFrom(%pc)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L1d274
	moveq #-1,%d0
	bra.s L1d276
L1d274:
	moveq #0,%d0
L1d276:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CMapDataFile..ReadFrom:			| 0x1d282
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	movea.l 0x14(%a6), %a4
	movea.l %a3, %a2
	move.l 0x4(%a2), -(%a7)
	move.l %d4, -(%a7)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	move.l 0x3b6(%a0), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	move.l 0x4(%a2), -(%a7)
	move.l %a4, -(%a7)
	move.l %d3, -(%a7)
	move.l #0x800, -(%a7)
	clr.l -(%a7)
	movea.l G.34c4(%a5), %a0
	move.l 0x3b6(%a0), -(%a7)
	jsr JT.CVirtualFile..Read(%a5)
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CMapDataFile..Get:			| 0x1d2da
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	movea.l %a3, %a2
	move.l 0xe0(%a2), %d0
	bmi.s L1d312
	move.l 0xe8(%a2), %d0
	cmp.l %d4, %d0
	bcs.s L1d312
	move.l 0xe4(%a2), %d0
	cmp.l %d4, %d0
	bhi.s L1d312
	move.l %d4, %d0
	add.l %d3, %d0
	move.l 0xe8(%a2), %d1
	cmp.l %d1, %d0
	bls.s L1d356
L1d312:
	move.l %d4, %d0
	move.l #0x800, %d1
	jsr JT.LDIVT(%a5)
	movea.l %a3, %a2
	move.l %d0, 0xe0(%a2)
	move.l 0xcc(%a2), -(%a7)
	move.l %d0, -(%a7)
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr CMapDataFile..ReadFrom(%pc)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L1d33e
	moveq #0,%d0
	bra.s L1d362
L1d33e:
	movea.l %a3, %a2
	move.l 0xe0(%a2), %d0
	moveq #11,%d1
	asl.l %d1, %d0
	move.l %d0, 0xe4(%a2)
	addi.l #0x1000, %d0
	move.l %d0, 0xe8(%a2)
L1d356:
	move.l %d4, %d0
	movea.l %a3, %a2
	sub.l 0xe4(%a2), %d0
	add.l 0xcc(%a2), %d0
L1d362:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)
