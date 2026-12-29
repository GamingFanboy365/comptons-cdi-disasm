CSound..ISound:			| 0x29392
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	moveq #0,%d0
	movea.l %a2, %a0
	move.l %d0, 0x4(%a0)
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSound..StartSound:			| 0x293ae
	link.w %a6, #0xfff4
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	movea.l %a3, %a2
	move.l %d5, 0x5c(%a2)
	moveq #0,%d0
	move.l %d0, 0x4(%a2)
	move.l 0x18(%a6), %d0
	bne.s L293dc
	jmp L29578(%pc)
L293dc:
	moveq #48,%d0
	move.l %d0, -(%a7)
	movea.l %a3, %a0
	moveq #12,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0x18(%a6), -(%a7)
	jsr OS9BlockMove(%pc)
	lea.l 0xc(%a7), %a7
	move.l %a4, %d0
	bne.s L293fc
	jmp L29578(%pc)
L293fc:
	movea.l %a3, %a2
	move.l %d4, 0x58(%a2)
	move.l G.0236(%a5), -(%a7)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_info(%a5)
	addq.w #0x8, %a7
	move.l %d0, 0x3c(%a2)
	move.l %a4, %d3
	movea.l 0x3c(%a2), %a0
	move.l %d3, 0xa(%a0)
	movea.l 0x3c(%a2), %a0
	move.l %a4, 0x12(%a0)
	movea.l 0x3c(%a2), %a0
	move.w #0x168, 0x1a(%a0)
	clr.w %d0
	movea.l 0x3c(%a2), %a0
	move.w %d0, 0x1c(%a0)
	movea.l 0x3c(%a2), %a0
	move.l #0xb400, 0xe(%a0)
	move.w 0x38(%a2), %d0
	movea.l 0x3c(%a2), %a0
	move.b %d0, 0x1e(%a0)
	moveq #0,%d0
	movea.l 0x3c(%a2), %a0
	move.l %d0, 0x16(%a0)
	move.l %d3, -0x4(%a6)
	move.l #0x2d00, %d7
	moveq #0,%d0
	move.l %d0, %d6
L2946a:
	move.l %d6, %d0
	cmp.l %d7, %d0
	bge.s L29480
	moveq #0,%d0
	movea.l -0x4(%a6), %a0
	addq.l #0x4, -0x4(%a6)
	move.l %d0, (%a0)
	addq.l #0x1, %d6
	bra.s L2946a
L29480:
	movea.l %a3, %a0
	move.w 0x34(%a0), %d0
	moveq #20,%d1
	cmp.w %d1, %d0
	ble.s L29494
	moveq #20,%d0
	move.l %d0, -0x8(%a6)
	bra.s L294a0
L29494:
	movea.l %a3, %a0
	move.w 0x34(%a0), %d0
	ext.l %d0
	move.l %d0, -0x8(%a6)
L294a0:
	movea.l %a3, %a2
	move.w 0x34(%a2), %d0
	ext.l %d0
	sub.l -0x8(%a6), %d0
	move.l %d0, 0x40(%a2)
	move.l 0x5c(%a2), -(%a7)
	move.l 0x58(%a2), -(%a7)
	move.w 0x36(%a2), %d0
	ext.l %d0
	add.l 0x22(%a2), %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..SetPos(%pc)
	move.l 0x5c(%a2), -(%a7)
	move.l %a4, -(%a7)
	move.l -0x8(%a6), -(%a7)
	move.l #0x900, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..Read(%pc)
	move.l 0x40(%a2), %d0
	moveq #20,%d1
	jsr JT.LDIVT(%a5)
	addq.l #0x3, %d0
	move.l %d0, 0x44(%a2)
	move.l 0x44(%a2), -(%a7)
	move.l #0x156, -(%a7)
	clr.l -(%a7)
	move.l G.0236(%a5), -(%a7)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sd_loop(%a5)
	lea.l 0x14(%a7), %a7
	clr.w %d0
	move.w %d0, G.2f32(%a5)
	clr.w %d0
	move.w %d0, G.2f34(%a5)
	move.w 0x34(%a2), %d0
	ext.l %d0
	move.l %d0, 0x64(%a2)
	movea.l 0x3c(%a2), %a0
	move.l 0xa(%a0), %d0
	move.l %d0, 0x4c(%a2)
	addi.l #0x5a00, %d0
	move.l %d0, 0x50(%a2)
	move.l 0x4c(%a2), %d0
	addi.l #0xb400, %d0
	move.l %d0, 0x54(%a2)
	pea.l G.2f34(%a5)
	move.l G.0236(%a5), -(%a7)
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_out(%a5)
	lea.l 0xc(%a7), %a7
	moveq #0,%d0
	move.l %d0, 0x44(%a2)
	moveq #2,%d0
	move.l %d0, 0x48(%a2)
	moveq #0,%d0
	move.l %d0, 0x60(%a2)
	moveq #1,%d0
	move.l %d0, 0x4(%a2)
