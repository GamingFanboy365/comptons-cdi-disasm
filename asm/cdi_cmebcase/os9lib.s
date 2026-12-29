movstr:			| 0x0373c
	movem.l %a3-%a4, -(%a7)
	movea.l 0x10(%a7), %a4
	movea.l 0xc(%a7), %a3
L03748:
	move.b (%a4)+, (%a3)+
	bne.s L03748
	move.b #0x20, -0x1(%a3)
	move.l %a3, %d0
	movem.l (%a7)+, %a3-%a4
	rts

bytcpy:			| 0x0375a
	movem.l %d7/%a3-%a4, -(%a7)
	move.w 0x1a(%a7), %d7
	movea.l 0x14(%a7), %a4
	movea.l 0x10(%a7), %a3
	bra.s L0376e
L0376c:
	move.b (%a4)+, (%a3)+
L0376e:
	subq.w #0x1, %d7
	bge.s L0376c
	move.l %a3, %d0
	movem.l (%a7)+, %d7/%a3-%a4
	rts

os9exec:			| 0x0377a
	link.w %a6, #0xffec
	movem.l %d4-%d7/%a3-%a4, -(%a7)
	clr.w %d6
	clr.w -0xa(%a6)
	clr.w %d5
	moveq #0,%d0
	moveq #0,%d0
	move.l %d0, %d4
	move.l %d4, %d7
	move.l %d7, -0x14(%a6)
	movea.l 0x10(%a6), %a0
	move.l (%a0), -(%a7)
	jsr strlen(%pc)
	addq.l #0x1, %d0
	move.l %d0, -0x10(%a6)
	moveq #1,%d0
	and.l -0x10(%a6), %d0
	move.w %d0, -0xc(%a6)
	movea.l 0x10(%a6), %a3
	addq.l #0x4, %a3
	addq.l #0x4, %a7
	bra.s L037ca
L037ba:
	move.l (%a3), -(%a7)
	jsr strlen(%pc)
	add.l %d0, %d7
	addq.l #0x4, %a7
	adda.w #0x4, %a3
	addq.w #0x1, %d5
L037ca:
	tst.l (%a3)
	bne.s L037ba
	movea.l 0x14(%a6), %a3
	bra.s L037e6
L037d4:
	move.l (%a3), -(%a7)
	jsr strlen(%pc)
	add.l %d0, %d4
	addq.l #0x4, %a7
	adda.w #0x4, %a3
	addq.w #0x1, -0xa(%a6)
L037e6:
	tst.l (%a3)
	bne.s L037d4
	moveq #0,%d0
	move.w %d5, %d0
	addq.l #0x1, %d0
	add.l %d0, %d7
	moveq #0,%d0
	move.w -0xa(%a6), %d0
	add.l %d0, %d4
	addq.w #0x1, %d5
	move.l %d7, %d0
	add.l %d4, %d0
	btst.b #0x0, %d0
	beq.s L03808
	addq.w #0x1, %d6
L03808:
	move.l %d7, %d0
	add.l %d4, %d0
	moveq #0,%d1
	move.w %d6, %d1
	add.l %d0, %d1
	addq.l #0x6, %d1
	move.l -0x10(%a6), %d0
	add.l %d1, %d0
	moveq #0,%d1
	move.w -0xc(%a6), %d1
	add.l %d0, %d1
	addq.l #0x2, %d1
	moveq #0,%d0
	move.w %d5, %d0
	asl.l #0x2, %d0
	add.l %d1, %d0
	moveq #0,%d1
	move.w -0xa(%a6), %d1
	asl.l #0x2, %d1
	add.l %d0, %d1
	addq.l #0x8, %d1
	move.l %d1, -0x14(%a6)
	pea.l G.49aa(%a5)
	move.l -0x14(%a6), -(%a7)
	jsr __srqmem(%pc)
	move.l %d0, -0x4(%a6)
	movea.l %d0, %a4
	cmpa.l #0xffffffff, %a4
	addq.l #0x8, %a7
	bne.s L0385e
	moveq #-1,%d0
	bra.w L03a54
L0385e:
	movea.l 0x10(%a6), %a3
	addq.l #0x4, %a3
	bra.s L03876
L03866:
	move.l (%a3), -(%a7)
	move.l %a4, -(%a7)
	jsr movstr(%pc)
	movea.l %d0, %a4
	addq.l #0x8, %a7
	adda.w #0x4, %a3
L03876:
	tst.l (%a3)
	bne.s L03866
	cmpi.w #0x1, %d5
	bls.s L03884
	clr.b -0x1(%a4)
L03884:
	move.b #0xd, (%a4)+
	tst.w %d6
	beq.s L0388e
	clr.b (%a4)+
L0388e:
	movea.l 0x14(%a6), %a3
	bra.s L038a4
L03894:
	move.l (%a3), -(%a7)
	move.l %a4, -(%a7)
	jsr movstr(%pc)
	movea.l %d0, %a4
	addq.l #0x8, %a7
	adda.w #0x4, %a3
L038a4:
	tst.l (%a3)
	bne.s L03894
	clr.b -0x1(%a4)
	move.l #0xfc01, -0x8(%a6)
	moveq #2,%d0
	move.l %d0, -(%a7)
	lea.l -0x8(%a6), %a0
	addq.l #0x2, %a0
	move.l %a0, -(%a7)
	move.l %a4, -(%a7)
	jsr movstr(%pc)
	movea.l %d0, %a4
	subq.l #0x1, %a4
	move.l %d7, %d0
	add.l %d4, %d0
	moveq #0,%d1
	move.w %d6, %d1
	add.l %d0, %d1
	addq.l #0x6, %d1
	move.l %d1, -0x8(%a6)
	moveq #4,%d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	move.l %a4, -(%a7)
	jsr bytcpy(%pc)
	movea.l %d0, %a4
	movea.l 0x10(%a6), %a0
	move.l (%a0), -(%a7)
	move.l %a4, -(%a7)
	jsr movstr(%pc)
	movea.l %d0, %a4
	clr.b -0x1(%a4)
	tst.w -0xc(%a6)
	lea.l 0x20(%a7), %a7
	beq.s L03908
	clr.b (%a4)+
L03908:
	clr.b (%a4)+
	move.b #0xd, (%a4)+
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
	moveq #4,%d1
	move.l %d1, -(%a7)
	pea.l -0x8(%a6)
	move.l %a4, -(%a7)
	jsr bytcpy(%pc)
	movea.l %d0, %a4
	movea.l 0x10(%a6), %a3
	addq.l #0x4, %a3
	lea.l 0xc(%a7), %a7
	bra.s L03954
L03930:
	moveq #4,%d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	move.l %a4, -(%a7)
	jsr bytcpy(%pc)
	movea.l %d0, %a4
	move.l (%a3), -(%a7)
	jsr strlen(%pc)
	addq.l #0x1, %d0
	add.l %d0, -0x8(%a6)
	lea.l 0x10(%a7), %a7
	adda.w #0x4, %a3
L03954:
	tst.l (%a3)
	bne.s L03930
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
	moveq #4,%d1
	move.l %d1, -(%a7)
	pea.l -0x8(%a6)
	move.l %a4, -(%a7)
	jsr bytcpy(%pc)
	movea.l %d0, %a4
	moveq #0,%d0
	move.w %d6, %d0
	add.l %d7, %d0
	move.l %d0, -0x8(%a6)
	movea.l 0x14(%a6), %a3
	lea.l 0xc(%a7), %a7
	bra.s L039a6
L03982:
	moveq #4,%d0
	move.l %d0, -(%a7)
	pea.l -0x8(%a6)
	move.l %a4, -(%a7)
	jsr bytcpy(%pc)
	movea.l %d0, %a4
	move.l (%a3), -(%a7)
	jsr strlen(%pc)
	addq.l #0x1, %d0
	add.l %d0, -0x8(%a6)
	lea.l 0x10(%a7), %a7
	adda.w #0x4, %a3
L039a6:
	tst.l (%a3)
	bne.s L03982
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
	moveq #4,%d1
	move.l %d1, -(%a7)
	pea.l -0x8(%a6)
	move.l %a4, -(%a7)
	jsr bytcpy(%pc)
	movea.l %d0, %a4
	moveq #0,%d0
	movea.l %d0, %a4
	clr.w %d6
	lea.l 0xc(%a7), %a7
