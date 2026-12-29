CVirtualFile..IVirtualFile:			| 0x2a27a
	link.w %a6, #0xfff8
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	moveq #0,%d0
	move.l %d0, %d4
L2a28e:
	cmpi.l #0x20, %d4
	bge.s L2a2de
	moveq #0,%d0
	move.l %d4, %d3
	move.l %d3, %d1
	mulu.w #0x24, %d3
	swap %d1
	mulu.w #0x24, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d3
	movea.l %a3, %a2
	moveq #10,%d1
	adda.l %d1, %a2
	add.l %a2, %d3
	movea.l %d3, %a0
	move.l %d0, 0x20(%a0)
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x24, %d0
	swap %d1
	mulu.w #0x24, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a0
	moveq #10,%d1
	adda.l %d1, %a0
	add.l %a0, %d0
	movea.l %d0, %a0
	clr.b (%a0)
	addq.l #0x1, %d4
	bra.s L2a28e
L2a2de:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x8(%a2)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.open(%a5)
	addq.w #0x8, %a7
	move.l %d0, 0x4(%a2)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L2a302
	moveq #-1,%d0
	jmp L2a38c(%pc)
L2a302:
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	move.l #0x800, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	moveq #0,%d0
	move.l %d0, %d4
L2a32c:
	cmpi.l #0x200, %d4
	bge.s L2a344
	moveq #0,%d0
	movea.l -0x4(%a6), %a0
	addq.l #0x4, -0x4(%a6)
	move.l %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L2a32c
L2a344:
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l #0x800, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l -0x8(%a6), -(%a7)
	movea.l %a3, %a2
	move.l 0x4(%a2), -(%a7)
	jsr RTRread(%pc)
	lea.l 0x18(%a7), %a7
	move.l #0x480, -(%a7)
	moveq #10,%d0
	adda.l %d0, %a2
	move.l %a2, -(%a7)
	move.l -0x8(%a6), -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
	moveq #0,%d0
L2a38c:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVirtualFile..Open:			| 0x2a398
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	moveq #0,%d0
	move.l %d0, %d5
L2a3ac:
	move.l %d5, %d3
	moveq #32,%d0
	cmp.l %d0, %d3
	bge.s L2a3e2
	move.l %d3, %d0
	mulu.w #0x24, %d3
	swap %d0
	mulu.w #0x24, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a2, %a0
	moveq #10,%d0
	adda.l %d0, %a0
	add.l %a0, %d3
	move.l %d3, -(%a7)
	move.l %a3, -(%a7)
	jsr stricmp(%pc)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L2a3de
	bra.s L2a3e2
L2a3de:
	addq.l #0x1, %d5
	bra.s L2a3ac
L2a3e2:
	cmpi.l #0x20, %d5
	bne.s L2a3f0
	moveq #-1,%d0
	move.l %d0, %d4
	bra.s L2a3f2
L2a3f0:
	move.l %d5, %d4
L2a3f2:
	move.l %d4, %d0
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CVirtualFile..SetPos:			| 0x2a400
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	cmpi.l #0xffffffff, %d5
	bne.s L2a424
	moveq #-1,%d0
	bra.s L2a460
L2a424:
	clr.l -(%a7)
	move.l %d5, %d0
	move.l %d0, %d1
	mulu.w #0x24, %d0
	swap %d1
	mulu.w #0x24, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	movea.l %a3, %a2
	moveq #10,%d1
	adda.l %d1, %a2
	add.l %a2, %d0
	movea.l %d0, %a0
	move.l 0x20(%a0), %d0
	add.l %d4, %d0
	add.l %d3, %d0
	moveq #11,%d1
	asl.l %d1, %d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	move.l 0x4(%a0), -(%a7)
	jsr JT.lseek(%a5)
	lea.l 0xc(%a7), %a7
L2a460:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CVirtualFile..Read:			| 0x2a46e
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	movea.l 0x18(%a6), %a3
	move.l 0x1c(%a6), %d6
	cmpi.l #0xffffffff, %d6
	bne.s L2a49a
	moveq #-1,%d0
	bra.s L2a4b4
L2a49a:
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %d4, -(%a7)
	move.l %d5, -(%a7)
	move.l %a3, -(%a7)
	movea.l %a2, %a0
	move.l 0x4(%a0), -(%a7)
	jsr RTRread(%pc)
	lea.l 0x18(%a7), %a7
L2a4b4:
	movem.l (%a7)+, %d3-%d6/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x18(%a7), %a7
	jmp (%a0)

CVirtualFile..SS_Play:			| 0x2a4c2
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	cmpi.l #0xffffffff, %d3
	bne.s L2a4e2
	moveq #-1,%d0
	bra.s L2a4f0
L2a4e2:
	move.l %a3, -(%a7)
	movea.l %a2, %a0
	move.l 0x4(%a0), -(%a7)
	jsr JT.ss_play(%a5)
	addq.w #0x8, %a7
L2a4f0:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)