L29578:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x14(%a7), %a7
	jmp (%a0)

CSound..DoIdle:			| 0x29586
	link.w %a6, #0xfff8
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	tst.l 0x4(%a0)
	bne.s L2959e
	jmp L29814(%pc)
L2959e:
	movea.l %a3, %a2
	tst.l 0x44(%a2)
	bne.w L29698
	movea.l 0x3c(%a2), %a0
	move.l 0x12(%a0), %d0
	move.l 0x50(%a2), %d1
	cmp.l %d1, %d0
	blt.w L29698
	tst.l 0x40(%a2)
	beq.w L29698
	movea.l %a3, %a0
	move.l 0x40(%a0), %d0
	moveq #10,%d1
	cmp.l %d1, %d0
	blt.s L295d4
	moveq #10,%d0
	move.l %d0, %d4
	bra.s L295dc
L295d4:
	movea.l %a3, %a0
	move.l 0x40(%a0), %d0
	move.l %d0, %d4
L295dc:
	movea.l %a3, %a0
	move.l %d4, %d3
	sub.l %d3, 0x40(%a0)
	tst.l %d3
	beq.s L2963a
	movea.l %a3, %a2
	move.l 0x5c(%a2), -(%a7)
	move.l 0x58(%a2), -(%a7)
	move.l 0x48(%a2), %d0
	move.l %d0, %d1
	mulu.w #0xa, %d0
	swap %d1
	mulu.w #0xa, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	move.l 0x22(%a2), %d1
	move.w 0x36(%a2), %d2
	ext.l %d2
	add.l %d2, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..SetPos(%pc)
	move.l 0x5c(%a2), -(%a7)
	move.l 0x4c(%a2), -(%a7)
	move.l %d4, -(%a7)
	move.l #0x900, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..Read(%pc)
L2963a:
	cmpi.l #0xa, %d4
	bge.s L29688
	move.l %d4, %d3
	move.l %d3, %d0
	mulu.w #0x900, %d3
	swap %d0
	mulu.w #0x900, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a3, %a0
	add.l 0x4c(%a0), %d3
	movea.l %d3, %a4
	moveq #10,%d0
	sub.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x900, %d0
	swap %d1
	mulu.w #0x900, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	asr.l #0x2, %d0
	move.l %d0, %d5
L29678:
	subq.l #0x1, %d5
	move.l %d5, %d0
	bmi.s L29688
	moveq #0,%d0
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l %d0, (%a0)
	bra.s L29678
L29688:
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x44(%a2)
	addq.l #0x1, 0x48(%a2)
	bra.w L29792
L29698:
	movea.l %a3, %a2
	move.l 0x44(%a2), %d0
	moveq #1,%d1
	cmp.l %d1, %d0
	bne.w L29792
	movea.l 0x3c(%a2), %a0
	move.l 0x12(%a0), %d0
	move.l 0x50(%a2), %d1
	cmp.l %d1, %d0
	bge.w L29792
	tst.l 0x40(%a2)
	beq.w L29792
	movea.l %a3, %a0
	move.l 0x40(%a0), %d0
	moveq #10,%d1
	cmp.l %d1, %d0
	blt.s L296d2
	moveq #10,%d0
	move.l %d0, %d4
	bra.s L296da
L296d2:
	movea.l %a3, %a0
	move.l 0x40(%a0), %d0
	move.l %d0, %d4
L296da:
	movea.l %a3, %a0
	move.l %d4, %d3
	sub.l %d3, 0x40(%a0)
	tst.l %d3
	beq.s L29738
	movea.l %a3, %a2
	move.l 0x5c(%a2), -(%a7)
	move.l 0x58(%a2), -(%a7)
	move.l 0x48(%a2), %d0
	move.l %d0, %d1
	mulu.w #0xa, %d0
	swap %d1
	mulu.w #0xa, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	move.l 0x22(%a2), %d1
	move.w 0x36(%a2), %d2
	ext.l %d2
	add.l %d2, %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..SetPos(%pc)
	move.l 0x5c(%a2), -(%a7)
	move.l 0x50(%a2), -(%a7)
	move.l %d4, -(%a7)
	move.l #0x900, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr CVirtualFile..Read(%pc)
