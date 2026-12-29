CGrafport..Create:			| 0x27fd2
	link.w %a6, #0x0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.l 0x18(%a6), %d4
	move.l 0x1c(%a6), %d5
	move.l 0x20(%a6), %d6
	movea.l %a3, %a2
	move.w %d6, 0xc(%a2)
	move.w %d5, 0xe(%a2)
	move.b 0x17(%a6), 0x1b(%a2)
	move.b 0x13(%a6), 0x1c(%a2)
	move.l 0x10(%a6), %d0
	moveq #8,%d1
	cmp.l %d1, %d0
	beq.s L2802e
	moveq #5,%d1
	cmp.l %d1, %d0
	beq.s L2802e
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L2802e
	moveq #7,%d1
	cmp.l %d1, %d0
	beq.s L2802e
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L28038
	moveq #6,%d1
	cmp.l %d1, %d0
	beq.s L28038
	bra.s L28042
L2802e:
	movea.l %a3, %a0
	move.b #0x8, 0x1a(%a0)
	bra.s L28048
L28038:
	movea.l %a3, %a0
	move.b #0x4, 0x1a(%a0)
	bra.s L28048
L28042:
	moveq #-1,%d0
	jmp L2811a(%pc)
L28048:
	movea.l %a3, %a2
	move.b 0x1a(%a2), %d0
	ext.w %d0
	ext.l %d0
	move.l %d6, %d1
	jsr JT.ULMULT(%a5)
	asr.l #0x3, %d0
	move.w %d0, 0x10(%a2)
	move.w 0x10(%a2), %d0
	ext.l %d0
	move.l %d5, %d1
	jsr JT.ULMULT(%a5)
	move.l %d4, %d3
	cmp.l %d3, %d0
	ble.s L2807e
	move.w 0x10(%a2), %d0
	ext.l %d0
	move.l %d5, %d1
	jsr JT.ULMULT(%a5)
	bra.s L28080
L2807e:
	move.l %d3, %d0
L28080:
	move.l %d0, 0x8(%a2)
	move.l 0x8(%a2), %d0
	move.l #0x914, %d1
	jsr JT.LMODT(%a5)
	tst.l %d0
	beq.s L280bc
	move.l 0x8(%a2), %d0
	move.l #0x914, %d1
	jsr JT.LDIVT(%a5)
	addq.l #0x1, %d0
	move.l %d0, %d1
	mulu.w #0x914, %d0
	swap %d1
	mulu.w #0x914, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	move.l %d0, 0x8(%a2)
L280bc:
	clr.w %d0
	movea.l %a3, %a2
	move.w %d0, 0x12(%a2)
	clr.w %d0
	move.w %d0, 0x14(%a2)
	move.w %d6, 0x16(%a2)
	move.w %d5, 0x18(%a2)
	move.b 0x1b(%a2), %d0
	moveq #-1,%d1
	cmp.b %d1, %d0
	bne.s L280e2
	moveq #0,%d0
	move.l %d0, %d7
	bra.s L280fa
L280e2:
	movea.l %a3, %a0
	tst.b 0x1b(%a0)
	bne.s L280f2
	move.l #0x80, %d0
	bra.s L280f8
L280f2:
	move.l #0x81, %d0
L280f8:
	move.l %d0, %d7
L280fa:
	move.l %a4, %d0
	beq.s L28106
	movea.l %a3, %a0
	move.l %a4, 0x4(%a0)
	bra.s L28118
L28106:
	move.l %d7, -(%a7)
	movea.l %a3, %a2
	move.l 0x8(%a2), -(%a7)
	jsr JT.srqcmem(%a5)
	addq.w #0x8, %a7
	move.l %d0, 0x4(%a2)
L28118:
	moveq #0,%d0
L2811a:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x1c(%a7), %a7
	jmp (%a0)

CGrafport..Dispose:			| 0x28128
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	tst.l 0x4(%a2)
	beq.s L2814a
	move.l 0x4(%a2), -(%a7)
	move.l 0x8(%a2), -(%a7)
	jsr JT._srtmem(%a5)
	addq.w #0x8, %a7
L2814a:
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CGrafport..SetClip:			| 0x28156
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l 0xc(%a6), %a2
	move.w (%a2), %d0
	move.w 0x4(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L28186
	movea.l 0xc(%a6), %a2
	move.w (%a2), %d0
	movea.l %a4, %a3
	move.w %d0, 0x12(%a3)
	move.w 0x4(%a2), %d0
	move.w %d0, 0x16(%a3)
	bra.s L2819a
L28186:
	movea.l 0xc(%a6), %a2
	move.w 0x4(%a2), %d0
	movea.l %a4, %a3
	move.w %d0, 0x12(%a3)
	move.w (%a2), %d0
	move.w %d0, 0x16(%a3)
L2819a:
	movea.l 0xc(%a6), %a2
	move.w 0x2(%a2), %d0
	move.w 0x6(%a2), %d1
	cmp.w %d1, %d0
	bgt.s L281c2
	movea.l 0xc(%a6), %a2
	move.w 0x2(%a2), %d0
	movea.l %a4, %a3
	move.w %d0, 0x14(%a3)
	move.w 0x6(%a2), %d0
	move.w %d0, 0x18(%a3)
	bra.s L281d8
L281c2:
	movea.l 0xc(%a6), %a2
	move.w 0x6(%a2), %d0
	movea.l %a4, %a3
	move.w %d0, 0x14(%a3)
	move.w 0x2(%a2), %d0
	move.w %d0, 0x18(%a3)
L281d8:
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