L039ca:
	move.w 0x22(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w 0x1e(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l 0x18(%a6), -(%a7)
	moveq #0,%d0
	move.l %d0, -(%a7)
	move.l %d0, -(%a7)
	move.l -0x4(%a6), -(%a7)
	move.l -0x14(%a6), -(%a7)
	move.l 0xc(%a6), -(%a7)
	movea.l 0x8(%a6), %a0
	jsr (%a0)
	move.l %d0, -0x8(%a6)
	moveq #-1,%d1
	cmp.l %d0, %d1
	lea.l 0x20(%a7), %a7
	bne.s L03a36
	cmpi.l #0xd8, G.49c8(%a5)
	bne.s L03a36
	move.w %d6, %d0
	addq.w #0x1, %d6
	tst.w %d0
	bne.s L03a36
	moveq #0,%d0
	move.l %d0, -(%a7)
	move.l %d0, -(%a7)
	move.l 0xc(%a6), -(%a7)
	jsr modloadp(%pc)
	movea.l %d0, %a4
	cmpa.l #0xffffffff, %a4
	lea.l 0xc(%a7), %a7
	bne.s L039ca
	moveq #0,%d0
	movea.l %d0, %a4
L03a36:
	move.l %a4, %d0
	beq.s L03a42
	move.l %a4, -(%a7)
	jsr munlink(%pc)
	addq.l #0x4, %a7
L03a42:
	move.l -0x4(%a6), -(%a7)
	move.l G.49aa(%a5), -(%a7)
	jsr __srtmem(%pc)
	move.l -0x8(%a6), %d0
	addq.l #0x8, %a7
L03a54:
	movem.l -0x2c(%a6), %d4-%d7/%a3-%a4
	unlk %a6
	rts

modloadp:			| 0x03a5e
	link.w %a6, #0xfef8
	movem.l %d5-%d7/%a3-%a4, -(%a7)
	move.w 0xe(%a6), %d5
	movea.l 0x10(%a6), %a4
	moveq #0,%d6
	move.l %a4, %d0
	bne.s L03a78
	lea.l -0x108(%a6), %a4
L03a78:
	ext.l %d5
	move.l %d5, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr modload(%pc)
	move.l %d0, -0x4(%a6)
	moveq #-1,%d1
	cmp.l %d0, %d1
	addq.l #0x8, %a7
	bne.w L03b50
	cmpi.l #0xd8, G.49c8(%a5)
	bne.w L03b4c
	movea.l 0x8(%a6), %a0
	moveq #47,%d0
	cmp.b (%a0), %d0
	beq.w L03b4c
	pea.l G.49a6(%a5)	| "PATH"
	jsr getenv(%pc)
	movea.l %d0, %a3
	move.l %a3, %d0
	addq.l #0x4, %a7
	beq.w L03b4c
L03abc:
	moveq #58,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr index(%pc)
	move.l %d0, -0x8(%a6)
	addq.l #0x8, %a7
	beq.s L03ada
	move.l -0x8(%a6), %d7
	addq.l #0x1, -0x8(%a6)
	sub.l %a3, %d7
	bra.s L03ae4
L03ada:
	move.l %a3, -(%a7)
	jsr strlen(%pc)
	move.l %d0, %d7
	addq.l #0x4, %a7
L03ae4:
	move.l %d7, -(%a7)
	move.l %a3, -(%a7)
	move.l %a4, -(%a7)
	jsr strncpy(%pc)
	move.l %d7, %d0
	addq.l #0x1, %d7
	move.b #0x2f, (%a4, %d0.l)
	clr.b (%a4, %d7.l)
	move.l 0x8(%a6), -(%a7)
	move.l %a4, -(%a7)
	jsr strcat(%pc)
	ext.l %d5
	move.l %d5, -(%a7)
	move.l %a4, -(%a7)
	jsr modload(%pc)
	move.l %d0, -0x4(%a6)
	moveq #-1,%d1
	cmp.l %d0, %d1
	lea.l 0x1c(%a7), %a7
	beq.s L03b22
	addq.l #0x1, %d6
	bra.s L03b40
L03b22:
	cmpi.l #0xd8, G.49c8(%a5)
	beq.s L03b32
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
L03b32:
	movea.l -0x8(%a6), %a3
	move.l %a3, %d0
	beq.s L03b40
	tst.l %d6
	beq.w L03abc
L03b40:
	move.l %a3, %d0
	bne.s L03b5c
	tst.l %d6
	bne.s L03b5c
	clr.b (%a4)
	bra.s L03b5c
L03b4c:
	clr.b (%a4)
	bra.s L03b5c
L03b50:
	move.l 0x8(%a6), -(%a7)
	move.l %a4, -(%a7)
	jsr strcpy(%pc)
	addq.l #0x8, %a7
L03b5c:
	move.l -0x4(%a6), %d0
	movem.l -0x11c(%a6), %d5-%d7/%a3-%a4
	unlk %a6
	rts

matchit:			| 0x03b6a
	movem.l %a3-%a4, -(%a7)
	movea.l 0xc(%a7), %a4
	movea.l 0x10(%a7), %a3
	bra.s L03b82
L03b78:
	moveq #61,%d0
	cmp.b (%a4)+, %d0
	bne.s L03b82
	move.l %a3, %d0
	bra.s L03b9e
L03b82:
	move.b (%a4), %d0
	cmp.b (%a3)+, %d0
	beq.s L03b78
	tst.b (%a4)
	bne.s L03b9c
	move.l %a3, %d0
	subq.l #0x1, %d0
	movea.l %d0, %a0
	moveq #61,%d0
	cmp.b (%a0), %d0
	bne.s L03b9c
	move.l %a3, %d0
	bra.s L03b9e
L03b9c:
	moveq #0,%d0
L03b9e:
	movem.l (%a7)+, %a3-%a4
	rts

getenv:			| 0x03ba4
	link.w %a6, #0x0
	movem.l %a3-%a4, -(%a7)
	movea.l G.49b8(%a5), %a3
	bra.s L03bc8
L03bb2:
	move.l (%a3)+, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr matchit(%pc)
	movea.l %d0, %a4
	move.l %a4, %d0
	addq.l #0x8, %a7
	beq.s L03bc8
	move.l %a4, %d0
	bra.s L03bce
L03bc8:
	tst.l (%a3)
	bne.s L03bb2
	moveq #0,%d0
L03bce:
	movem.l -0x8(%a6), %a3-%a4
	unlk %a6
	rts

_tidyup:			| 0x03bd8
	move.l %a3, -(%a7)
	lea.l G.49a0(%a5), %a3
	bra.s L03bec
L03be0:
	move.l %a3, -(%a7)
	jsr fclose(%pc)
	addq.l #0x4, %a7
	adda.w #0x1c, %a3
L03bec:
	lea.l G.49a0(%a5), %a0
	adda.l #0x380, %a0
	cmpa.l %a3, %a0
	bhi.s L03be0
	movea.l (%a7)+, %a3
	rts

fclose:			| 0x03bfe
	movem.l %d7/%a3, -(%a7)
	movea.l 0xc(%a7), %a3
	moveq #0,%d7
	move.l %a3, %d0
	beq.s L03c86
	move.w 0xc(%a3), %d0
	ext.l %d0
	move.l #0x8000, %d1
	and.l %d0, %d1
	beq.s L03c3e
	moveq #2,%d0
	and.w 0xc(%a3), %d0
	beq.s L03c2e
	move.l %a3, -(%a7)
	jsr fflush(%pc)
	move.l %d0, %d7
	addq.l #0x4, %a7
L03c2e:
	move.w 0xe(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr close(%pc)
	addq.l #0x4, %a7
	bra.s L03c52
L03c3e:
	tst.w 0xc(%a3)
	beq.s L03c52
	move.w 0xe(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr close(%pc)
	addq.l #0x4, %a7
L03c52:
	move.w #0x200, %d0
	and.w 0xc(%a3), %d0
	beq.s L03c66
	move.l 0x4(%a3), -(%a7)
	jsr free(%pc)
	addq.l #0x4, %a7
L03c66:
	moveq #0,%d0
	move.l %d0, 0x8(%a3)
	move.l %d0, (%a3)
	move.l %d0, 0x4(%a3)
	clr.w 0xc(%a3)
	clr.w 0x12(%a3)
	move.l %d0, 0x18(%a3)
	move.l %d0, 0x14(%a3)
	move.l %d7, %d0
	bra.s L03c88
L03c86:
	moveq #-1,%d0
L03c88:
	movem.l (%a7)+, %d7/%a3
	rts

fflush:			| 0x03c8e
	move.l %a3, -(%a7)
	movea.l 0x8(%a7), %a3
	move.l %a3, %d0
	beq.s L03ca4
	moveq #34,%d0
	and.w 0xc(%a3), %d0
	cmpi.w #0x2, %d0
	beq.s L03ca8
L03ca4:
	moveq #-1,%d0
	bra.s L03cc8
L03ca8:
	move.w 0xc(%a3), %d0
	ext.l %d0
	move.l #0x8000, %d1
	and.l %d0, %d1
	bne.s L03cc0
	move.l %a3, -(%a7)
	jsr _setbase(%pc)
	addq.l #0x4, %a7
L03cc0:
	move.l %a3, -(%a7)
	jsr _flsbuf(%pc)
	addq.l #0x4, %a7
L03cc8:
	movea.l (%a7)+, %a3
	rts

_flsbuf:			| 0x03ccc
	movem.l %d6-%d7/%a3, -(%a7)
	movea.l 0x10(%a7), %a3
	move.w #0x100, %d0
	and.w 0xc(%a3), %d0
	bne.s L03d04
	move.l (%a3), %d0
	cmp.l 0x8(%a3), %d0
	beq.s L03d04
	moveq #0,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr ftell(%pc)
	addq.l #0x4, %a7
	move.l %d0, -(%a7)
	move.w 0xe(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr lseek(%pc)
	lea.l 0xc(%a7), %a7
L03d04:
	move.l (%a3), %d7
	sub.l 0x4(%a3), %d7
	tst.l %d7
	beq.s L03d52
	move.w #0x100, %d0
	and.w 0xc(%a3), %d0
	beq.s L03d52
	move.l 0x4(%a3), (%a3)
	bra.s L03d4e
L03d1e:
	move.l %d7, -(%a7)
	move.l (%a3), -(%a7)
	move.w 0xe(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	movea.l 0x18(%a3), %a0
	jsr (%a0)
	move.l %d0, %d6
	moveq #-1,%d0
	cmp.l %d6, %d0
	lea.l 0xc(%a7), %a7
	bne.s L03d4a
	ori.w #0x20, 0xc(%a3)
	move.l 0x4(%a3), (%a3)
	moveq #-1,%d0
	bra.s L03d6c
L03d4a:
	sub.l %d6, %d7
	add.l %d6, (%a3)
L03d4e:
	tst.l %d7
	bgt.s L03d1e
L03d52:
	ori.w #0x100, 0xc(%a3)
	move.l 0x4(%a3), (%a3)
	move.w 0x12(%a3), %d0
	ext.l %d0
	add.l 0x4(%a3), %d0
	move.l %d0, 0x8(%a3)
	moveq #0,%d0
L03d6c:
	movem.l (%a7)+, %d6-%d7/%a3
	rts

ftell:			| 0x03d72
	move.l %a3, -(%a7)
	movea.l 0x8(%a7), %a3
	move.l %a3, %d0
	beq.s L03d84
	moveq #3,%d0
	and.w 0xc(%a3), %d0
	bne.s L03d88
L03d84:
	moveq #-1,%d0
	bra.s L03dda
L03d88:
	move.w 0xc(%a3), %d0
	ext.l %d0
	move.l #0x8000, %d1
	and.l %d0, %d1
	bne.s L03da0
	move.l %a3, -(%a7)
	jsr _setbase(%pc)
	addq.l #0x4, %a7
L03da0:
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #0,%d1
	move.l %d1, -(%a7)
	move.w 0xe(%a3), %d2
	ext.l %d2
	move.l %d2, -(%a7)
	jsr lseek(%pc)
	move.w 0xc(%a3), %d1
	ext.l %d1
	move.l #0x100, %d2
	and.l %d1, %d2
	lea.l 0xc(%a7), %a7
	beq.s L03dce
	move.l 0x4(%a3), %d1
	bra.s L03dd2
L03dce:
	move.l 0x8(%a3), %d1
L03dd2:
	move.l (%a3), %d2
	sub.l %d1, %d2
	add.l %d0, %d2
	move.l %d2, %d0
L03dda:
	movea.l (%a7)+, %a3
	rts

toupper:			| 0x03dde
	move.l %d7, -(%a7)
	move.l 0x8(%a7), %d7
	lea.l G.4620(%a5), %a0
	move.b (%a0, %d7.w), %d0
	ext.w %d0
	ext.l %d0
	moveq #4,%d1
	and.l %d0, %d1
	beq.s L03e00
	move.l #0xdf, %d0
	and.l %d7, %d0
	bra.s L03e02
L03e00:
	move.l %d7, %d0
L03e02:
	move.l (%a7)+, %d7
	rts

_setbase:			| 0x03e06
	link.w %a6, #0xff80
	move.l %a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.w #0xc0, %d0
	and.w 0xc(%a3), %d0
	bne.s L03e48
	pea.l -0x80(%a6)
	move.w 0xe(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	moveq #0,%d0
	move.l %d0, -(%a7)
	jsr getstat(%pc)
	moveq #1,%d0
	cmp.b -0x80(%a6), %d0
	lea.l 0xc(%a7), %a7
	bne.s L03e42
	ori.w #0x80, 0xc(%a3)
	bra.s L03e48
L03e42:
	ori.w #0x40, 0xc(%a3)
L03e48:
	ori.w #0x8000, 0xc(%a3)
	move.w #0x80, %d0
	and.w 0xc(%a3), %d0
	beq.s L03e6a
	lea.l JT.read(%a5), %a0
	move.l %a0, 0x14(%a3)
	lea.l JT.write(%a5), %a0
	move.l %a0, 0x18(%a3)
	bra.s L03e7a
L03e6a:
	lea.l JT.readln(%a5), %a0
	move.l %a0, 0x14(%a3)
	lea.l JT.writeln(%a5), %a0
	move.l %a0, 0x18(%a3)
L03e7a:
	tst.w 0x12(%a3)
	bne.s L03e98
	move.w #0x80, %d0
	and.w 0xc(%a3), %d0
	beq.s L03e92
	move.w #0x200, 0x12(%a3)
	bra.s L03e98
L03e92:
	move.w #0x100, 0x12(%a3)
L03e98:
	tst.l 0x4(%a3)
	bne.s L03ed4
	move.w 0xc(%a3), %d0
	ext.l %d0
	moveq #4,%d1
	and.l %d0, %d1
	beq.s L03eae
	moveq #0,%d0
	bra.s L03ebc
L03eae:
	move.w 0x12(%a3), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	jsr malloc(%pc)
	addq.l #0x4, %a7
L03ebc:
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr setbuf(%pc)
	moveq #8,%d0
	and.w 0xc(%a3), %d0
	addq.l #0x8, %a7
	beq.s L03ed4
	ori.w #0x200, 0xc(%a3)
L03ed4:
	movea.l -0x84(%a6), %a3
	unlk %a6
	rts

setbuf:			| 0x03edc
	movem.l %a3-%a4, -(%a7)
	movea.l 0x10(%a7), %a4
	movea.l 0xc(%a7), %a3
	move.w #0x100, %d0
	and.w 0xc(%a3), %d0
	beq.s L03efa
	move.l %a3, -(%a7)
	jsr fflush(%pc)
	addq.l #0x4, %a7
L03efa:
	move.w #0x200, %d0
	and.w 0xc(%a3), %d0
	beq.s L03f14
	move.l 0x4(%a3), -(%a7)
	jsr free(%pc)
	andi.w #0xfdff, 0xc(%a3)
	addq.l #0x4, %a7
L03f14:
	andi.w #0xfef3, 0xc(%a3)
	move.l %a4, 0x4(%a3)
	beq.s L03f34
	ori.w #0x8, 0xc(%a3)
	tst.w 0x12(%a3)
	bne.s L03f48
	move.w #0x200, 0x12(%a3)
	bra.s L03f48
L03f34:
	lea.l 0x10(%a3), %a0
	move.l %a0, 0x4(%a3)
	ori.w #0x4, 0xc(%a3)
	move.w #0x1, 0x12(%a3)
L03f48:
	move.w 0x12(%a3), %d0
	ext.l %d0
	add.l 0x4(%a3), %d0
	move.l %d0, 0x8(%a3)
	move.l %d0, (%a3)
	movem.l (%a7)+, %a3-%a4
	rts

strlen:			| 0x03f5e
	movem.l %a3-%a4, -(%a7)
	movea.l 0xc(%a7), %a4
	movea.l %a4, %a3
L03f68:
	tst.b (%a3)+
	bne.s L03f68
	move.l %a3, %d0
	sub.l %a4, %d0
	subq.l #0x1, %d0
	movem.l (%a7)+, %a3-%a4
	rts

strcpy:			| 0x03f78
	movem.l %a3-%a4, -(%a7)
	movea.l 0xc(%a7), %a4
	movea.l %a4, %a3
L03f82:
	movea.l 0x10(%a7), %a0
	addq.l #0x1, 0x10(%a7)
	move.b (%a0), (%a3)+
	bne.s L03f82
	move.l %a4, %d0
	movem.l (%a7)+, %a3-%a4
	rts

strcat:			| 0x03f96
	movem.l %a3-%a4, -(%a7)
	movea.l 0xc(%a7), %a4
	movea.l %a4, %a3
L03fa0:
	tst.b (%a3)+
	bne.s L03fa0
	adda.w #0xffff, %a3
L03fa8:
	movea.l 0x10(%a7), %a0
	addq.l #0x1, 0x10(%a7)
	move.b (%a0), (%a3)+
	bne.s L03fa8
	move.l %a4, %d0
	movem.l (%a7)+, %a3-%a4
	rts

strcmp:			| 0x03fbc
	movem.l %a3-%a4, -(%a7)
	movea.l 0x10(%a7), %a4
	movea.l 0xc(%a7), %a3
	bra.s L03fd6
L03fca:
	tst.b (%a4)+
	bne.s L03fd2
	moveq #0,%d0
	bra.s L03fea
L03fd2:
	adda.w #0x1, %a3
L03fd6:
	move.b (%a3), %d0
	cmp.b (%a4), %d0
	beq.s L03fca
	move.b (%a3), %d0
	ext.w %d0
	ext.l %d0
	move.b (%a4), %d1
	ext.w %d1
	ext.l %d1
	sub.l %d1, %d0
L03fea:
	movem.l (%a7)+, %a3-%a4
	rts

strncpy:			| 0x03ff0
	movem.l %d7/%a3-%a4, -(%a7)
	movea.l 0x14(%a7), %a4
	move.l 0x18(%a7), %d7
	movea.l 0x10(%a7), %a3
L04000:
	move.l %d7, %d0
	subq.l #0x1, %d7
	tst.l %d0
	ble.s L04010
	move.b (%a4)+, (%a3)+
	bne.s L04000
	bra.s L04010
L0400e:
	clr.b (%a3)+
L04010:
	move.l %d7, %d0
	subq.l #0x1, %d7
	tst.l %d0
	bgt.s L0400e
	move.l 0x10(%a7), %d0
	movem.l (%a7)+, %d7/%a3-%a4
	rts

strncmp:			| 0x04022
	movem.l %d7/%a3-%a4, -(%a7)
	move.l 0x18(%a7), %d7
	movea.l 0x14(%a7), %a4
	movea.l 0x10(%a7), %a3
	bra.s L04040
L04034:
	tst.b (%a4)+
	bne.s L0403c
	moveq #0,%d0
	bra.s L04064
L0403c:
	adda.w #0x1, %a3
L04040:
	move.l %d7, %d0
	subq.l #0x1, %d7
	tst.l %d0
	ble.s L0404e
	move.b (%a3), %d0
	cmp.b (%a4), %d0
	beq.s L04034
L0404e:
	tst.l %d7
	bge.s L04056
	moveq #0,%d0
	bra.s L04064
L04056:
	move.b (%a3), %d0
	ext.w %d0
	ext.l %d0
	move.b (%a4), %d1
	ext.w %d1
	ext.l %d1
	sub.l %d1, %d0
L04064:
	movem.l (%a7)+, %d7/%a3-%a4
	rts

index:			| 0x0406a
	movem.l %d7/%a3, -(%a7)
	move.b 0x13(%a7), %d7
	movea.l 0xc(%a7), %a3
L04076:
	cmp.b (%a3), %d7
	bne.s L0407e
	move.l %a3, %d0
	bra.s L04084
L0407e:
	tst.b (%a3)+
	bne.s L04076
	moveq #0,%d0
L04084:
	movem.l (%a7)+, %d7/%a3
	rts

atoi:			| 0x0408a
	movem.l %d5-%d7/%a3, -(%a7)
	movea.l 0x14(%a7), %a3
	moveq #0,%d6
L04094:
	move.b (%a3)+, %d7
	cmpi.b #0x20, %d7
	beq.s L04094
	cmpi.b #0x9, %d7
	beq.s L04094
	cmpi.b #0x2d, %d7
	bne.s L040ac
	moveq #1,%d0
	bra.s L040ae
L040ac:
	moveq #0,%d0
L040ae:
	move.l %d0, %d5
	cmpi.b #0x2d, %d7
	beq.s L040bc
	cmpi.b #0x2b, %d7
	bne.s L040d8
L040bc:
	move.b (%a3)+, %d7
	bra.s L040d8
L040c0:
	move.l %d6, %d1
	add.l %d1, %d1
	move.l %d1, %d0
	lsl.l #0x2, %d1
	add.l %d0, %d1
	ext.w %d7
	ext.l %d7
	add.l %d7, %d1
	move.l %d1, %d6
	moveq #48,%d0
	sub.l %d0, %d6
	move.b (%a3)+, %d7
L040d8:
	ext.w %d7
	lea.l G.4620(%a5), %a0
	moveq #8,%d0
	and.b (%a0, %d7.w), %d0
	bne.s L040c0
	tst.l %d5
	beq.s L040f0
	move.l %d6, %d0
	neg.l %d0
	bra.s L040f2
L040f0:
	move.l %d6, %d0
L040f2:
	movem.l (%a7)+, %d5-%d7/%a3
	rts

_iobinit:			| 0x040f8
	move.l %a3, -(%a7)
	lea.l G.49a0(%a5), %a3
	move.w #0x41, 0xc(%a3)
	clr.w 0xe(%a3)
	move.w #0x2, 0x28(%a3)
	move.w #0x1, 0x2a(%a3)
	move.w #0x2, 0x44(%a3)
	move.w #0x2, 0x46(%a3)
	movea.l (%a7)+, %a3
	rts

newseg:			| 0x04124
	movem.l %a3-%a4, -(%a7)
	movea.l 0xc(%a7), %a4
	lea.l G.4094(%a5), %a3
	bra.s L04178
L04132:
	tst.l (%a3)
	bne.s L04142
	move.l %a4, (%a3)
	move.l 0x4(%a4), 0x4(%a3)
	move.l %a4, %d0
	bra.s L04182
L04142:
	move.l 0x4(%a4), %d0
	asl.l #0x3, %d0
	add.l %a4, %d0
	cmp.l (%a3), %d0
	bne.s L0415c
	move.l %a4, (%a3)
	move.l 0x4(%a4), %d0
	add.l %d0, 0x4(%a3)
	move.l %a4, %d0
	bra.s L04182
L0415c:
	move.l 0x4(%a3), %d0
	asl.l #0x3, %d0
	add.l (%a3), %d0
	cmpa.l %d0, %a4
	bne.s L04174
	move.l 0x4(%a4), %d0
	add.l %d0, 0x4(%a3)
	move.l %a4, %d0
	bra.s L04182
L04174:
	adda.w #0xfff8, %a3
L04178:
	lea.l G.418c(%a5), %a0
	cmpa.l %a3, %a0
	bls.s L04132
	moveq #0,%d0
L04182:
	movem.l (%a7)+, %a3-%a4
	rts

morecore:			| 0x04188
	link.w %a6, #0x0
	movem.l %d7/%a3-%a4, -(%a7)
	move.l 0x8(%a6), %d0
	.short 0xd0bc,0x0000,0x01ff	| add.l #0x1ff, %d0
	move.l #0xfffffe00, %d7
	and.l %d0, %d7
	move.l %d7, %d0
	asl.l #0x3, %d0
	move.l %d0, -(%a7)
	jsr _srqmem(%pc)
	movea.l %d0, %a4
	cmpa.l #0xffffffff, %a4
	addq.l #0x4, %a7
	bne.s L041bc
	moveq #0,%d0
	bra.s L041fc
L041bc:
	move.l G.407c(%a5), %d0
	lsr.l #0x3, %d0
	move.l %d0, %d7
	movea.l %a4, %a3
	move.l %d7, 0x4(%a3)
	move.l #0x8765abcd, (%a3)
	move.l %a3, -(%a7)
	jsr newseg(%pc)
	tst.l %d0
	addq.l #0x4, %a7
	bne.s L041ec
	move.l %a4, -(%a7)
	move.l G.407c(%a5), -(%a7)
	jsr _srtmem(%pc)
	moveq #0,%d0
	addq.l #0x8, %a7
	bra.s L041fc
L041ec:
	move.l %a3, %d0
	addq.l #0x8, %d0
	move.l %d0, -(%a7)
	jsr ourfree(%pc)
	move.l G.4598(%a5), %d0
	addq.l #0x4, %a7
L041fc:
	movem.l -0xc(%a6), %d7/%a3-%a4
	unlk %a6
	rts

malloc:			| 0x04206
	movem.l %d6-%d7/%a3-%a4, -(%a7)
	move.l 0x14(%a7), %d6
	bne.s L04214
	moveq #0,%d0
	bra.s L0428a
L04214:
	move.l %d6, %d0
	addq.l #0x7, %d0
	lsr.l #0x3, %d0
	move.l %d0, %d7
	addq.l #0x1, %d7
	tst.l G.4598(%a5)
	bne.s L04238
	lea.l G.4594(%a5), %a0
	move.l %a0, G.4598(%a5)
	move.l %a0, G.458c(%a5)
	move.l #0x80, G.4588(%a5)
L04238:
	movea.l G.4598(%a5), %a4
	movea.l (%a4), %a3
	bra.s L0425c
L04240:
	cmpa.l G.4598(%a5), %a3
	bne.s L04258
	move.l %d7, -(%a7)
	jsr morecore(%pc)
	movea.l %d0, %a3
	move.l %a3, %d0
	addq.l #0x4, %a7
	bne.s L04258
	moveq #0,%d0
	bra.s L0428a
L04258:
	movea.l %a3, %a4
	movea.l (%a4), %a3
L0425c:
	cmp.l 0x4(%a3), %d7
	bhi.s L04240
	cmp.l 0x4(%a3), %d7
	bne.s L0426c
	move.l (%a3), (%a4)
	bra.s L0427c
L0426c:
	sub.l %d7, 0x4(%a3)
	move.l 0x4(%a3), %d0
	asl.l #0x3, %d0
	adda.l %d0, %a3
	move.l %d7, 0x4(%a3)
L0427c:
	move.l #0x8765abcd, (%a3)
	move.l %a4, G.4598(%a5)
	move.l %a3, %d0
	addq.l #0x8, %d0
L0428a:
	movem.l (%a7)+, %d6-%d7/%a3-%a4
	rts

realloc:			| 0x04290
	link.w %a6, #0xfff8
	movem.l %d6-%d7/%a3-%a4, -(%a7)
	move.l 0xc(%a6), %d6
	tst.l 0x8(%a6)
	bne.s L042ae
	move.l %d6, -(%a7)
	jsr malloc(%pc)
	addq.l #0x4, %a7
	bra.w L04446
L042ae:
	tst.l %d6
	bne.s L042c2
	move.l 0x8(%a6), -(%a7)
	jsr free(%pc)
	moveq #0,%d0
	addq.l #0x4, %a7
	bra.w L04446
L042c2:
	tst.l G.4598(%a5)
	beq.s L042dc
	tst.l 0x8(%a6)
	beq.s L042dc
	move.l 0x8(%a6), -(%a7)
	jsr validate(%pc)
	tst.l %d0
	addq.l #0x4, %a7
	bne.s L042e2
L042dc:
	moveq #0,%d0
	bra.w L04446
L042e2:
	movea.l 0x8(%a6), %a4
	subq.l #0x8, %a4
	move.l %d6, %d0
	addq.l #0x7, %d0
	moveq #8,%d1
	jsr JT.LDIVT(%a5)
	move.l %d0, %d7
	addq.l #0x1, %d7
	cmp.l 0x4(%a4), %d7
	bne.s L04304
	move.l 0x8(%a6), %d0
	bra.w L04446
L04304:
	cmp.l 0x4(%a4), %d7
	bcc.s L0433a
	move.l %d7, %d0
	asl.l #0x3, %d0
	movea.l %d0, %a3
	adda.l %a4, %a3
	move.l #0x8765abcd, (%a3)
	move.l 0x4(%a4), %d0
	sub.l %d7, %d0
	move.l %d0, 0x4(%a3)
	move.l %d7, 0x4(%a4)
	move.l %a3, %d0
	addq.l #0x8, %d0
	move.l %d0, -(%a7)
	jsr free(%pc)
	move.l 0x8(%a6), %d0
	addq.l #0x4, %a7
	bra.w L04446
L0433a:
	movea.l G.4598(%a5), %a3
	bra.s L04342
L04340:
	movea.l (%a3), %a3
L04342:
	cmpa.l %a4, %a3
	bcc.s L04356
	cmpa.l (%a3), %a4
	bcs.s L04366
	cmpa.l (%a3), %a3
	scc.b %d0
	andi.w #0x1, %d0
	ext.l %d0
	bra.s L04364
L04356:
	cmpa.l (%a3), %a4
	bcc.s L04340
	cmpa.l (%a3), %a3
	scc.b %d0
	andi.w #0x1, %d0
	ext.l %d0
L04364:
	beq.s L04340
L04366:
	move.l (%a3), -0x8(%a6)
	move.l 0x4(%a4), %d0
	asl.l #0x3, %d0
	add.l %a4, %d0
	cmp.l -0x8(%a6), %d0
	bne.s L043de
	movea.l -0x8(%a6), %a0
	move.l 0x4(%a0), %d0
	add.l 0x4(%a4), %d0
	cmp.l %d0, %d7
	bhi.s L043de
	movea.l -0x8(%a6), %a0
	move.l 0x4(%a0), %d0
	add.l 0x4(%a4), %d0
	cmp.l %d0, %d7
	bcc.s L043ca
	movea.l -0x8(%a6), %a0
	move.l %d7, %d0
	asl.l #0x3, %d0
	add.l %a4, %d0
	movea.l %d0, %a1
	move.l (%a0), (%a1)
	movea.l -0x8(%a6), %a0
	move.l 0x4(%a0), %d0
	add.l 0x4(%a4), %d0
	sub.l %d7, %d0
	move.l %d7, %d1
	asl.l #0x3, %d1
	add.l %a4, %d1
	movea.l %d1, %a0
	move.l %d0, 0x4(%a0)
	move.l %d7, %d0
	asl.l #0x3, %d0
	add.l %a4, %d0
	move.l %d0, (%a3)
	bra.s L043d0
L043ca:
	movea.l -0x8(%a6), %a0
	move.l (%a0), (%a3)
L043d0:
	move.l %d7, 0x4(%a4)
	move.l %a3, G.4598(%a5)
	move.l %a4, %d0
	addq.l #0x8, %d0
	bra.s L04446
L043de:
	move.l 0x4(%a4), %d7
	subq.l #0x1, %d7
	move.l 0x8(%a6), -(%a7)
	jsr ourfree(%pc)
	movea.l %d0, %a3
	move.l %d6, -(%a7)
	jsr malloc(%pc)
	move.l %d0, -0x4(%a6)
	addq.l #0x8, %a7
	beq.s L04436
	move.l %d7, %d0
	asl.l #0x3, %d0
	move.l %d0, -(%a7)
	move.l 0x8(%a6), -(%a7)
	move.l -0x4(%a6), -(%a7)
	jsr memcpy(%pc)
	move.l %a3, %d0
	lea.l 0xc(%a7), %a7
	beq.s L04442
	movea.l -0x4(%a6), %a4
	subq.l #0x8, %a4
	cmpa.l %a3, %a4
	bhi.s L0442c
	move.l 0x4(%a4), %d0
	asl.l #0x3, %d0
	add.l %a4, %d0
	cmp.l %a3, %d0
	bhi.s L04442
L0442c:
	move.l %a3, -(%a7)
	jsr refree(%pc)
	addq.l #0x4, %a7
	bra.s L04442
L04436:
	move.l %a3, %d0
	beq.s L04442
	move.l %a3, -(%a7)
	jsr refree(%pc)
	addq.l #0x4, %a7
L04442:
	move.l -0x4(%a6), %d0
L04446:
	movem.l -0x18(%a6), %d6-%d7/%a3-%a4
	unlk %a6
	rts

free:			| 0x04450
	movem.l %a3-%a4, -(%a7)
	movea.l 0xc(%a7), %a3
	tst.l G.4598(%a5)
	beq.s L04484
	move.l %a3, %d0
	beq.s L04484
	move.l %a3, -(%a7)
	jsr validate(%pc)
	tst.l %d0
	addq.l #0x4, %a7
	beq.s L04484
	move.l %a3, -(%a7)
	jsr ourfree(%pc)
	movea.l %d0, %a4
	move.l %a4, %d0
	addq.l #0x4, %a7
	beq.s L04484
	move.l %a4, -(%a7)
	jsr refree(%pc)
	addq.l #0x4, %a7
L04484:
	movem.l (%a7)+, %a3-%a4
	rts

ourfree:			| 0x0448a
	link.w %a6, #0xfffc
	movem.l %a3-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	subq.l #0x8, %a4
	move.l %a4, -0x4(%a6)
	movea.l G.4598(%a5), %a3
	bra.s L044a4
L044a2:
	movea.l (%a3), %a3
L044a4:
	cmpa.l %a4, %a3
	bcc.s L044b8
	cmpa.l (%a3), %a4
	bcs.s L044c8
	cmpa.l (%a3), %a3
	scc.b %d0
	andi.w #0x1, %d0
	ext.l %d0
	bra.s L044c6
L044b8:
	cmpa.l (%a3), %a4
	bcc.s L044a2
	cmpa.l (%a3), %a3
	scc.b %d0
	andi.w #0x1, %d0
	ext.l %d0
L044c6:
	beq.s L044a2
L044c8:
	move.l 0x4(%a4), %d0
	asl.l #0x3, %d0
	add.l %a4, %d0
	cmp.l (%a3), %d0
	bne.s L044e4
	movea.l (%a3), %a0
	move.l 0x4(%a0), %d0
	add.l %d0, 0x4(%a4)
	movea.l (%a3), %a0
	move.l (%a0), (%a4)
	bra.s L044e6
L044e4:
	move.l (%a3), (%a4)
L044e6:
	move.l 0x4(%a3), %d0
	asl.l #0x3, %d0
	add.l %a3, %d0
	cmpa.l %d0, %a4
	bne.s L04502
	move.l 0x4(%a4), %d0
	add.l %d0, 0x4(%a3)
	move.l (%a4), (%a3)
	move.l %a3, -0x4(%a6)
	bra.s L04504
L04502:
	move.l %a4, (%a3)
L04504:
	move.l %a3, G.4598(%a5)
	movea.l -0x4(%a6), %a0
	move.l 0x4(%a0), %d0
	cmp.l G.459c(%a5), %d0
	bcs.s L0451c
	move.l -0x4(%a6), %d0
	bra.s L0451e
L0451c:
	moveq #0,%d0
L0451e:
	movem.l -0xc(%a6), %a3-%a4
	unlk %a6
	rts

validate:			| 0x04528
	movem.l %a3-%a4, -(%a7)
	movea.l 0xc(%a7), %a4
	lea.l G.458c(%a5), %a0
	cmpa.l %a4, %a0
	bhi.s L04554
	lea.l G.418c(%a5), %a0
	cmpa.l %a4, %a0
	bls.s L04554
	movea.l %a4, %a3
	subq.l #0x8, %a3
	cmpi.l #0x8765abcd, (%a3)
	seq.b %d0
	andi.w #0x1, %d0
	ext.l %d0
	bra.s L04590
L04554:
	lea.l G.4094(%a5), %a3
	bra.s L04586
L0455a:
	tst.l (%a3)
	beq.s L04582
	cmpa.l (%a3), %a4
	bcs.s L04582
	move.l 0x4(%a3), %d0
	asl.l #0x3, %d0
	add.l (%a3), %d0
	cmp.l %a4, %d0
	bcs.s L04582
	movea.l %a4, %a3
	subq.l #0x8, %a3
	cmpi.l #0x8765abcd, (%a3)
	seq.b %d0
	andi.w #0x1, %d0
	ext.l %d0
	bra.s L04590
L04582:
	adda.w #0xfff8, %a3
L04586:
	lea.l G.418c(%a5), %a0
	cmpa.l %a3, %a0
	bls.s L0455a
	moveq #0,%d0
L04590:
	movem.l (%a7)+, %a3-%a4
	rts

refree:			| 0x04596
	link.w %a6, #0xfff8
	movem.l %a3-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l G.45a0(%a5), -0x8(%a6)
L045a8:
	movea.l -0x8(%a6), %a0
	cmpa.l (%a0), %a4
	bcs.s L045d6
	movea.l -0x8(%a6), %a0
	movea.l -0x8(%a6), %a1
	move.l 0x4(%a1), %d0
	asl.l #0x3, %d0
	add.l (%a0), %d0
	move.l 0x4(%a4), %d1
	asl.l #0x3, %d1
	add.l %a4, %d1
	cmp.l %d0, %d1
	bcc.s L045d6
	move.l -0x8(%a6), G.45a0(%a5)
	bra.w L046a2
L045d6:
	movea.l -0x8(%a6), %a0
	cmpa.l (%a0), %a4
	bne.w L04680
	movea.l -0x8(%a6), %a0
	move.l 0x4(%a4), %d0
	cmp.l 0x4(%a0), %d0
	bcs.w L04680
	movea.l G.4598(%a5), %a3
	bra.s L045f8
L045f6:
	movea.l (%a3), %a3
L045f8:
	cmpa.l (%a3), %a4
	bne.s L045f6
	cmpa.l G.4598(%a5), %a4
	bne.s L04606
	move.l %a3, G.4598(%a5)
L04606:
	movea.l -0x8(%a6), %a0
	move.l 0x4(%a4), %d0
	cmp.l 0x4(%a0), %d0
	bne.s L0461e
	move.l (%a4), (%a3)
	moveq #0,%d0
	move.l %d0, -0x4(%a6)
	bra.s L0464a
L0461e:
	movea.l -0x8(%a6), %a0
	move.l 0x4(%a0), %d0
	asl.l #0x3, %d0
	add.l %a4, %d0
	move.l %d0, -0x4(%a6)
	move.l %d0, (%a3)
	movea.l -0x8(%a6), %a0
	move.l 0x4(%a4), %d0
	sub.l 0x4(%a0), %d0
	movea.l -0x4(%a6), %a0
	move.l %d0, 0x4(%a0)
	movea.l -0x4(%a6), %a0
	move.l (%a4), (%a0)
L0464a:
	move.l %a4, -(%a7)
	movea.l -0x8(%a6), %a0
	move.l 0x4(%a0), %d0
	asl.l #0x3, %d0
	move.l %d0, -(%a7)
	jsr _srtmem(%pc)
	movea.l -0x8(%a6), %a0
	moveq #0,%d0
	move.l %d0, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %d0, 0x4(%a0)
	movea.l -0x4(%a6), %a4
	move.l %a4, %d1
	addq.l #0x8, %a7
	beq.s L046a2
	move.l %a4, -(%a7)
	jsr refree(%pc)
	addq.l #0x4, %a7
	bra.s L046a2
L04680:
	subq.l #0x8, -0x8(%a6)
	lea.l G.418c(%a5), %a0
	cmpa.l -0x8(%a6), %a0
	bls.s L04696
	lea.l G.4094(%a5), %a0
	move.l %a0, -0x8(%a6)
L04696:
	move.l -0x8(%a6), %d0
	cmp.l G.45a0(%a5), %d0
	bne.w L045a8
L046a2:
	movem.l -0x10(%a6), %a3-%a4
	unlk %a6
	rts

__srqmem:			| 0x046ac
	move.l 0x4(%a7), %d0
	move.l 0x8(%a7), %d1
	movem.l %a0/%a2, -(%a7)
	trap #0
	.short 0x28	| F$SRqMem
	bcs.s L046ca
	movea.l %d1, %a0
	move.l %d0, (%a0)
	move.l %a2, %d0
L046c4:
	movem.l (%a7)+, %a0/%a2
	rts
L046ca:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L046c4

__srtmem:			| 0x046d2
	move.l 0x4(%a7), %d0
	move.l 0x8(%a7), %d1
	move.l %a2, -(%a7)
	movea.l %d1, %a2
	trap #0
	.short 0x29	| F$SRtMem
	movea.l (%a7)+, %a2
	rts

memcpy:			| 0x046e6
	link.w %a6, #0x0
	movem.l %d0-%d2/%a0-%a2, -(%a7)
	movea.l 0x8(%a6), %a0
	movea.l 0xc(%a6), %a2
	move.l 0x10(%a6), %d2
	beq.s L046fe
	bsr.s L04706
L046fe:
	movem.l (%a7)+, %d0-%d2/%a0-%a2
	unlk %a6
	rts
L04706:
	tst.l %d2
	beq.s L04754
	cmpa.l %a2, %a0
	bhi.s L04756
	beq.s L04754
	move.w %a2, %d0
	btst.b #0x0, %d0
	beq.s L0471c
	move.b (%a2)+, (%a0)+
	subq.l #0x1, %d2
L0471c:
	move.w %a0, %d0
	btst.b #0x0, %d0
	bne.s L04748
	lsr.l #0x1, %d2
	bcc.s L0472e
	bsr.s L0472e
	move.b (%a2)+, (%a0)+
	rts
L0472e:
	lsr.l #0x1, %d2
	bcc.s L04738
	move.w (%a2)+, (%a0)+
	bra.s L04738
L04736:
	move.l (%a2)+, (%a0)+
L04738:
	dbf d2,L04736
	addq.w #0x1, %d2
	subq.l #0x1, %d2
	bcc.s L04736
	moveq #0,%d2
	rts
L04746:
	move.b (%a2)+, (%a0)+
L04748:
	dbf d2,L04746
	addq.w #0x1, %d2
	subq.l #0x1, %d2
	bcc.s L04746
	moveq #0,%d2
L04754:
	rts
L04756:
	adda.l %d2, %a2
	adda.l %d2, %a0
	move.w %a2, %d0
	btst.b #0x0, %d0
	beq.s L04766
	move.b -(%a2), -(%a0)
	subq.l #0x1, %d2
L04766:
	move.w %a0, %d0
	btst.b #0x0, %d0
	bne.s L04792
	lsr.l #0x1, %d2
	bcc.s L04778
	bsr.s L04778
	move.b -(%a2), -(%a0)
	rts
L04778:
	lsr.l #0x1, %d2
	bcc.s L04782
	move.w -(%a2), -(%a0)
	bra.s L04782
L04780:
	move.l -(%a2), -(%a0)
L04782:
	dbf d2,L04780
	addq.w #0x1, %d2
	subq.l #0x1, %d2
	bcc.s L04780
	moveq #0,%d2
	rts
L04790:
	move.b -(%a2), -(%a0)
L04792:
	dbf d2,L04790
	addq.w #0x1, %d2
	subq.l #0x1, %d2
	bcc.s L04790
	moveq #0,%d2
	rts

access:			| 0x047a0
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a0
	move.w %d1, %d0
	trap #0
	.short 0x84	| I$Open
	bcs.w _os9err
	trap #0
	.short 0x8f	| I$Close
	bra.w _sysret0

open:			| 0x047c4
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a0
	move.w %d1, %d0
	moveq #0,%d2
	trap #0
	.short 0x84	| I$Open
	bra.w _sysret

close:			| 0x047e2
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	trap #0
	.short 0x8f	| I$Close
	bra.w _sysret

mknod:			| 0x047f6
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a0
	move.w %d1, %d0
	moveq #0,%d2
L0480c:
	trap #0
	.short 0x85	| I$MakDir
	bra.w _sysret0

makdir:			| 0x04814
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a0
	move.l %d1, %d0
	move.l 0x10(%a6), %d1
	move.l 0x14(%a6), %d2
	bra.s L0480c

create:			| 0x04832
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a0
	move.w %d1, %d0
	move.l 0x10(%a6), %d1
	move.l 0x14(%a6), %d2
	trap #0
	.short 0x83	| I$Create
	bra.w _sysret

creat:			| 0x04856
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a0
	move.w %d1, %d0
	andi.w #0x24, %d1
	ori.w #0x3, %d1
	moveq #0,%d2
	trap #0
	.short 0x83	| I$Create
	movea.l 0x8(%a6), %a0
	bcc.w _sysret
	cmpi.b #0xda, %d1
	bne.w _os9err
	move.w 0xe(%a6), %d0
	bmi.w _os9err
	andi.w #0x7, %d0
	trap #0
	.short 0x84	| I$Open
	bcs.w _os9err
	moveq #0,%d2
	moveq #2,%d1
	trap #0
	.short 0x8e	| I$SetStt
	bcc.w _sysret
	move.w %d1, %d2
	trap #0
	.short 0x8f	| I$Close
	move.w %d2, %d1
	bra.w _os9err

unlinkx:			| 0x048b4
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a0
	move.w %d1, %d0
	trap #0
	.short 0x87	| I$Delete
	bra.w _sysret0

unlink:			| 0x048d0
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	movea.l %d0, %a0
	moveq #2,%d0
	trap #0
	.short 0x87	| I$Delete
	bra.w _sysret0

dup:			| 0x048e8
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	trap #0
	.short 0x82	| I$Dup
	bra.w _sysret

exit:			| 0x048fc
	link.w %a6, #0x0
	move.l 0x8(%a6), %d0
	move.l %d0, -(%a7)
	bsr.w _dumprof
	bsr.w _tidyup
	move.l (%a7)+, %d1
	bra.s L0491e

abort:			| 0x04912
	link.w %a6, #0x0
	.short 0x4afc	| illegal #0x4afc

_exit:			| 0x04918
	move.l 0x4(%a7), %d0
	move.l %d0, %d1
L0491e:
	trap #0
	.short 0x06	| F$Exit
	add.l G.2153(%a5), %d7

_initarg:			| 0x04926
	movea.l (%a7)+, %a6
L04928:
	subq.l #0x1, %d5
	bcs.s L0498e
	move.b (%a0)+, %d0
	beq.s L04928
	cmpi.b #0xd, %d0
	beq.s L0498e
	cmpi.b #0x20, %d0
	beq.s L04928
	cmpi.b #0x9, %d0
	beq.s L04928
	cmpi.b #0x2c, %d0
	beq.s L04928
	addq.l #0x1, %d2
	cmpi.b #0x22, %d0
	beq.s L04980
	cmpi.b #0x27, %d0
	beq.s L04980
	pea.l -0x1(%a0)
L0495a:
	subq.l #0x1, %d5
	bcs.s L0498e
	move.b (%a0)+, %d0
	beq.s L04928
	cmpi.b #0xd, %d0
	beq.s L0497a
	cmpi.b #0x20, %d0
	beq.s L0497a
	cmpi.b #0x9, %d0
	beq.s L0497a
	cmpi.b #0x2c, %d0
	bne.s L0495a
L0497a:
	clr.b -0x1(%a0)
	bra.s L04928
L04980:
	pea.l (%a0)
L04982:
	subq.l #0x1, %d5
	bcs.s L0498e
	move.b (%a0)+, %d1
	cmp.b %d1, %d0
	bne.s L04982
	bra.s L0497a
L0498e:
	movea.l %a7, %a0
	pea.l (%a7)
	move.l %d2, -(%a7)
	subq.l #0x1, %d2
	beq.s L049a8
	asl.l #0x2, %d2
L0499a:
	move.l (%a0, %d2.l), %d0
	move.l (%a0), (%a0, %d2.l)
	move.l %d0, (%a0)+
	subq.l #0x8, %d2
	bhi.s L0499a
L049a8:
	jmp (%a6)

intercep:
_sigint:
intercept:			| 0x049aa
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	lea.l L049d0(%pc), %a0
	move.l %d0, G.408c(%a5)
	bne.s L049c2
	movea.l %d0, %a0
L049c2:
	move.l %a6, -(%a7)
	movea.l %a5, %a6
	trap #0
	.short 0x09	| F$Icpt
	movea.l (%a7)+, %a6
	bra.w _sysret
L049d0:
	.byte 0x2a,0x4e,0x2f,0x01,0x20,0x6d,0xbf,0x74,0x4e,0x90,0x58,0x8f,0x4e,0x40,0x00,0x1e

sigmask:			| 0x049e0
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	moveq #0,%d0
	move.l 0x8(%a6), %d1
	trap #0
	.short 0x57	| ?
	bra.w _sysret

read:			| 0x049f6
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d1, %a0
	move.l 0x10(%a6), %d1
	trap #0
	.short 0x89	| I$Read
	bcc.s L04a3a
L04a12:
	cmpi.w #0xd3, %d1
	bne.w _os9err
	bra.w _sysret0

readln:			| 0x04a1e
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d1, %a0
	move.l 0x10(%a6), %d1
	trap #0
	.short 0x8b	| I$ReadLn
	bcs.s L04a12
L04a3a:
	move.l %d1, %d0
	bra.w _sysret

write:			| 0x04a40
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d1, %a0
	move.l 0x10(%a6), %d1
	trap #0
	.short 0x8a	| I$Write
	bcc.s L04a3a
	bra.w _os9err

writeln:			| 0x04a60
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d1, %a0
	move.l 0x10(%a6), %d1
	trap #0
	.short 0x8c	| I$WritLn
	bcc.s L04a3a
	bra.w _os9err

lseek:			| 0x04a80
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.b 0x13(%a6), %d1
	beq.s L04abc
	cmpi.b #0x1, %d1
	beq.s L04ab2
	cmpi.b #0x2, %d1
	beq.s L04aa8
	move.l #0xcb, %d1
L04aa4:
	bra.w _os9err
L04aa8:
	moveq #2,%d1
	trap #0
	.short 0x8d	| I$GetStt
	bcc.s L04abe
	bra.s L04aa4
L04ab2:
	moveq #5,%d1
	trap #0
	.short 0x8d	| I$GetStt
	bcc.s L04abe
	bra.s L04aa4
L04abc:
	moveq #0,%d2
L04abe:
	add.l 0xc(%a6), %d2
	move.l %d2, %d1
	trap #0
	.short 0x88	| I$Seek
	bcs.s L04aa4
	move.l %d1, %d0
	bra.w _sysret

ebrk:			| 0x04ad0
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l %d0, %d1
	bne.s L04aea
	move.l #0xcb, %d1
	bra.w _os9err
L04aea:
	addq.l #0x1, %d1
	andi.b #0xfe, %d1
	move.l G.4084(%a5), %d2
	sub.l %d1, %d2
	bmi.s L04b08
	move.l G.4088(%a5), %d0
	add.l %d1, G.4088(%a5)
	sub.l %d1, G.4084(%a5)
	bra.w L04b94
L04b08:
	move.l G.4080(%a5), %d0
	cmp.l %d1, %d0
	bhi.s L04b12
	move.l %d1, %d0
L04b12:
	movea.l %a2, %a0
	trap #0
	.short 0x28	| F$SRqMem
	exg %a2, %a0
	bcs.w _os9err
	move.l %a0, G.4088(%a5)
	move.l %d0, G.4084(%a5)
	add.l %d0, G.49c4(%a5)
	bra.s L04aea

ibrk:			| 0x04b2c
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l %d0, %d1
	addq.l #0x1, %d1
	andi.b #0xfe, %d1
	move.l %d1, %d2
	add.l G.49d0(%a5), %d1
	bcs.s L04b5a
	cmp.l G.49cc(%a5), %d1
	bcc.s L04b5a
	move.l G.49d0(%a5), %d0
	move.l %d1, G.49d0(%a5)
	move.l %d2, %d1
	bra.s L04b94
L04b5a:
	move.l #0xcf, %d1
	bra.w _os9err

sbrk:			| 0x04b64
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	addq.l #0x1, %d0
	andi.b #0xfe, %d0
	move.l %d0, %d1
	add.l G.49c0(%a5), %d0
	movea.l %a1, %a0
	trap #0
	.short 0x07	| F$Mem
	exg %a1, %a0
	bcs.w _os9err
	move.l %d0, G.49c0(%a5)
	add.l %d1, G.49c4(%a5)
	move.l %a0, %d0
	sub.l %d1, %d0
L04b94:
	movea.l %d0, %a0
	moveq #0,%d2
	lsr.l #0x2, %d1
	bcc.s L04ba2
	move.w %d2, (%a0)+
	bra.s L04ba2
L04ba0:
	move.l %d2, (%a0)+
L04ba2:
	dbf d1,L04ba0
	addq.w #0x1, %d1
	subq.l #0x1, %d1
	bcc.s L04ba0
	move.l %d0, %d0
	bra.w _sysret

_srqmem:			| 0x04bb2
	link.w %a6, #0xfffc
	move.l %a2, (%a7)
	move.l 0x8(%a6), %d0
	trap #0
	.short 0x28	| F$SRqMem
	bcs.s L04be6
	move.l %d0, G.407c(%a5)
	move.l %a2, %d0
L04bc8:
	movea.l -0x4(%a6), %a2
	unlk %a6
	rts

_srtmem:			| 0x04bd0
	link.w %a6, #0xfffc
	move.l %a2, (%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d1, %a2
	trap #0
	.short 0x29	| F$SRtMem
	bcc.s L04bc8
L04be6:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L04bc8

pause:			| 0x04bee
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	moveq #0,%d0
	trap #0
	.short 0x0a	| F$Sleep
	bra.w _sysret

crc:			| 0x04c00
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l 0x10(%a6), %a0
	move.l (%a0), %d1
	movea.l %d0, %a0
	move.l (%a7), %d0
	trap #0
	.short 0x17	| F$CRC
	bcs.w _os9err
	movea.l 0x10(%a6), %a0
	move.l %d1, (%a0)
	bra.w _sysret0

prerr:			| 0x04c2c
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	trap #0
	.short 0x0f	| F$PErr
	bra.w _sysret

sleep:			| 0x04c44
	move.l 0x4(%a7), %d0
	lsl.l #0x8, %d0
	bset.b #0x1f, %d0
	move.l %d0, 0x4(%a7)

tsleep:			| 0x04c52
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	trap #0
	.short 0x0a	| F$Sleep
	bra.w _sysret

_cmpnam:			| 0x04c66
	link.w %a6, #0x0
	movem.l %a0-%a1, -(%a7)
	movea.l %d1, %a0
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a1
	move.l 0x10(%a6), %d1
	trap #0
	.short 0x11	| F$CmpNam
	bcs.s L04c9c
	moveq #0,%d0
	bra.s L04cda

_prsnam:			| 0x04c88
	link.w %a6, #0x0
	movem.l %d0-%d1/%a0-%a1, -(%a7)
	move.l 0x8(%a6), %d0
	movea.l %d0, %a0
	trap #0
	.short 0x10	| F$PrsNam
	bcc.s L04cd6
L04c9c:
	move.l %d1, G.49c8(%a5)
	bra.s L04cd2

_parsepath:			| 0x04ca2
	link.w %a6, #0x0
	movem.l %d0-%d1/%a0-%a1, -(%a7)
	move.l 0x8(%a6), %d0
	movea.l %d0, %a1
L04cb0:
	movea.l %a1, %a0
L04cb2:
	cmpi.b #0x2e, (%a0)+
	beq.s L04cb2
	cmpi.b #0x2f, -0x1(%a0)
	beq.s L04cb2
	subq.l #0x1, %a0
	trap #0
	.short 0x10	| F$PrsNam
	bcs.s L04cd2
	tst.b %d0
	beq.s L04cd6
	cmpi.b #0x2f, %d0
	beq.s L04cb0
L04cd2:
	moveq #-1,%d0
	bra.s L04cda
L04cd6:
	move.l %a1, %d0
	sub.l (%a7), %d0
L04cda:
	movem.l -0xc(%a6), %d1/%a0-%a1
	unlk %a6
	rts

_mkdata_module:			| 0x04ce4
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	movem.l %a1-%a2, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	move.l 0x14(%a6), %d2
	movea.l %d0, %a0
	move.l %d1, %d0
	move.l 0x10(%a6), %d1
	trap #0
	.short 0x25	| F$DatMod
	bcs.s L04d0c
	move.l %a2, %d0
L04d0c:
	movem.l (%a7)+, %a1-%a2
	bra.w _sysret

_get_module_dir:			| 0x04d14
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a0
	trap #0
	.short 0x1a	| F$GModDr
	bcs.w _os9err
	move.l %d1, %d0
	bra.w _sysret

_get_process_table:			| 0x04d34
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a0
	trap #0
	.short 0x1f	| F$GPrDBT
	bcs.w _os9err
	move.l %d1, %d0
	bra.w _sysret

_get_process_desc:			| 0x04d54
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l 0x10(%a6), %a0
	trap #0
	.short 0x18	| F$GPrDsc
	bra.w _sysret

_setcrc:			| 0x04d70
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	movea.l %d0, %a0
	trap #0
	.short 0x26	| F$SetCRC
	bra.w _sysret

_getsys:			| 0x04d86
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	bset.b #0x1f, %d1
	bra.s L04db0

_setsys:			| 0x04d9c
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	move.l 0x10(%a6), %d2
L04db0:
	trap #0
	.short 0x27	| F$SetSys
	bcs.w _os9err
	move.l %d2, %d0
	bra.w _sysret

_suspend:			| 0x04dbe
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	trap #0
	.short 0x0b	| F$SSpd
	bra.w _sysret

_sysdbg:			| 0x04dd2
	link.w %a6, #0x0
	trap #0
	.short 0x52	| ?
	unlk %a6
	rts

_cpymem:			| 0x04dde
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l %a1, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l 0x10(%a6), %a0
	movea.l 0x14(%a6), %a1
	trap #0
	.short 0x1b	| F$CpyMem
	movea.l (%a7)+, %a1
	bra.w _sysret

modlink:			| 0x04e02
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a0
	move.w %d1, %d0
	movem.l %a1-%a2, -(%a7)
	trap #0
	.short 0x00	| F$Link
L04e1e:
	bcs.s L04e22
	move.l %a2, %d0
L04e22:
	movem.l (%a7)+, %a1-%a2
	bra.w _sysret

modload:			| 0x04e2a
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a0
	move.w %d1, %d0
	movem.l %a1-%a2, -(%a7)
	trap #0
	.short 0x01	| F$Load
	bra.s L04e1e

munlink:			| 0x04e48
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l %a2, -(%a7)
	movea.l %d0, %a2
	trap #0
	.short 0x02	| F$UnLink
	movea.l (%a7)+, %a2
	bra.w _sysret

munload:			| 0x04e62
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movea.l %d0, %a0
	move.w %d1, %d0
	trap #0
	.short 0x1d	| F$UnLoad
	bra.w _sysret

kill:			| 0x04e7e
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	trap #0
	.short 0x08	| F$Send
	bra.w _sysret

wait:			| 0x04e96
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	movea.l %d0, %a0
	moveq #0,%d0
	trap #0
	.short 0x04	| F$Wait
	bcs.w _os9err
	move.l %a0, %d2
	beq.w _sysret
	clr.w (%a0)+
	move.w %d1, (%a0)
	bra.w _sysret

setpr:			| 0x04ebc
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	trap #0
	.short 0x0d	| F$SPrior
	bra.w _sysret

chainc:			| 0x04ed4
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	movem.l %d3-%d5/%a1, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	moveq #3,%d5
	bra.s L04f32

chain:			| 0x04eec
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	movem.l %d3-%d5/%a1, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	moveq #1,%d5
	bra.s L04f32

os9forkc:			| 0x04f04
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	movem.l %d3-%d5/%a1, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	moveq #2,%d5
	bra.s L04f32

os9fork:			| 0x04f1c
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	movem.l %d3-%d5/%a1, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	moveq #0,%d5
L04f32:
	movea.l %d0, %a0
	move.l %d1, %d2
	movea.l 0x10(%a6), %a1
	move.w 0x1a(%a6), %d0
	swap %d0
	move.w 0x16(%a6), %d0
	move.l 0x1c(%a6), %d1
	moveq #3,%d3
	btst.b #0x1, %d5
	beq.s L04f54
	move.l 0x24(%a6), %d3
L04f54:
	move.l 0x20(%a6), %d4
	btst.b #0x0, %d5
	bne.s L04f64
	trap #0
	.short 0x03	| F$Fork
	bra.s L04f68
L04f64:
	trap #0
	.short 0x05	| F$Chain
L04f68:
	movem.l (%a7)+, %d3-%d5/%a1
	bra.w _sysret

_dumprof:			| 0x04f70
	rts

getstat:			| 0x04f72
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	exg %d0, %d1
	tst.l %d1
	beq.s L04fce
	cmpi.b #0x1, %d1
	beq.s L04fc0
	cmpi.b #0x6, %d1
	beq.s L04fd2
	cmpi.b #0x2, %d1
	beq.s L04fae
	cmpi.b #0x5, %d1
	beq.s L04fae
L04fa0:
	move.l #0xd0, %d1
	ori.b #0x1, %ccr
	bra.w _os9err
L04fae:
	trap #0
	.short 0x8d	| I$GetStt
	bcs.w _os9err
	movea.l 0x10(%a6), %a0
	move.l %d2, (%a0)
	bra.w _sysret0
L04fc0:
	trap #0
	.short 0x8d	| I$GetStt
	bcs.w _os9err
	move.l %d1, %d0
	bra.w _sysret
L04fce:
	movea.l 0x10(%a6), %a0
L04fd2:
	trap #0
	.short 0x8d	| I$GetStt
	bra.w _sysret

setstat:			| 0x04fda
	link.w %a6, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	exg %d0, %d1
	tst.l %d1
	bne.s L04ff8
	movea.l 0x10(%a6), %a0
	moveq #0,%d1
	bra.s L05004
L04ff8:
	cmpi.b #0x2, %d1
	bne.s L04fa0
	move.l 0x10(%a6), %d2
	moveq #2,%d1
L05004:
	trap #0
	.short 0x8e	| I$SetStt
	bra.w _sysret

_sysret:			| 0x0500c
	bcc.s L0501a

_os9err:			| 0x0500e
	move.l %d1, G.49c8(%a5)
	moveq #-1,%d0
	bra.s L0501a

_sysret0:			| 0x05016
	bcs.s _os9err
	moveq #0,%d0
L0501a:
	movem.l -0xc(%a6), %d1-%d2/%a0
	unlk %a6
	rts

srqcmem:			| 0x05024
	link.w %a6, #0x0
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movem.l %d1/%a2, -(%a7)
	trap #0
	.short 0x5c	| ?
	bcs.s L05044
	move.l %a2, %d0
L0503c:
	movem.l (%a7)+, %d1/%a2
	unlk %a6
	rts
L05044:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L0503c

modcload:			| 0x0504c
	link.w %a6, #0x0
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movem.l %d1/%a0-%a2, -(%a7)
	movea.l %d0, %a0
	move.b %d1, %d0
	bset.b #0x7, %d0
	move.l 0x10(%a6), %d1
	trap #0
	.short 0x01	| F$Load
	bcs.s L05078
	move.l %a2, %d0
L05070:
	movem.l (%a7)+, %d1/%a0-%a2
	unlk %a6
	rts
L05078:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L05070

make_module:			| 0x05080
	link.w %a6, #0x0
	move.l 0x8(%a6), %d0
	move.l 0xc(%a6), %d1
	movem.l %d1-%d2/%a0, -(%a7)
	movem.l %d3-%d4/%a1-%a2, -(%a7)
	movea.l %d0, %a0
	move.l %d1, %d0
	move.l 0x10(%a6), %d1
	move.l 0x14(%a6), %d2
	bset.b #0xf, %d2
	move.l 0x18(%a6), %d3
	move.l 0x1c(%a6), %d4
	trap #0
	.short 0x25	| F$DatMod
	bcs.s L050b4
	move.l %a2, %d0
L050b4:
	movem.l (%a7)+, %d3-%d4/%a1-%a2
	bra.w _sysret