L29738:
	cmpi.l #0xa, %d4
	bge.s L29786
	move.l %d4, %d3
	move.l %d3, %d0
	mulu.w #0x900, %d3
	swap %d0
	mulu.w #0x900, %d0
	swap %d0
	clr.w %d0
	add.l %d0, %d3
	movea.l %a3, %a0
	add.l 0x50(%a0), %d3
	movea.l %d3, %a4
	moveq #10,%d0
	sub.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x900, %d0
	swap %d1
	mulu.w #0x900, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	asr.l #0x2, %d0
	move.l %d0, %d5
L29776:
	subq.l #0x1, %d5
	move.l %d5, %d0
	bmi.s L29786
	moveq #0,%d0
	movea.l %a4, %a0
	addq.w #0x4, %a4
	move.l %d0, (%a0)
	bra.s L29776
L29786:
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x44(%a2)
	addq.l #0x1, 0x48(%a2)
L29792:
	movea.l %a3, %a2
	movea.l 0x3c(%a2), %a0
	move.l 0x12(%a0), %d0
	sub.l 0x4c(%a2), %d0
	move.l #0x900, %d1
	jsr JT.LDIVT(%a5)
	move.l %d0, -0x4(%a6)
	move.l 0x60(%a2), %d1
	cmp.l %d0, %d1
	bge.s L297cc
	movea.l %a3, %a2
	move.l -0x4(%a6), %d3
	sub.l 0x60(%a2), %d3
	sub.l %d3, 0x64(%a2)
	move.l -0x4(%a6), 0x60(%a2)
	bra.s L297f0
L297cc:
	movea.l %a3, %a0
	move.l 0x60(%a0), %d0
	cmp.l -0x4(%a6), %d0
	ble.s L297f0
	movea.l %a3, %a2
	moveq #20,%d0
	sub.l 0x60(%a2), %d0
	sub.l %d0, 0x64(%a2)
	move.l -0x4(%a6), %d3
	sub.l %d3, 0x64(%a2)
	move.l %d3, 0x60(%a2)
L297f0:
	movea.l %a3, %a2
	movea.l 0x3c(%a2), %a0
	tst.l 0x12(%a0)
	beq.s L2980e
	move.l 0x64(%a2), %d0
	ble.s L2980e
	move.w G.2f34(%a5), %d0
	ext.l %d0
	moveq #1,%d1
	and.l %d1, %d0
	beq.s L29814
L2980e:
	move.l %a3, -(%a7)
	jsr CSound..CloseSound(%pc)
L29814:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CSound..CloseSound:			| 0x29820
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a0
	tst.l 0x4(%a0)
	bne.s L29838
	jmp L298ce(%pc)
L29838:
	move.l G.0232(%a5), -(%a7)
	jsr JT.sm_off(%a5)
	addq.w #0x4, %a7
	movea.l %a3, %a0
	movea.l 0x3c(%a0), %a0
	move.b 0x1e(%a0), %d0
	ext.w %d0
	ext.l %d0
	moveq #17,%d1
	cmp.l %d1, %d0
	beq.s L29874
	moveq #16,%d1
	cmp.l %d1, %d0
	beq.s L2987a
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L2987a
	tst.l %d0
	beq.s L29880
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.s L29880
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L29886
	bra.s L2988a
L29874:
	moveq #2,%d0
	move.l %d0, %d4
	bra.s L2988a
L2987a:
	moveq #4,%d0
	move.l %d0, %d4
	bra.s L2988a
L29880:
	moveq #8,%d0
	move.l %d0, %d4
	bra.s L2988a
L29886:
	moveq #16,%d0
	move.l %d0, %d4
L2988a:
	jsr GetTicks(%pc)
	movea.l %d0, %a2
	move.l %d4, %d0
	move.l %d0, %d1
	mulu.w #0x64, %d0
	swap %d1
	mulu.w #0x64, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	moveq #75,%d1
	jsr JT.ULDIVT(%a5)
	move.l %d0, %d1
	move.l %a2, %d0
	add.l %d1, %d0
	move.l %d0, %d3
L298b2:
	jsr GetTicks(%pc)
	cmp.l %d3, %d0
	bcc.s L298c6
	moveq #2,%d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	bra.s L298b2
L298c6:
	moveq #0,%d0
	movea.l %a3, %a0
	move.l %d0, 0x4(%a0)
L298ce:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
