	.byte 0x63,0x64,0x69,0x5f,0x62,0x75,0x6d,0x70,0x65,0x72,0x00,0x00	| cdi_bumper\000\000

_cstart:			| 0x00054
	move.l %d6, -0x7ff0(%a6)
	move.l %d6, -0x7fec(%a6)
	move.w %d3, -0x7fe8(%a6)
	btst.b #0x5, 0x14(%a3)
	beq.s L00076
	move.l %a4, -0x7fe6(%a6)
	bne.s L00076
	move.l 0x0.l, -0x7fe6(%a6)
L00076:
	tst.l %d5
	beq.s L00098
	btst.b #0x0, %d5
	bne.s L00094
	lea.l (%a5, %d5.l), %a0
	tst.w -0x2(%a0)
	bne.s L00094
	subq.l #0x4, %a0
	lea.l -0x4(%a0), %a4
	moveq #1,%d0
	bra.s L000ba
L00094:
	clr.b -0x1(%a5, %d5.l)
L00098:
	movea.l %a5, %a0
	adda.l 0xc(%a3), %a3
	clr.l -(%a7)
	move.l %a3, -(%a7)
	moveq #1,%d2
	move.l #0x253e, %d0
	.short 0x4ebb,0x0800	| jsr 0xac(%pc,%d0.l)
	bra.s L00126
L000b0:
	lea.l 0x4(%a0), %a1
	move.l %a1, -0x7b1e(%a6)
	moveq #0,%d2
L000ba:
	movea.l -(%a0), %a1
	move.l %a1, %d7
	beq.s L000cc
	adda.l %a5, %a1
	clr.b -0x1(%a1)
	move.l %a1, (%a0)
	addq.l #0x1, %d2
	bra.s L000ba
L000cc:
	subq.l #0x1, %d0
	beq.s L000b0
	tst.l %d2
	bne.s L000e4
	tst.w -0x2(%a0)
	beq.s L000e4
	clr.b -0x1(%a0)
	movea.l %a0, %a2
	addq.l #0x4, %a0
	bra.s L000ea
L000e4:
	move.l %a5, (%a0)
	movea.l %a0, %a2
	addq.l #0x1, %d2
L000ea:
	addq.l #0x1, %d2
	tst.l (%a4)
	beq.s L00108
	movea.l (%a4), %a4
L000f2:
	tst.b (%a4)+
	bne.s L000f2
	cmpa.l %a4, %a2
	bls.s L00118
	cmpi.b #0xfc, (%a4)+
	bne.s L00118
	addq.l #0x1, %a4
	movea.l (%a4), %a3
	adda.l %a5, %a3
	bra.s L0011c
L00108:
	cmpi.b #0xfc, 0x2(%a5)
	bne.s L00118
	movea.l 0x4(%a5), %a3
	adda.l %a5, %a3
	bra.s L0011c
L00118:
	adda.l 0xc(%a3), %a3
L0011c:
	move.l %a3, -(%a0)
	move.l %a0, -(%a7)
	clr.b -0x1(%a0)
	move.l %d2, -(%a7)
L00126:
	movea.l #0x1b42, %a0
	.short 0x4ebb,0x8800	| jsr 0x12e(%pc,%a0.l)
	bcs.w L0024e
	bsr.s L00156
	movem.l (%a7)+, %d0-%d1
	suba.l %a5, %a5
	move.l -0x7b1e(%a6), -(%a7)
	movea.l #0x14c, %a0
	.short 0x4ebb,0x8800	| jsr 0x148(%pc,%a0.l)
	moveq #0,%d0
	movea.l #0x2a72, %a0
	.short 0x4ebb,0x8800	| jsr 0x154(%pc,%a0.l)
L00156:
	movea.l #0xffff85c8, %a0
	adda.l %a6, %a0
	move.l %a0, -0x7ffc(%a6)
	move.l %a7, -0x8000(%a6)
	move.l %a7, -0x7ff8(%a6)
	move.l #0xffffff04, %d0
L00170:
	add.l %a7, %d0
	cmp.l -0x7ff8(%a6), %d0
	bcs.s L0017a
	rts
L0017a:
	cmp.l -0x7ffc(%a6), %d0
	bcs.s L00186
	move.l %d0, -0x7ff8(%a6)
	rts
L00186:
	lea.l L001f8(%pc), %a0	| "**** Stack Overflow ****\015"
	bsr.s L0019c
	move.l #0x101, -(%a7)
	movea.l #0x2a42, %a0
	.short 0x4ebb,0x8800	| jsr 0x19a(%pc,%a0.l)
L0019c:
	move.w %d1, -(%a7)
	moveq #100,%d1
	moveq #2,%d0
	trap #0
	.short 0x8c	| I$WritLn
	move.w (%a7)+, %d1
	rts
	.byte 0x20,0x2e,0x80,0x00,0x90,0xae,0x80,0x08,0x4e,0x75,0x20,0x2e,0x80,0x08,0x90,0xae
	.byte 0x80,0x04,0x4e,0x75
L001be:
	movem.l %d0-%d1/%a0-%a3, -(%a7)
	move.w 0x1e(%a7), %d0
	subi.w #0x80, %d0
	asr.w #0x2, %d0
	cmpi.w #0xf, %d0
	bne.s L001de
	lea.l L0023f(%pc), %a0	| "math"
	moveq #0,%d1
	trap #0
	.short 0x21	| F$TLink
	bcc.s L001ea
L001de:
	movea.l #0x2a00, %a1
	.short 0x4ebb,0x9800	| jsr 0x1e6(%pc,%a1.l)
	bcs.s L0024e
L001ea:
	movem.l (%a7)+, %d0-%d1/%a0-%a3
	addq.l #0x8, %a7
	subq.l #0x4, (%a7)
	rts
	.byte 0x4a,0xfb,0x00,0x50
L001f8:
	.byte 0x2a,0x2a,0x2a,0x2a,0x20,0x53,0x74,0x61,0x63,0x6b,0x20,0x4f,0x76,0x65,0x72,0x66	| **** Stack Overf
	.byte 0x6c,0x6f,0x77,0x20,0x2a,0x2a,0x2a,0x2a,0x0d,0x00	| low ****\015\000
L00212:
	.byte 0x2a,0x2a,0x2a,0x2a,0x20,0x43,0x61,0x6e,0x27,0x74,0x20,0x69,0x6e,0x73,0x74,0x61	| **** Can't insta
	.byte 0x6c,0x6c,0x20,0x74,0x72,0x61,0x70,0x20,0x68,0x61,0x6e,0x64,0x6c,0x65,0x72,0x20	| ll trap handler 
	.byte 0x2a,0x2a,0x2a,0x2a,0x0d,0x00
L00238:
	.byte 0x20,0x2a,0x2a,0x2a,0x2a,0x20,0x00	|  **** \000
L0023f:
	.byte 0x6d,0x61,0x74,0x68,0x00,0x00,0x00,0x00,0x00,0x22,0x3c,0x00,0x00,0x00,0x40
L0024e:
	move.l %a0, -(%a7)
	lea.l L00212(%pc), %a0	| "**** Can't install trap handler ****\015"
	bsr.w L0019c
	movea.l #0xffff8146, %a1
	adda.l %a6, %a1
	lea.l L00238(%pc), %a0	| " **** "
	bsr.s L0028e
	movea.l (%a7)+, %a0
	subq.l #0x1, %a1
	bsr.s L0028e
	lea.l L00238(%pc), %a0	| " **** "
	subq.l #0x1, %a1
	bsr.s L0028e
	move.b #0xd, -0x1(%a1)
	movea.l #0xffff8146, %a0
	adda.l %a6, %a0
	bsr.w L0019c
	trap #0
	.short 0x06	| F$Exit
	trap #0
	.short 0x06	| F$Exit
L0028e:
	move.b (%a0)+, (%a1)+
	bne.s L0028e
	rts
L00294:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a0, -(%a7)
	move.l #0xffffff7c, %d0
	bsr.w L00170
	lea.l -0x1c(%a7), %a7
	clr.l -0x7ff4(%a6)
	moveq #1,%d0
	cmp.l 0x1c(%a7), %d0
	bge.s L002c0
	movea.l 0x20(%a7), %a0
	move.l 0x4(%a0), -0x7b1a(%a6)
L002c0:
	moveq #0,%d1
	move.l -0x7b1a(%a6), %d0
	bsr.w L02a08
	move.l %d0, 0x10(%a7)
	moveq #-1,%d1
	cmp.l %d0, %d1
	bne.s L002dc
	move.l -0x7ff4(%a6), %d0
	bsr.w L02bc6
L002dc:
	movea.l 0x10(%a7), %a0
	move.l 0x30(%a0), %d0
	add.l 0x10(%a7), %d0
	move.l %d0, 0xc(%a7)
	movea.l 0xc(%a7), %a0
	clr.l 0x34(%a0)
	moveq #0,%d1
	movea.l 0x20(%a7), %a0
	move.l (%a0), %d0
	bsr.w L02a54
	moveq #-1,%d1
	cmp.l %d0, %d1
	bne.s L0031a
	movea.l 0xc(%a7), %a0
	move.l #0x991, 0x34(%a0)
	move.l -0x7ff4(%a6), %d0
	bsr.w L02bc6
L0031a:
	movea.l 0xc(%a7), %a0
	tst.l 0x28(%a0)
	beq.s L00350
	moveq #3,%d1
	moveq #40,%d0
	add.l 0xc(%a7), %d0
	bsr.w L0268a
	move.l %d0, 0x18(%a7)
	moveq #-1,%d1
	cmp.l %d0, %d1
	bne.s L003a2
	movea.l 0xc(%a7), %a0
	move.l #0x992, 0x34(%a0)
	move.l -0x7ff4(%a6), %d0
	bsr.w L02bc6
	bra.s L003a2
L00350:
	moveq #1,%d1
	moveq #3,%d0
	bsr.w L014ce
	move.l %d0, 0x8(%a7)
	bne.s L00372
	movea.l 0xc(%a7), %a0
	move.l #0x993, 0x34(%a0)
	move.l -0x7ff4(%a6), %d0
	bsr.w L02bc6
L00372:
	moveq #3,%d1
	move.l 0x8(%a7), %d0
	bsr.w L0268a
	move.l %d0, 0x18(%a7)
	moveq #-1,%d1
	cmp.l %d0, %d1
	bne.s L0039a
	movea.l 0xc(%a7), %a0
	move.l #0x992, 0x34(%a0)
	move.l -0x7ff4(%a6), %d0
	bsr.w L02bc6
L0039a:
	move.l 0x8(%a7), %d0
	bsr.w L02070
L003a2:
	movea.l 0xc(%a7), %a0
	move.l 0x24(%a0), -(%a7)
	movea.l 0x10(%a7), %a0
	move.l 0x20(%a0), -(%a7)
	movea.l 0x14(%a7), %a0
	move.l 0x1c(%a0), -(%a7)
	movea.l 0x18(%a7), %a0
	move.l 0x18(%a0), -(%a7)
	movea.l 0x1c(%a7), %a0
	move.l 0x14(%a0), -(%a7)
	movea.l 0x20(%a7), %a0
	move.l 0x10(%a0), -(%a7)
	movea.l 0x24(%a7), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l 0x28(%a7), %a0
	move.l 0x8(%a0), -(%a7)
	movea.l 0x2c(%a7), %a0
	move.l 0x4(%a0), -(%a7)
	movea.l 0x30(%a7), %a0
	move.l (%a0), %d1
	move.l 0x3c(%a7), %d0
	bsr.w L0064e
	lea.l 0x24(%a7), %a7
	movea.l 0xc(%a7), %a0
	move.l %d0, 0x34(%a0)
	move.l 0x18(%a7), %d0
	bsr.w L026a0
	moveq #0,%d1
	move.l -0x7b1a(%a6), %d0
	bsr.w L02a54
	move.l -0x7ff4(%a6), %d0
	bsr.w L02bc6
	lea.l 0x1c(%a7), %a7
	movem.l -0x4(%a5), %a0
	unlk %a5
	rts
	.byte 0x63,0x64,0x69,0x5f,0x62,0x75,0x6d,0x70,0x64,0x61,0x74,0x61,0x00,0x00	| cdi_bumpdata\000\000
L0043a:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4-%d6/%a0/%a2-%a4, -(%a7)
	movea.l %d0, %a2
	move.l %d1, %d4
	.short 0x203c,0xffff,0xffbc	| move.l #0xffffffbc, %d0
	bsr.w L00170
	cmpi.l #0xbabeface, (%a2)
	bne.s L004b0
	tst.l 0x8(%a2)
	beq.s L00490
	move.l 0x4(%a2), %d0
	subq.l #0x1, %d0
	moveq #10,%d1
	bsr.w L024f4
	moveq #26,%d1
	add.l %a2, %d1
	add.l %d1, %d0
	movea.l %d0, %a3
	moveq #0,%d5
	bra.s L00486
L00476:
	move.l (%a3), %d0
	add.l %a2, %d0
	movea.l %d0, %a4
	move.l (%a4), %d0
	add.l %a2, %d0
	move.l %d0, (%a4)
	addq.l #0x4, %a3
	addq.l #0x1, %d5
L00486:
	cmp.l 0x8(%a2), %d5
	blt.s L00476
	clr.l 0x8(%a2)
L00490:
	tst.l 0xc(%a2)
	bne.s L004a4
	move.l %d4, %d1
	move.l %a2, %d0
	bsr.w L0051a
	move.l %d0, %d6
	beq.s L004b0
	bra.s L004b4
L004a4:
	move.l %d4, %d1
	move.l %a2, %d0
	bsr.w L005a6
	move.l %d0, %d6
	bne.s L004b4
L004b0:
	moveq #0,%d0
	bra.s L004bc
L004b4:
	movea.l %d6, %a0
	move.l 0x4(%a0), %d0
	add.l %a2, %d0
L004bc:
	movem.l -0x1c(%a5), %d4-%d6/%a0/%a2-%a4
	unlk %a5
	rts
L004c6:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4/%a2-%a3, -(%a7)
	movea.l %d0, %a2
	move.l %d1, %d4
	.short 0x203c,0xffff,0xffbc	| move.l #0xffffffbc, %d0
	bsr.w L00170
	cmpi.l #0xbabeface, (%a2)
	bne.s L00506
	tst.l 0xc(%a2)
	bne.s L004f8
	move.l %d4, %d1
	move.l %a2, %d0
	bsr.s L0051a
	movea.l %d0, %a3
	tst.l %d0
	beq.s L00506
	bra.s L0050a
L004f8:
	move.l %d4, %d1
	move.l %a2, %d0
	bsr.w L005a6
	movea.l %d0, %a3
	tst.l %d0
	bne.s L0050a
L00506:
	moveq #0,%d0
	bra.s L00510
L0050a:
	move.w 0x8(%a3), %d0
	ext.l %d0
L00510:
	movem.l -0xc(%a5), %d4/%a2-%a3
	unlk %a5
	rts
L0051a:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4-%d7/%a2, -(%a7)
	movea.l %d0, %a2
	move.l %d1, %d4
	.short 0x203c,0xffff,0xffc0	| move.l #0xffffffc0, %d0
	bsr.w L00170
	move.l 0x4(%a2), %d0
	bge.s L00538
	addq.l #0x1, %d0
L00538:
	asr.l #0x1, %d0
	move.l %d0, %d5
	move.l %d5, %d0
	bge.s L00542
	addq.l #0x1, %d0
L00542:
	asr.l #0x1, %d0
	move.l %d0, %d6
	moveq #0,%d7
	tst.l %d6
	bne.s L00580
	moveq #1,%d6
	bra.s L00580
L00550:
	moveq #3,%d0
	cmp.l %d7, %d0
	bne.s L0055a
	moveq #0,%d0
	bra.s L0059c
L0055a:
	move.l %d5, %d0
	moveq #10,%d1
	bsr.w L024f4
	cmp.l 0x10(%a2, %d0.l), %d4
	ble.s L0056c
	add.l %d6, %d5
	bra.s L0056e
L0056c:
	sub.l %d6, %d5
L0056e:
	moveq #1,%d0
	cmp.l %d6, %d0
	bge.s L0057e
	tst.l %d6
	bge.s L0057a
	addq.l #0x1, %d6
L0057a:
	asr.l #0x1, %d6
	bra.s L00580
L0057e:
	addq.l #0x1, %d7
L00580:
	move.l %d5, %d0
	moveq #10,%d1
	bsr.w L024f4
	cmp.l 0x10(%a2, %d0.l), %d4
	bne.s L00550
	move.l %d5, %d0
	moveq #10,%d1
	bsr.w L024f4
	moveq #16,%d1
	add.l %a2, %d1
	add.l %d1, %d0
L0059c:
	movem.l -0x14(%a5), %d4-%d7/%a2
	unlk %a5
	rts
L005a6:
	link.w %a5, #0x0
	movem.l %d0-%d2/%d4-%d6/%a2-%a3, -(%a7)
	movea.l %d0, %a2
	movea.l %d1, %a3
	.short 0x203c,0xffff,0xffbc	| move.l #0xffffffbc, %d0
	bsr.w L00170
	move.l 0x4(%a2), %d0
	bge.s L005c4
	addq.l #0x1, %d0
L005c4:
	asr.l #0x1, %d0
	move.l %d0, %d4
	move.l %d4, %d0
	bge.s L005ce
	addq.l #0x1, %d0
L005ce:
	asr.l #0x1, %d0
	move.l %d0, %d5
	moveq #0,%d6
	tst.l %d5
	bne.s L0061a
	moveq #1,%d5
	bra.s L0061a
L005dc:
	moveq #3,%d0
	cmp.l %d6, %d0
	bne.s L005e6
	moveq #0,%d0
	bra.s L00644
L005e6:
	move.l %a3, %d1
	move.l %d1, %d2
	move.l %d4, %d0
	moveq #10,%d1
	bsr.w L024f4
	move.l 0x10(%a2, %d0.l), %d0
	add.l %a2, %d0
	move.l %d2, %d1
	bsr.w L0193a
	tst.l %d0
	bge.s L00606
	add.l %d5, %d4
	bra.s L00608
L00606:
	sub.l %d5, %d4
L00608:
	moveq #1,%d0
	cmp.l %d5, %d0
	bge.s L00618
	tst.l %d5
	bge.s L00614
	addq.l #0x1, %d5
L00614:
	asr.l #0x1, %d5
	bra.s L0061a
L00618:
	addq.l #0x1, %d6
L0061a:
	move.l %a3, %d1
	move.l %d1, %d2
	move.l %d4, %d0
	moveq #10,%d1
	bsr.w L024f4
	move.l 0x10(%a2, %d0.l), %d0
	add.l %a2, %d0
	move.l %d2, %d1
	bsr.w L0193a
	tst.l %d0
	bne.s L005dc
	move.l %d4, %d0
	moveq #10,%d1
	bsr.w L024f4
	moveq #16,%d1
	add.l %a2, %d1
	add.l %d1, %d0
L00644:
	movem.l -0x18(%a5), %d2/%d4-%d6/%a2-%a3
	unlk %a5
	rts
L0064e:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a0, -(%a7)
	.short 0x203c,0xffff,0xff84	| move.l #0xffffff84, %d0
	bsr.w L00170
	lea.l -0x2c(%a7), %a7
	move.l 0x30(%a7), 0x1c(%a7)
	move.l 0x40(%a7), 0x20(%a7)
	move.l 0x44(%a7), 0x24(%a7)
	move.l 0x48(%a7), 0x28(%a7)
	lea.l 0x1c(%a7), %a0
	move.l %a0, 0x18(%a7)
	move.l 0x2c(%a7), -0x7fe2(%a6)
	move.l 0x18(%a7), -0x7fde(%a6)
	tst.l 0x50(%a7)
	beq.s L0069a
	moveq #40,%d0
	bra.s L0069c
L0069a:
	moveq #0,%d0
L0069c:
	move.l %d0, -0x7fbe(%a6)
	cmpi.l #0x1e0, 0x4c(%a7)
	bge.s L006b4
	move.l #0x998, %d0
	bra.w L00a76
L006b4:
	move.l -0x7fbe(%a6), -(%a7)
	move.l 0x54(%a7), -(%a7)
	move.l 0x54(%a7), -(%a7)
	move.l 0x24(%a7), %d1
	move.l 0x38(%a7), %d0
	bsr.w L0103e
	lea.l 0xc(%a7), %a7
	moveq #-1,%d1
	cmp.l %d0, %d1
	beq.w L00792
	lea.l L00e50(%pc), %a0
	move.l %a0, %d0
	bsr.w L02b66
	tst.l 0x5c(%a7)
	bne.s L006fe
	move.l #0x80, %d1
	move.l #0x3810, %d0
	bsr.w L0137a
	move.l %d0, 0x14(%a7)
	bra.s L00704
L006fe:
	move.l 0x5c(%a7), 0x14(%a7)
L00704:
	tst.l 0x60(%a7)
	bne.s L00720
	move.l #0x81, %d1
	move.l #0x17470, %d0
	bsr.w L0137a
	move.l %d0, 0x10(%a7)
	bra.s L00726
L00720:
	move.l 0x60(%a7), 0x10(%a7)
L00726:
	tst.l 0x14(%a7)
	beq.s L00732
	tst.l 0x10(%a7)
	bne.s L0073c
L00732:
	move.l #0x994, %d0
	bra.w L00a76
L0073c:
	lea.l L01012(%pc), %a0	| "bumper.rtf"
	move.l %a0, 0xc(%a7)
	moveq #1,%d1
	move.l 0xc(%a7), %d0
	bsr.w L0268a
	move.l %d0, 0x8(%a7)
	moveq #-1,%d1
	cmp.l %d0, %d1
	bne.s L00762
	move.l #0x995, %d0
	bra.w L00a76
L00762:
	clr.l -(%a7)
	moveq #0,%d1
	move.l 0xc(%a7), %d0
	bsr.w L027ee
	addq.l #0x4, %a7
	move.l 0x50(%a7), -(%a7)
	move.l 0x14(%a7), -(%a7)
	move.l 0x1c(%a7), -(%a7)
	move.l 0x60(%a7), %d1
	move.l 0x14(%a7), %d0
	bsr.w L00bb2
	lea.l 0xc(%a7), %a7
	moveq #-1,%d1
	cmp.l %d0, %d1
	bne.s L0079c
L00792:
	move.l #0x999, %d0
	bra.w L00a76
L0079c:
	moveq #1,%d0
	bsr.w L02b8e
	move.l -0x7fda(%a6), %d1
	move.l 0x8(%a7), %d0
	bsr.w L0162e
	moveq #2,%d0
	move.l %d0, -0x7b0a(%a6)
	clr.l 0x4(%a7)
	move.l #0x190, %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L01890
	bra.w L00904
L007ca:
	moveq #1,%d0
	bsr.w L02b8e
	tst.l -0x7b06(%a6)
	bne.s L007da
	moveq #0,%d0
	bra.s L007dc
L007da:
	moveq #4,%d0
L007dc:
	bsr.w L02880
	move.l -0x7fca(%a6), %d0
	subq.l #0x1, %d0
	cmp.l -0x7fc2(%a6), %d0
	bne.w L008f6
	moveq #3,%d0
	move.l %d0, -0x7b0a(%a6)
	bra.w L008f6
L007f8:
	moveq #4,%d0
	bsr.w L02880
	tst.l -0x7b0e(%a6)
	beq.w L008f6
	tst.l -0x7b06(%a6)
	bne.w L008f6
	moveq #63,%d0
	and.l 0x4(%a7), %d0
	ori.l #0xdc000000, %d0
	move.l %d0, -(%a7)
	pea.l 0x4.w
	movea.l 0x20(%a7), %a0
	move.l 0x4(%a0), %d1
	move.l 0x34(%a7), %d0
	bsr.w L017c8
	addq.l #0x8, %a7
	moveq #63,%d0
	sub.l 0x4(%a7), %d0
	moveq #63,%d1
	and.l %d1, %d0
	ori.l #0xdb000000, %d0
	move.l %d0, -(%a7)
	pea.l 0x4.w
	movea.l 0x20(%a7), %a0
	move.l (%a0), %d1
	move.l 0x34(%a7), %d0
	bsr.w L017c8
	addq.l #0x8, %a7
	addq.l #0x1, 0x4(%a7)
	moveq #63,%d0
	cmp.l 0x4(%a7), %d0
	bge.w L008f6
	moveq #4,%d0
	move.l %d0, -0x7b0a(%a6)
	moveq #63,%d0
	move.l %d0, 0x4(%a7)
	bra.w L008f6
L00876:
	moveq #4,%d0
	bsr.w L02880
	moveq #63,%d0
	and.l 0x4(%a7), %d0
	ori.l #0xdc000000, %d0
	move.l %d0, -(%a7)
	pea.l 0x4.w
	movea.l 0x20(%a7), %a0
	move.l 0x4(%a0), %d1
	move.l 0x34(%a7), %d0
	bsr.w L017c8
	addq.l #0x8, %a7
	subq.l #0x2, 0x4(%a7)
	tst.l 0x4(%a7)
	bgt.s L008f6
	move.l #0xdc000000, -(%a7)
	pea.l 0x4.w
	movea.l 0x20(%a7), %a0
	move.l 0x4(%a0), %d1
	move.l 0x34(%a7), %d0
	bsr.w L017c8
	addq.l #0x8, %a7
	clr.l -0x7b12(%a6)
	moveq #1,%d0
	move.l %d0, -0x7b16(%a6)
	bra.s L008f6
L008d2:
	move.l -0x7b0a(%a6), %d0
	cmpi.l #0xff, %d0
	bhi.s L008f6
	cmpi.b #0x2, %d0
	beq.w L007ca
	cmpi.b #0x3, %d0
	beq.w L007f8
	cmpi.b #0x5, %d0
	beq.w L00876
L008f6:
	tst.l -0x7b06(%a6)
	beq.s L00904
	move.l 0x4(%a7), %d0
	bsr.w L00a84
L00904:
	tst.l -0x7b16(%a6)
	beq.s L008d2
	tst.l -0x7b06(%a6)
	beq.w L009a8
	tst.l -0x7b02(%a6)
	bne.w L009a8
	move.l 0x8(%a7), %d0
	bsr.w L0163a
	tst.l 0x58(%a7)
	ble.w L009a8
	movea.l -0x7fda(%a6), %a0
	move.w #0x12c, 0x2(%a0)
	movea.l -0x7fda(%a6), %a0
	moveq #1,%d0
	cmp.l 0x4(%a0), %d0
	bge.s L00948
	movea.l -0x7fda(%a6), %a0
	subq.l #0x1, 0x4(%a0)
L00948:
	movea.l -0x7fda(%a6), %a0
	eori.l #0x18000, 0x8(%a0)
	movea.l -0x7fda(%a6), %a0
	clr.w 0xc(%a0)
	move.l 0x8(%a7), %d0
	bsr.w L01736
	move.l %d0, (%a7)
	move.l (%a7), %d0
	bge.s L00970
	addi.l #0x7ff, %d0
L00970:
	moveq #11,%d1
	asr.l %d1, %d0
	cmp.l 0x58(%a7), %d0
	bge.s L0098e
	clr.l -(%a7)
	moveq #11,%d0
	move.l 0x5c(%a7), %d1
	lsl.l %d0, %d1
	move.l 0xc(%a7), %d0
	bsr.w L027ee
	addq.l #0x4, %a7
L0098e:
	move.l -0x7fda(%a6), %d1
	move.l 0x8(%a7), %d0
	bsr.w L0162e
	bra.s L009a2
L0099c:
	moveq #0,%d0
	bsr.w L0287a
L009a2:
	tst.l -0x7b02(%a6)
	beq.s L0099c
L009a8:
	move.l 0x10(%a7), -(%a7)
	move.l 0x18(%a7), -(%a7)
	move.l 0x68(%a7), -(%a7)
	move.l 0x68(%a7), %d1
	move.l 0x60(%a7), %d0
	bsr.w L00fe0
	lea.l 0xc(%a7), %a7
	move.l #0x10000000, -(%a7)
	clr.l -(%a7)
	move.l -0x7fbe(%a6), -(%a7)
	movea.l -0x7fde(%a6), %a0
	move.l 0x8(%a0), %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L017bc
	lea.l 0xc(%a7), %a7
	move.l #0x10000000, -(%a7)
	clr.l -(%a7)
	move.l -0x7fbe(%a6), -(%a7)
	movea.l -0x7fde(%a6), %a0
	move.l 0xc(%a0), %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L017bc
	lea.l 0xc(%a7), %a7
	move.l #0x10000000, -(%a7)
	pea.l 0x1.w
	move.l -0x7fbe(%a6), -(%a7)
	movea.l -0x7fde(%a6), %a0
	move.l 0x8(%a0), %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L017bc
	lea.l 0xc(%a7), %a7
	move.l #0x10000000, -(%a7)
	pea.l 0x1.w
	pea.l 0x1de.w
	movea.l -0x7fde(%a6), %a0
	move.l 0x8(%a0), %d1
	move.l 0x38(%a7), %d0
	bsr.w L017bc
	lea.l 0xc(%a7), %a7
	move.l 0x8(%a7), %d0
	bsr.w L026a0
	movea.l -0x7fda(%a6), %a0
	move.w (%a0), %d0
	ext.l %d0
	btst.b #0xf, %d0
	beq.s L00a66
	move.l #0x990, %d0
	bra.s L00a76
L00a66:
	tst.l -0x7b06(%a6)
	beq.s L00a74
	move.l #0x99a, %d0
	bra.s L00a76
L00a74:
	moveq #0,%d0
L00a76:
	lea.l 0x2c(%a7), %a7
	movem.l -0x4(%a5), %a0
	unlk %a5
	rts
L00a84:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a0, -(%a7)
	.short 0x203c,0xffff,0xffb4	| move.l #0xffffffb4, %d0
	bsr.w L00170
	tst.l -0x7af6(%a6)
	beq.w L00b18
	movea.l -0x7fda(%a6), %a0
	clr.w 0xc(%a0)
	clr.l -0x7af6(%a6)
	bra.s L00af8
L00aac:
	tst.l -0x7fc2(%a6)
	ble.s L00b18
	moveq #63,%d0
	move.l %d0, -0x7ae6(%a6)
	clr.l -0x7af2(%a6)
	bra.s L00b18
L00abe:
	moveq #63,%d0
	sub.l (%a7), %d0
	move.l %d0, -0x7ae6(%a6)
	move.l (%a7), -0x7ae2(%a6)
	moveq #0,%d0
	move.l %d0, -0x7aee(%a6)
	move.l %d0, -0x7af2(%a6)
	tst.l -0x7ae2(%a6)
	bne.s L00ae0
	moveq #1,%d0
	move.l %d0, -0x7aee(%a6)
L00ae0:
	tst.l -0x7ae6(%a6)
	bne.s L00b18
	moveq #1,%d0
	move.l %d0, -0x7af2(%a6)
	bra.s L00b18
L00aee:
	clr.l -0x7aee(%a6)
	move.l (%a7), -0x7ae2(%a6)
	bra.s L00b18
L00af8:
	move.l -0x7b0a(%a6), %d0
	subq.l #0x2, %d0
	cmpi.l #0x3, %d0
	bhi.s L00b18
	add.w %d0, %d0
	.short 0x303b,0x0006	| move.w 0xb10(%pc, %d0.w), %d0
	.short 0x4efb,0x0002	| jmp 0xb10(%pc, %d0.w)
	.short 0xff9c	| switch -> L00aac
	.short 0xffae	| switch -> L00abe
	.short 0xffde	| switch -> L00aee
	.short 0xffde	| switch -> L00aee
L00b18:
	tst.l -0x7ae6(%a6)
	ble.s L00b54
	subq.l #0x6, -0x7ae6(%a6)
	tst.l -0x7ae6(%a6)
	bgt.s L00b32
	clr.l -0x7ae6(%a6)
	moveq #1,%d0
	move.l %d0, -0x7af2(%a6)
L00b32:
	moveq #63,%d0
	and.l -0x7ae6(%a6), %d0
	ori.l #0xdb000000, %d0
	move.l %d0, -(%a7)
	pea.l 0x4.w
	movea.l -0x7fde(%a6), %a0
	move.l (%a0), %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L017c8
	addq.l #0x8, %a7
L00b54:
	tst.l -0x7ae2(%a6)
	ble.s L00b92
	subq.l #0x6, -0x7ae2(%a6)
	tst.l -0x7ae2(%a6)
	bgt.s L00b6e
	clr.l -0x7ae2(%a6)
	moveq #1,%d0
	move.l %d0, -0x7aee(%a6)
L00b6e:
	moveq #63,%d0
	and.l -0x7ae2(%a6), %d0
	ori.l #0xdc000000, %d0
	move.l %d0, -(%a7)
	pea.l 0x4.w
	movea.l -0x7fde(%a6), %a0
	move.l 0x4(%a0), %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L017c8
	addq.l #0x8, %a7
L00b92:
	tst.l -0x7af2(%a6)
	beq.s L00ba8
	tst.l -0x7aee(%a6)
	beq.s L00ba8
	clr.l -0x7b12(%a6)
	moveq #1,%d0
	move.l %d0, -0x7b16(%a6)
L00ba8:
	movem.l -0x8(%a5), %d1/%a0
	unlk %a5
	rts
L00bb2:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a0-%a1, -(%a7)
	move.l #0xffffff74, %d0
	bsr.w L00170
	lea.l -0x38(%a7), %a7
	tst.l 0x3c(%a7)
	bne.s L00c00
	pea.l 0x50(%a7)
	pea.l 0x80.w
	move.l #0x8000, -(%a7)
	move.l #0x18001, -(%a7)
	moveq #1,%d1
	move.l #0x12c, %d0
	bsr.w L0120a
	lea.l 0x10(%a7), %a7
	move.l %d0, 0x34(%a7)
	beq.w L00de6
	clr.l 0x4(%a7)
	bra.s L00c30
L00c00:
	move.l 0x3c(%a7), 0x34(%a7)
	movea.l 0x34(%a7), %a0
	move.w #0x12c, 0x2(%a0)
	movea.l 0x34(%a7), %a0
	ori.l #0x18001, 0x8(%a0)
	movea.l 0x34(%a7), %a0
	move.w #0x8000, 0xc(%a0)
	movea.l 0x34(%a7), %a0
	move.l 0x4(%a0), 0x4(%a7)
L00c30:
	movea.l 0x34(%a7), %a0
	move.l #0x1, 0x4(%a0)
	move.l 0x34(%a7), -0x7fda(%a6)
	pea.l 0x54(%a7)
	pea.l 0x81.w
	clr.l -(%a7)
	moveq #40,%d1
	moveq #0,%d0
	bsr.w L012c0
	lea.l 0xc(%a7), %a7
	move.l %d0, 0x30(%a7)
	beq.w L00de6
	movea.l 0x34(%a7), %a0
	movea.l 0xe(%a0), %a0
	move.l 0x30(%a7), 0x40(%a0)
	move.l 0x30(%a7), -0x7fce(%a6)
	pea.l 0x54(%a7)
	pea.l 0x81.w
	clr.l -(%a7)
	moveq #1,%d1
	moveq #0,%d0
	bsr.w L012c0
	lea.l 0xc(%a7), %a7
	move.l %d0, 0x30(%a7)
	beq.w L00de6
	movea.l 0x34(%a7), %a0
	movea.l 0x16(%a0), %a0
	move.l 0x30(%a7), 0x40(%a0)
	move.l 0x30(%a7), -0x7fd6(%a6)
	moveq #1,%d0
	bsr.w L02b8e
	clr.l -(%a7)
	moveq #0,%d1
	move.l 0x3c(%a7), %d0
	bsr.w L027ee
	addq.l #0x4, %a7
	move.l -0x7fda(%a6), %d1
	move.l 0x38(%a7), %d0
	bsr.w L0162e
	moveq #0,%d0
	bsr.w L02880
	move.l 0x4(%a7), %d0
	addq.l #0x1, %d0
	movea.l 0x34(%a7), %a0
	move.l %d0, 0x4(%a0)
	movea.l -0x7fce(%a6), %a0
	move.l #0xffffff, %d0
	and.l 0xa(%a0), %d0
	bset.b #0x1e, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l -0x7fbe(%a6), -(%a7)
	movea.l -0x7fde(%a6), %a0
	move.l 0xc(%a0), %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L017bc
	lea.l 0xc(%a7), %a7
	moveq #1,%d0
	move.l %d0, -0x7b0e(%a6)
	lea.l L0101d(%pc), %a0	| "count"
	move.l %a0, %d1
	movea.l -0x7fd6(%a6), %a0
	move.l 0xa(%a0), %d0
	bsr.w L0043a
	move.l %d0, (%a7)
	beq.w L00de6
	movea.l (%a7), %a0
	move.l (%a0), 0xc(%a7)
	lea.l L01023(%pc), %a0	| "cluts"
	move.l %a0, %d1
	movea.l -0x7fd6(%a6), %a0
	move.l 0xa(%a0), %d0
	bsr.w L0043a
	move.l %d0, 0x8(%a7)
	beq.w L00de6
	lea.l L01029(%pc), %a0	| "frame_sizes"
	move.l %a0, %d1
	movea.l -0x7fd6(%a6), %a0
	move.l 0xa(%a0), %d0
	bsr.w L0043a
	move.l %d0, -0x7fc6(%a6)
	beq.w L00de6
	lea.l L01035(%pc), %a0	| "filenum"
	move.l %a0, %d1
	movea.l -0x7fd6(%a6), %a0
	move.l 0xa(%a0), %d0
	bsr.w L0043a
	move.l %d0, (%a7)
	beq.s L00de6
	movea.l (%a7), %a0
	move.l (%a0), -0x7fca(%a6)
	move.l 0x8(%a7), -(%a7)
	pea.l 0x40.w
	pea.l 0x15.w
	movea.l -0x7fde(%a6), %a0
	move.l (%a0), %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L0183a
	lea.l 0xc(%a7), %a7
	movea.l 0x8(%a7), %a0
	pea.l 0x100(%a0)
	moveq #-64,%d0
	add.l 0x10(%a7), %d0
	move.l %d0, -(%a7)
	pea.l 0x56.w
	movea.l -0x7fde(%a6), %a0
	move.l (%a0), %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L0183a
	lea.l 0xc(%a7), %a7
	clr.l 0x20(%a7)
	bra.s L00e2e
L00dc6:
	pea.l 0x50(%a7)
	pea.l 0x80.w
	clr.l -(%a7)
	moveq #3,%d1
	move.l #0x12e, %d0
	bsr.w L012c0
	lea.l 0xc(%a7), %a7
	move.l %d0, 0x30(%a7)
	bne.s L00dea
L00de6:
	moveq #-1,%d0
	bra.s L00e42
L00dea:
	move.l 0x20(%a7), %d0
	lsl.l #0x2, %d0
	movea.l -0x7fc6(%a6), %a0
	movea.l 0x30(%a7), %a1
	move.l (%a0, %d0.l), 0xe(%a1)
	tst.l 0x20(%a7)
	bne.s L00e1a
	movea.l 0x34(%a7), %a0
	movea.l 0xe(%a0), %a0
	move.l 0x30(%a7), 0x3c(%a0)
	move.l 0x30(%a7), -0x7fd2(%a6)
	bra.s L00e24
L00e1a:
	movea.l 0x2c(%a7), %a0
	move.l 0x30(%a7), 0x6(%a0)
L00e24:
	move.l 0x30(%a7), 0x2c(%a7)
	addq.l #0x1, 0x20(%a7)
L00e2e:
	moveq #2,%d0
	cmp.l 0x20(%a7), %d0
	bgt.s L00dc6
	movea.l 0x30(%a7), %a0
	move.l -0x7fd2(%a6), 0x6(%a0)
	moveq #0,%d0
L00e42:
	lea.l 0x38(%a7), %a7
	movem.l -0x8(%a5), %a0-%a1
	unlk %a5
	rts
L00e50:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a0-%a1, -(%a7)
	.short 0x203c,0xffff,0xffa0	| move.l #0xffffffa0, %d0
	bsr.w L00170
	lea.l -0x10(%a7), %a7
	movea.l -0x7fda(%a6), %a0
	movea.w (%a0), %a0
	move.l %a0, 0xc(%a7)
	bra.w L00fb0
L00e74:
	movea.l -0x7fd2(%a6), %a0
	move.l #0xffffff, %d0
	and.l 0xa(%a0), %d0
	bset.b #0x1e, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l -0x7fbe(%a6), -(%a7)
	movea.l -0x7fde(%a6), %a0
	move.l 0x8(%a0), %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L017bc
	lea.l 0xc(%a7), %a7
	tst.l -0x7fc2(%a6)
	bne.s L00eca
	move.l #0xdb000000, %d0
	ori.l #0x3f, %d0
	move.l %d0, -(%a7)
	pea.l 0x4.w
	movea.l -0x7fde(%a6), %a0
	move.l (%a0), %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L017c8
	addq.l #0x8, %a7
L00eca:
	move.l -0x7fc2(%a6), %d0
	addq.l #0x2, %d0
	cmp.l -0x7fca(%a6), %d0
	bge.s L00eec
	move.l -0x7fc2(%a6), %d0
	addq.l #0x2, %d0
	lsl.l #0x2, %d0
	movea.l -0x7fc6(%a6), %a0
	movea.l -0x7fd2(%a6), %a1
	move.l (%a0, %d0.l), 0xe(%a1)
L00eec:
	addq.l #0x1, -0x7fc2(%a6)
	movea.l -0x7fd2(%a6), %a0
	clr.b (%a0)
	movea.l -0x7fd2(%a6), %a0
	clr.l 0x18(%a0)
	movea.l -0x7fd2(%a6), %a0
	move.l 0x6(%a0), -0x7fd2(%a6)
	bra.w L00fd2
L00f0c:
	btst.b #0x0, 0xf(%a7)
	beq.s L00f1e
	movea.l -0x7fda(%a6), %a0
	tst.l 0x4(%a0)
	beq.s L00f26
L00f1e:
	btst.b #0x7, 0xf(%a7)
	beq.s L00f40
L00f26:
	moveq #1,%d0
	cmp.l -0x7b0a(%a6), %d0
	beq.s L00f40
	tst.l -0x7b06(%a6)
	bne.s L00f3a
	moveq #5,%d0
	move.l %d0, -0x7b0a(%a6)
L00f3a:
	moveq #1,%d0
	move.l %d0, -0x7b02(%a6)
L00f40:
	btst.b #0x7, 0xe(%a7)
	beq.s L00f72
	movea.l -0x7fda(%a6), %a0
	cmpi.w #0x60a, 0x2(%a0)
	bne.s L00f66
	movea.l -0x7fda(%a6), %a0
	move.w #0x12c, 0x2(%a0)
	movea.l -0x7fda(%a6), %a0
	clr.w (%a0)
	bra.s L00f6c
L00f66:
	moveq #1,%d0
	move.l %d0, -0x7b02(%a6)
L00f6c:
	moveq #1,%d0
	move.l %d0, -0x7b16(%a6)
L00f72:
	btst.b #0x4, 0xf(%a7)
	bra.s L00fd2
L00f7a:
	pea.l (%a7)
	pea.l 0x8(%a7)
	lea.l 0x10(%a7), %a0
	move.l %a0, %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L01850
	addq.l #0x8, %a7
	moveq #3,%d0
	and.l 0x8(%a7), %d0
	beq.s L00fa0
	moveq #1,%d0
	move.l %d0, -0x7b06(%a6)
	bra.s L00fd2
L00fa0:
	move.l #0x190, %d1
	move.l -0x7fe2(%a6), %d0
	bsr.w L01890
	bra.s L00fd2
L00fb0:
	move.l 0x10(%a7), %d0
	cmpi.l #0xffff, %d0
	bhi.s L00fd2
	cmpi.w #0x12c, %d0
	beq.w L00f0c
	cmpi.w #0x12e, %d0
	beq.w L00e74
	cmpi.w #0x190, %d0
	beq.s L00f7a
L00fd2:
	lea.l 0x10(%a7), %a7
	movem.l -0xc(%a5), %d1/%a0-%a1
	unlk %a5
	rts
L00fe0:
	link.w %a5, #0x0
	movem.l %d0-%d1, -(%a7)
	.short 0x203c,0xffff,0xffbc	| move.l #0xffffffbc, %d0
	bsr.w L00170
	tst.l 0x10(%a7)
	bne.s L01000
	move.l 0x18(%a7), %d0
	bsr.w L013ca
L01000:
	tst.l 0x4(%a7)
	bne.s L0100e
	move.l 0x14(%a7), %d0
	bsr.w L013ca
L0100e:
	unlk %a5
	rts
L01012:
	.byte 0x62,0x75,0x6d,0x70,0x65,0x72,0x2e,0x72,0x74,0x66,0x00	| bumper.rtf\000
L0101d:
	.byte 0x63,0x6f,0x75,0x6e,0x74,0x00	| count\000
L01023:
	.byte 0x63,0x6c,0x75,0x74,0x73,0x00	| cluts\000
L01029:
	.byte 0x66,0x72,0x61,0x6d,0x65,0x5f,0x73,0x69,0x7a,0x65,0x73,0x00	| frame_sizes\000
L01035:
	.byte 0x66,0x69,0x6c,0x65,0x6e,0x75,0x6d,0x00,0x00	| filenum\000\000
L0103e:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a0, -(%a7)
	.short 0x203c,0xffff,0xff80	| move.l #0xffffff80, %d0
	bsr.w L00170
	lea.l -0x30(%a7), %a7
	move.l #0xc1000808, (%a7)
	move.l #0xc2000000, 0x4(%a7)
	move.l #0xc0001010, 0x8(%a7)
	move.l #0x78000402, 0xc(%a7)
	move.l #0xdb000000, 0x10(%a7)
	move.l #0x10000000, 0x14(%a7)
	move.l #0x10000000, 0x18(%a7)
	move.l #0x10000000, 0x1c(%a7)
	move.l #0x10000000, 0x20(%a7)
	move.l #0xd9000000, %d0
	bset.b #0x0, %d0
	move.l %d0, 0x24(%a7)
	move.l #0xd0000000, 0x28(%a7)
	move.l #0xd4000000, 0x2c(%a7)
	pea.l (%a7)
	pea.l 0xc.w
	clr.l -(%a7)
	movea.l 0x40(%a7), %a0
	move.l (%a0), %d1
	move.l 0x3c(%a7), %d0
	bsr.w L0183a
	lea.l 0xc(%a7), %a7
	moveq #-1,%d1
	cmp.l %d0, %d1
	beq.w L011b2
	move.l #0xc3000000, -(%a7)
	pea.l 0x14.w
	movea.l 0x3c(%a7), %a0
	move.l (%a0), %d1
	move.l 0x38(%a7), %d0
	bsr.w L017c8
	addq.l #0x8, %a7
	moveq #-1,%d1
	cmp.l %d0, %d1
	beq.w L011b2
	move.l #0xc3000001, -(%a7)
	pea.l 0x55.w
	movea.l 0x3c(%a7), %a0
	move.l (%a0), %d1
	move.l 0x38(%a7), %d0
	bsr.w L017c8
	addq.l #0x8, %a7
	moveq #-1,%d1
	cmp.l %d0, %d1
	beq.w L011b2
	move.l #0x10000000, (%a7)
	move.l #0x10000000, 0x4(%a7)
	move.l #0x10000000, 0x8(%a7)
	move.l #0x78000400, 0xc(%a7)
	move.l #0xdc000000, 0x10(%a7)
	move.l #0x10000000, 0x14(%a7)
	move.l #0x10000000, 0x18(%a7)
	move.l #0xcb000000, %d0
	bset.b #0x17, %d0
	bset.b #0xf, %d0
	bset.b #0x7, %d0
	move.l %d0, 0x1c(%a7)
	move.l #0x10000000, 0x20(%a7)
	move.l #0xda000000, %d0
	bset.b #0x0, %d0
	move.l %d0, 0x24(%a7)
	move.l #0x10000000, 0x28(%a7)
	move.l #0x10000000, 0x2c(%a7)
	pea.l (%a7)
	pea.l 0xc.w
	clr.l -(%a7)
	movea.l 0x40(%a7), %a0
	move.l 0x4(%a0), %d1
	move.l 0x3c(%a7), %d0
	bsr.w L0183a
	lea.l 0xc(%a7), %a7
	moveq #-1,%d1
	cmp.l %d0, %d1
	bne.s L011b6
L011b2:
	moveq #-1,%d0
	bra.s L011fc
L011b6:
	move.l #0xc0001010, -(%a7)
	pea.l 0x1.w
	pea.l 0x1de.w
	movea.l 0x40(%a7), %a0
	move.l 0x8(%a0), %d1
	move.l 0x3c(%a7), %d0
	bsr.w L017bc
	lea.l 0xc(%a7), %a7
	move.l #0xc0001513, -(%a7)
	pea.l 0x1.w
	move.l 0x54(%a7), -(%a7)
	movea.l 0x40(%a7), %a0
	move.l 0x8(%a0), %d1
	move.l 0x3c(%a7), %d0
	bsr.w L017bc
	lea.l 0xc(%a7), %a7
	moveq #0,%d0
L011fc:
	lea.l 0x30(%a7), %a7
	movem.l -0x4(%a5), %a0
	unlk %a5
	rts
L0120a:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4-%d7/%a0/%a2-%a4, -(%a7)
	move.l %d0, %d4
	move.l %d1, %d5
	move.l 0x30(%a7), %d6
	move.l 0x34(%a7), %d7
	.short 0x203c,0xffff,0xffac	| move.l #0xffffffac, %d0
	bsr.w L00170
	lea.l -0xc(%a7), %a7
	move.l #0x15a, 0x4(%a7)
	movea.l 0x48(%a7), %a0
	tst.l (%a0)
	bne.s L01250
	move.l 0x44(%a7), %d1
	move.l 0x4(%a7), %d0
	bsr.w L0137a
	move.l %d0, (%a7)
	bne.s L01260
	moveq #0,%d0
	bra.s L012b2
L01250:
	movea.l 0x48(%a7), %a0
	move.l (%a0), (%a7)
	move.l 0x4(%a7), %d0
	movea.l 0x48(%a7), %a0
	add.l %d0, (%a0)
L01260:
	move.l 0x4(%a7), -(%a7)
	moveq #0,%d1
	move.l 0x4(%a7), %d0
	bsr.w L0243e
	addq.l #0x4, %a7
	movea.l (%a7), %a2
	moveq #26,%d0
	add.l %a2, %d0
	movea.l %d0, %a3
	move.l #0x80, %d0
	add.l %a3, %d0
	move.l %d0, 0x8(%a7)
	move.l #0x80, %d0
	add.l 0x8(%a7), %d0
	movea.l %d0, %a4
	clr.w (%a2)
	move.w %d4, 0x2(%a2)
	move.l %d5, 0x4(%a2)
	move.l %d6, 0x8(%a2)
	move.w %d7, 0xc(%a2)
	move.l %a3, 0xe(%a2)
	move.l %a4, 0x12(%a2)
	move.l 0x8(%a7), 0x16(%a2)
	move.l %a2, %d0
L012b2:
	lea.l 0xc(%a7), %a7
	movem.l -0x20(%a5), %d4-%d7/%a0/%a2-%a4
	unlk %a5
	rts
L012c0:
	link.w %a5, #0x0
	movem.l %d0-%d2/%a0/%a2-%a3, -(%a7)
	.short 0x203c,0xffff,0xffbc	| move.l #0xffffffbc, %d0
	bsr.w L00170
	movea.l 0x28(%a7), %a0
	tst.l (%a0)
	bne.s L012ec
	move.l 0x24(%a7), %d1
	moveq #28,%d0
	bsr.w L0137a
	movea.l %d0, %a2
	tst.l %d0
	bne.s L012fa
	bra.s L01328
L012ec:
	movea.l 0x28(%a7), %a0
	movea.l (%a0), %a2
	movea.l 0x28(%a7), %a0
	moveq #28,%d0
	add.l %d0, (%a0)
L012fa:
	suba.l %a3, %a3
	tst.l 0x4(%a7)
	ble.s L01346
	movea.l 0x28(%a7), %a0
	tst.l (%a0)
	bne.s L0132c
	move.l 0x24(%a7), %d1
	move.l %d1, %d2
	move.l 0x4(%a7), %d0
	move.l #0x914, %d1
	bsr.w L024f4
	move.l %d2, %d1
	bsr.s L0137a
	movea.l %d0, %a3
	tst.l %d0
	bne.s L01346
L01328:
	moveq #0,%d0
	bra.s L01370
L0132c:
	movea.l 0x28(%a7), %a0
	movea.l (%a0), %a3
	move.l 0x4(%a7), %d0
	move.l #0x914, %d1
	bsr.w L024f4
	movea.l 0x28(%a7), %a0
	add.l %d0, (%a0)
L01346:
	clr.b (%a2)
	clr.b 0x2(%a2)
	clr.b 0x3(%a2)
	move.w 0x2(%a7), 0x4(%a2)
	clr.l 0x6(%a2)
	move.l %a3, 0xa(%a2)
	move.l 0x4(%a7), 0xe(%a2)
	move.l 0x20(%a7), 0x12(%a2)
	clr.l 0x18(%a2)
	move.l %a2, %d0
L01370:
	movem.l -0x10(%a5), %d2/%a0/%a2-%a3
	unlk %a5
	rts
L0137a:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a0, -(%a7)
	.short 0x203c,0xffff,0xffb8	| move.l #0xffffffb8, %d0
	bsr.w L00170
	subq.l #0x4, %a7
	moveq #19,%d0
	add.l 0x4(%a7), %d0
	moveq #-16,%d1
	and.l %d1, %d0
	move.l %d0, 0x4(%a7)
	move.l 0x8(%a7), %d1
	move.l 0x4(%a7), %d0
	bsr.w L018ba
	move.l %d0, (%a7)
	moveq #-1,%d0
	cmp.l (%a7), %d0
	bne.s L013b4
	moveq #0,%d0
	bra.s L013be
L013b4:
	movea.l (%a7), %a0
	move.l 0x4(%a7), (%a0)
	addq.l #0x4, (%a7)
	move.l (%a7), %d0
L013be:
	addq.l #0x4, %a7
	movem.l -0x4(%a5), %a0
	unlk %a5
	rts
L013ca:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a0, -(%a7)
	.short 0x203c,0xffff,0xffb8	| move.l #0xffffffb8, %d0
	bsr.w L00170
	subq.l #0x4, %a7
	move.l 0x4(%a7), %d0
	subq.l #0x4, %d0
	move.l %d0, (%a7)
	move.l (%a7), %d1
	movea.l (%a7), %a0
	move.l (%a0), %d0
	bsr.w L02b50
	moveq #-1,%d1
	cmp.l %d0, %d1
	bne.s L013fa
	moveq #-1,%d0
	bra.s L013fc
L013fa:
	moveq #0,%d0
L013fc:
	addq.l #0x4, %a7
	movem.l -0x8(%a5), %d1/%a0
	unlk %a5
	rts
L01408:
	link.w %a5, #0x0
	movem.l %d0/%a2, -(%a7)
	movea.l %d0, %a2
L01412:
	cmpi.b #0x3a, (%a2)+
	bne.s L01412
	move.l %a2, %d0
	movem.l -0x4(%a5), %a2
	unlk %a5
	rts
L01424:
	link.w %a5, #0x0
	movem.l %d0/%a2, -(%a7)
	movea.l %d0, %a2
L0142e:
	cmpi.b #0xd, (%a2)+
	bne.s L0142e
	move.l %a2, %d0
	movem.l -0x4(%a5), %a2
	unlk %a5
	rts
L01440:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a2-%a3, -(%a7)
	movea.l %d0, %a2
	movea.l %d1, %a3
	bra.s L01452
L0144e:
	addq.l #0x1, %a2
	addq.l #0x1, %a3
L01452:
	tst.b (%a2)
	beq.s L01476
	cmpi.b #0x3a, (%a2)
	beq.s L01476
	move.b (%a3), %d0
	ext.w %d0
	ext.l %d0
	bsr.w L023e4
	move.l %d0, %d1
	move.b (%a2), %d0
	ext.w %d0
	ext.l %d0
	bsr.w L023e4
	cmp.l %d0, %d1
	beq.s L0144e
L01476:
	tst.b (%a2)
	beq.s L01480
	cmpi.b #0x3a, (%a2)
	bne.s L0148e
L01480:
	tst.b (%a3)
	beq.s L0148a
	cmpi.b #0x3a, (%a3)
	bne.s L0148e
L0148a:
	moveq #1,%d0
	bra.s L01490
L0148e:
	moveq #0,%d0
L01490:
	movem.l -0x8(%a5), %a2-%a3
	unlk %a5
	rts
L0149a:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a2-%a3, -(%a7)
	movea.l %d0, %a2
	move.l %a2, %d0
	bsr.w L019ae
	addq.l #0x1, %d0
	bsr.w L01e2e
	movea.l %d0, %a3
	tst.l %d0
	bne.s L014ba
	moveq #-1,%d0
	bra.s L014c4
L014ba:
	move.l %a2, %d1
	move.l %a3, %d0
	bsr.w L019cc
	move.l %a3, %d0
L014c4:
	movem.l -0xc(%a5), %d1/%a2-%a3
	unlk %a5
	rts
L014ce:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4-%d7/%a0, -(%a7)
	move.l %d0, %d4
	move.l %d1, %d5
	moveq #1,%d1
	move.l -0x7ada(%a6), %d0
	bsr.w L0268a
	move.l %d0, %d7
	moveq #-1,%d1
	cmp.l %d0, %d1
	beq.s L01538
	moveq #1,%d6
	bra.s L0151c
L014f0:
	lea.l -0x7fba(%a6), %a0
	move.l %a0, %d0
	bsr.w L01a1c
	cmp.l %d4, %d0
	bne.s L0151c
	move.l %d6, %d0
	addq.l #0x1, %d6
	cmp.l %d5, %d0
	bne.s L0151c
	move.l %d7, %d0
	bsr.w L026a0
	lea.l -0x7fba(%a6), %a0
	move.l %a0, %d0
	bsr.w L015b6
	bsr.w L0149a
	bra.s L0153a
L0151c:
	pea.l 0x100.w
	lea.l -0x7fba(%a6), %a0
	move.l %a0, %d1
	move.l %d7, %d0
	bsr.w L027a4
	addq.l #0x4, %a7
	tst.l %d0
	bgt.s L014f0
	move.l %d7, %d0
	bsr.w L026a0
L01538:
	moveq #0,%d0
L0153a:
	movem.l -0x14(%a5), %d4-%d7/%a0
	unlk %a5
	rts
L01544:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4-%d5/%a0/%a2-%a3, -(%a7)
	movea.l %d0, %a2
	move.l %a2, %d0
	beq.s L015aa
	moveq #1,%d1
	move.l -0x7ada(%a6), %d0
	bsr.w L0268a
	move.l %d0, %d4
	moveq #-1,%d1
	cmp.l %d0, %d1
	beq.s L015aa
	bra.s L0158e
L01566:
	lea.l -0x7fba(%a6), %a0
	move.l %a0, %d0
	bsr.w L01408
	movea.l %d0, %a3
	move.l %d0, %d1
	move.l %a2, %d0
	bsr.w L01440
	tst.l %d0
	beq.s L0158e
	move.l %d4, %d0
	bsr.w L026a0
	move.l %a3, %d0
	bsr.s L015de
	bsr.w L0149a
	bra.s L015ac
L0158e:
	pea.l 0x100.w
	lea.l -0x7fba(%a6), %a0
	move.l %a0, %d1
	move.l %d4, %d0
	bsr.w L027a4
	addq.l #0x4, %a7
	move.l %d0, %d5
	bgt.s L01566
	move.l %d4, %d0
	bsr.w L026a0
L015aa:
	moveq #0,%d0
L015ac:
	movem.l -0x18(%a5), %d1/%d4-%d5/%a0/%a2-%a3
	unlk %a5
	rts
L015b6:
	link.w %a5, #0x0
	movem.l %d0/%a2-%a3, -(%a7)
	movea.l %d0, %a2
L015c0:
	cmpi.b #0x3a, (%a2)+
	bne.s L015c0
	movea.l %a2, %a3
L015c8:
	addq.l #0x1, %a2
	cmpi.b #0x3a, (%a2)
	bne.s L015c8
	clr.b (%a2)
	move.l %a3, %d0
	movem.l -0x8(%a5), %a2-%a3
	unlk %a5
	rts
L015de:
	link.w %a5, #0x0
	movem.l %d0/%a2-%a3, -(%a7)
	movea.l %d0, %a2
L015e8:
	cmpi.b #0x3a, (%a2)+
	bne.s L015e8
	movea.l %a2, %a3
	bra.s L015f4
L015f2:
	addq.l #0x1, %a2
L015f4:
	cmpi.b #0xd, (%a2)
	bne.s L015f2
	clr.b (%a2)
	move.l %a3, %d0
	movem.l -0x8(%a5), %a2-%a3
	unlk %a5
	rts
	.byte 0x2f,0x6e,0x76,0x72,0x2f,0x63,0x73,0x64,0x00,0x00,0x48,0xe7,0x60,0x80,0x24,0x01
	.byte 0x20,0x6f,0x00,0x10,0x32,0x3c,0x00,0x30,0x4e,0x40,0x00,0x8e,0x65,0x00,0x01,0x1a
	.byte 0x20,0x08,0x60,0x00,0x01,0x26
L0162e:
	movem.l %d1-%d2/%a0, -(%a7)
	movea.l %d1, %a0
	move.w #0x2d, %d1
	bra.s L0169a
L0163a:
	movem.l %d1-%d2/%a0, -(%a7)
	move.w #0x31, %d1
	bra.s L0169a
L01644:
	movem.l %d1-%d2/%a0, -(%a7)
	move.l %d1, %d2
	movea.l 0x10(%a7), %a0
	move.w #0x32, %d1
	bra.s L0169a
L01654:
	movem.l %d1-%d2/%a0, -(%a7)
	move.w #0x33, %d1
	bra.s L0169a
L0165e:
	movem.l %d1-%d2/%a0, -(%a7)
	move.w #0x34, %d1
	bra.s L0169a
L01668:
	movem.l %d1-%d2/%a0, -(%a7)
	move.l %d1, %d2
	move.w #0x35, %d1
	bra.s L0169a
L01674:
	movem.l %d1-%d2/%a0, -(%a7)
	move.w #0x38, %d1
	bra.s L0169a
L0167e:
	movem.l %d1-%d2/%a0, -(%a7)
	move.w #0x39, %d1
	bra.s L0169a
L01688:
	movem.l %d1-%d2/%a0, -(%a7)
	move.w #0x37, %d1
	bra.s L0169a
L01692:
	movem.l %d1-%d2/%a0, -(%a7)
	move.w #0x36, %d1
L0169a:
	trap #0
	.short 0x8e	| I$SetStt
	bcs.w L01740
	bra.w L0174c
	.byte 0x48,0xe7,0x60,0x80,0x20,0x41,0x24,0x2f,0x00,0x10,0x32,0x3c,0x00,0x2f,0x4e,0x40
	.byte 0x00,0x8e,0x65,0x00,0x00,0x86,0x20,0x01,0x60,0x00,0x00,0x92,0x48,0xe7,0x60,0x80
	.byte 0x20,0x41,0x24,0x2f,0x00,0x10,0x32,0x3c,0x00,0x3a,0x4e,0x40,0x00,0x8e,0x65,0x00
	.byte 0x00,0x6a,0x60,0x00,0x00,0x72,0x48,0xe7,0x60,0x80,0x20,0x41,0x32,0x3c,0x00,0x00
	.byte 0x4e,0x40,0x00,0x8e,0x65,0x00,0x00,0x54,0x60,0x00,0x00,0x5c,0x48,0xe7,0x60,0x80
	.byte 0x32,0x3c,0x00,0x91,0x60,0x9e,0x48,0xe7,0x60,0x80,0x20,0x41,0x32,0x3c,0x00,0x00
	.byte 0x4e,0x40,0x00,0x8d,0x65,0x34,0x60,0x3e,0x48,0xe7,0x60,0x80,0x32,0x3c,0x00,0x02
L01716:
	trap #0
	.short 0x8d	| I$GetStt
	bcs.s L01740
	move.l %d2, %d0
	bra.s L01752
L01720:
	movem.l %d1-%d2/%a0, -(%a7)
	movea.l %d1, %a0
	move.w #0x90, %d1
	move.w 0x12(%a7), %d2
	trap #0
	.short 0x8d	| I$GetStt
	bcs.s L01740
	bra.s L0174c
L01736:
	movem.l %d1-%d2/%a0, -(%a7)
	move.w #0x5, %d1
	bra.s L01716
L01740:
	move.l %d1, -0x7ff4(%a6)
	movem.l (%a7)+, %d1-%d2/%a0
	moveq #-1,%d0
	rts
L0174c:
	.short 0x203c,0x0000,0x0000	| move.l #0x0, %d0
L01752:
	bcs.s L01740
	movem.l (%a7)+, %d1-%d2/%a0
	rts
L0175a:
	movem.l %d1-%d2/%a0, -(%a7)
	move.w #0x6, %d1
	trap #0
	.short 0x8d	| I$GetStt
	bcc.s L0174c
	cmpi.w #0xd3, %d1
	bne.s L01740
	moveq #1,%d0
	bra.s L01752
L01772:
	movem.l %d1-%d2/%a0, -(%a7)
	movea.l %d1, %a0
	move.w #0x2c, %d1
	trap #0
	.short 0x8d	| I$GetStt
	bcs.s L01740
	move.l %a0, %d0
	bra.s L01752
L01786:
	movem.l %d1-%d6, -(%a7)
	moveq #12,%d2
L0178c:
	move.l 0x20(%a7), %d5
L01790:
	move.w 0x1e(%a7), %d4
	move.w %d1, %d3
	move.w #0x56, %d1
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L017a8
	moveq #0,%d0
L017a2:
	movem.l (%a7)+, %d1-%d6
	rts
L017a8:
	moveq #-1,%d0
	move.l %d1, -0x7ff4(%a6)
	bra.s L017a2
L017b0:
	movem.l %d1-%d6, -(%a7)
	moveq #13,%d2
	move.w 0x26(%a7), %d6
	bra.s L0178c
L017bc:
	movem.l %d1-%d6, -(%a7)
	moveq #10,%d2
	move.l 0x24(%a7), %d6
	bra.s L0178c
L017c8:
	movem.l %d1-%d6, -(%a7)
	moveq #4,%d2
	bra.s L0178c
L017d0:
	movem.l %d1-%d6, -(%a7)
	moveq #17,%d2
	bra.s L01790
L017d8:
	movem.l %d1-%d6, -(%a7)
	moveq #14,%d2
	bra.s L01790
L017e0:
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #7,%d2
L017e6:
	movea.l 0x34(%a7), %a0
L017ea:
	move.w 0x32(%a7), %d7
	move.w 0x2e(%a7), %d6
L017f2:
	move.w 0x2a(%a7), %d5
	move.w 0x26(%a7), %d4
	move.w %d1, %d3
	move.w #0x56, %d1
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L0180e
	moveq #0,%d0
L01808:
	movem.l (%a7)+, %d1-%d7/%a0
	rts
L0180e:
	moveq #-1,%d0
	move.l %d1, -0x7ff4(%a6)
	bra.s L01808
L01816:
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #27,%d2
	bra.s L017e6
L0181e:
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #8,%d2
	bra.s L017e6
L01826:
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #28,%d2
	bra.s L017e6
L0182e:
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #1,%d2
	movea.l 0x2c(%a7), %a0
	bra.s L017f2
L0183a:
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #2,%d2
	movea.l 0x2c(%a7), %a0
	bra.s L017f2
L01846:
	movem.l %d1-%d7/%a0, -(%a7)
	move.w #0x10, %d2
	bra.s L017ea
L01850:
	movem.l %d1-%d2/%a0, -(%a7)
	moveq #89,%d1
	move.w #0x0, %d2
	trap #0
	.short 0x8d	| I$GetStt
	bcs.s L01888
	.short 0x206f,0x0000	| movea.l 0x0(%a7), %a0
	clr.l (%a0)
	move.w %d0, 0x2(%a0)
	movea.l 0x14(%a7), %a0
	move.w %d1, %d0
	ext.l %d0
	move.l %d0, (%a0)
	swap %d1
	ext.l %d1
	movea.l 0x10(%a7), %a0
	clr.l (%a0)
	move.l %d1, (%a0)
	moveq #0,%d0
L01882:
	movem.l (%a7)+, %d1-%d2/%a0
	rts
L01888:
	move.l %d1, -0x7ff4(%a6)
	moveq #-1,%d0
	bra.s L01882
L01890:
	movem.l %d1-%d3, -(%a7)
	moveq #1,%d2
	move.l %d1, %d3
	bra.s L018a0
L0189a:
	movem.l %d1-%d3, -(%a7)
	moveq #2,%d2
L018a0:
	move.w #0x59, %d1
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L018b2
	moveq #0,%d0
L018ac:
	movem.l (%a7)+, %d1-%d3
	rts
L018b2:
	move.l %d1, -0x7ff4(%a6)
	moveq #-1,%d0
	bra.s L018ac
L018ba:
	link.w %a5, #0x0
	movem.l %d1/%a2, -(%a7)
	trap #0
	.short 0x5c	| ?
	bcs.s L018d2
	move.l %a2, %d0
L018ca:
	movem.l (%a7)+, %d1/%a2
	unlk %a5
	rts
L018d2:
	moveq #-1,%d0
	move.l %d1, -0x7ff4(%a6)
	bra.s L018ca
L018da:
	link.w %a5, #0x0
	movem.l %d1/%a0-%a2, -(%a7)
	movea.l %d0, %a0
	move.b %d1, %d0
	bset.b #0x7, %d0
	move.l 0x18(%a7), %d1
	trap #0
	.short 0x01	| F$Load
	bcs.s L018fe
	move.l %a2, %d0
L018f6:
	movem.l (%a7)+, %d1/%a0-%a2
	unlk %a5
	rts
L018fe:
	moveq #-1,%d0
	move.l %d1, -0x7ff4(%a6)
	bra.s L018f6
L01906:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	movem.l %d3-%d4/%a1-%a2, -(%a7)
	movea.l %d0, %a0
	move.l %d1, %d0
	move.l 0x8(%a5), %d1
	move.l 0xc(%a5), %d2
	bset.b #0xf, %d2
	move.l 0x10(%a5), %d3
	move.l 0x14(%a5), %d4
	trap #0
	.short 0x25	| F$DatMod
	bcs.s L01932
	move.l %a2, %d0
L01932:
	movem.l (%a7)+, %d3-%d4/%a1-%a2
	bra.w L02bae
L0193a:
	move.l %a0, -(%a7)
	movea.l %d0, %a0
	eor.b %d1, %d0
	btst.b #0x0, %d0
	bne.s L01998
	btst.b #0x0, %d1
	exg %d1, %a1
	beq.s L01966
	cmpm.b (%a1)+, (%a0)+
	bcs.s L01982
	bhi.s L01974
	tst.b -0x1(%a0)
	bne.s L01966
	bra.s L01990
L0195c:
	tst.b %d0
	beq.s L01990
	cmpi.w #0xff, %d0
	bls.s L01990
L01966:
	move.w (%a0)+, %d0
	cmp.w (%a1)+, %d0
	beq.s L0195c
	bcs.s L0197c
	cmpi.w #0xff, %d0
	bls.s L0198a
L01974:
	moveq #1,%d0
	movea.l (%a7)+, %a0
	exg %d1, %a1
	rts
L0197c:
	cmpi.w #0xff, %d0
	bls.s L0198a
L01982:
	moveq #-1,%d0
	movea.l (%a7)+, %a0
	exg %d1, %a1
	rts
L0198a:
	tst.b -0x2(%a1)
	bne.s L01982
L01990:
	moveq #0,%d0
	movea.l (%a7)+, %a0
	exg %d1, %a1
	rts
L01998:
	exg %d1, %a1
	moveq #0,%d0
L0199c:
	move.b (%a0)+, %d0
	cmp.b (%a1)+, %d0
	dbne d0,L0199c
	bcs.s L01982
	addq.w #0x1, %d0
	movea.l (%a7)+, %a0
	exg %d1, %a1
	rts
L019ae:
	move.l %a0, -(%a7)
	movea.l %d0, %a0
L019b2:
	tst.b (%a0)+
	beq.s L019c2
	tst.b (%a0)+
	beq.s L019c2
	tst.b (%a0)+
	beq.s L019c2
	tst.b (%a0)+
	bne.s L019b2
L019c2:
	suba.l %d0, %a0
	move.l %a0, %d0
	subq.l #0x1, %d0
	movea.l (%a7)+, %a0
	rts
L019cc:
	move.l %a0, -(%a7)
	movea.l %d0, %a0
	exg %d1, %a1
L019d2:
	move.b (%a1)+, (%a0)+
	beq.s L019e2
	move.b (%a1)+, (%a0)+
	beq.s L019e2
	move.b (%a1)+, (%a0)+
	beq.s L019e2
	move.b (%a1)+, (%a0)+
	bne.s L019d2
L019e2:
	movea.l (%a7)+, %a0
	exg %d1, %a1
	rts
	.byte 0x2f,0x08,0x20,0x40,0xc3,0x89,0x4a,0x18,0x67,0x0c,0x4a,0x18,0x67,0x08,0x4a,0x18
	.byte 0x67,0x04,0x4a,0x18,0x66,0xf0,0x11,0x59,0xff,0xff,0x66,0xce,0x60,0xdc,0x2f,0x08
	.byte 0x20,0x40,0xc3,0x89,0x10,0xd9,0x6a,0xfc,0x42,0x10,0x02,0x20,0x00,0x7f,0x20,0x5f
	.byte 0xc3,0x89,0x4e,0x75
L01a1c:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a2, -(%a7)
	movea.l %d0, %a2
	pea.l 0xa.w
	moveq #0,%d1
	move.l %a2, %d0
	bsr.w L01a3e
	addq.l #0x4, %a7
	movem.l -0x8(%a5), %d1/%a2
	unlk %a5
	rts
L01a3e:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4-%d6/%a0/%a2-%a3, -(%a7)
	movea.l %d0, %a2
	movea.l %d1, %a3
	move.l 0x28(%a7), %d4
	moveq #0,%d5
	moveq #0,%d6
L01a52:
	move.b (%a2)+, %d0
	ext.w %d0
	ext.l %d0
	lea.l -0x7abd(%a6), %a0
	move.b (%a0, %d0.l), %d0
	ext.w %d0
	btst.b #0x4, %d0
	bne.s L01a52
	bra.s L01a70
L01a6a:
	addq.l #0x1, %d5
L01a6c:
	addq.l #0x1, %a2
	bra.s L01a80
L01a70:
	move.b -(%a2), %d0
	ext.w %d0
	cmpi.w #0x2b, %d0
	beq.s L01a6c
	cmpi.w #0x2d, %d0
	beq.s L01a6a
L01a80:
	clr.l -0x7ff4(%a6)
	move.l %d4, -(%a7)
	move.l %a3, %d1
	move.l %a2, %d0
	bsr.w L01ae4
	addq.l #0x4, %a7
	move.l %d0, %d6
	cmpi.l #0x100, -0x7ff4(%a6)
	beq.s L01ab0
	tst.l %d5
	beq.s L01aa8
	cmpi.l #0x80000000, %d6
	bhi.s L01ab0
L01aa8:
	cmpi.l #0x7fffffff, %d6
	bls.s L01ace
L01ab0:
	tst.l %d5
	beq.s L01abc
	move.l #0x80000000, %d0
	bra.s L01ac2
L01abc:
	move.l #0x7fffffff, %d0
L01ac2:
	move.l %d0, %d6
	move.l #0x100, -0x7ff4(%a6)
	bra.s L01ad8
L01ace:
	tst.l %d5
	beq.s L01ad8
	move.l %d6, %d0
	neg.l %d0
	move.l %d0, %d6
L01ad8:
	move.l %d6, %d0
	movem.l -0x18(%a5), %d4-%d6/%a0/%a2-%a3
	unlk %a5
	rts
L01ae4:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4-%d7/%a0/%a2-%a3, -(%a7)
	movea.l %d0, %a2
	movea.l %d1, %a3
	move.l 0x2c(%a7), %d4
	moveq #0,%d5
	moveq #0,%d6
L01af8:
	move.b (%a2)+, %d0
	ext.w %d0
	ext.l %d0
	lea.l -0x7abd(%a6), %a0
	move.b (%a0, %d0.l), %d0
	ext.w %d0
	btst.b #0x4, %d0
	bne.s L01af8
	subq.l #0x1, %a2
	move.l %a3, %d0
	beq.s L01b16
	move.l %a2, (%a3)
L01b16:
	moveq #2,%d0
	cmp.l %d4, %d0
	bls.s L01b20
	tst.l %d4
	bne.s L01b4a
L01b20:
	moveq #35,%d0
	cmp.l %d4, %d0
	bcs.s L01b4a
	bra.s L01b5e
L01b28:
	addq.l #0x1, %d5
L01b2a:
	addq.l #0x1, %a2
L01b2c:
	cmpi.b #0x78, 0x1(%a2)
	beq.s L01b3c
	cmpi.b #0x58, 0x1(%a2)
	bne.s L01b54
L01b3c:
	tst.l %d4
	bne.s L01b44
	moveq #16,%d4
	bra.s L01b50
L01b44:
	moveq #16,%d0
	cmp.l %d4, %d0
	beq.s L01b50
L01b4a:
	moveq #0,%d0
	bra.w L01c66
L01b50:
	addq.l #0x2, %a2
	bra.s L01b7a
L01b54:
	tst.l %d4
	bne.s L01b7a
	moveq #8,%d4
	addq.l #0x1, %a2
	bra.s L01b7a
L01b5e:
	move.b (%a2), %d0
	ext.w %d0
	cmpi.w #0xff, %d0
	bhi.s L01b7a
	cmpi.b #0x2b, %d0
	beq.s L01b2a
	cmpi.b #0x2d, %d0
	beq.s L01b28
	cmpi.b #0x30, %d0
	beq.s L01b2c
L01b7a:
	tst.l %d4
	bne.s L01b80
	moveq #10,%d4
L01b80:
	moveq #10,%d0
	cmp.l %d4, %d0
	bcs.w L01c06
	bra.s L01bb2
L01b8a:
	moveq #-1,%d0
	sub.l %d7, %d0
	move.l %d4, %d1
	bsr.w L02566
	cmp.l %d6, %d0
	bcs.s L01ba6
	move.l %d6, %d0
	move.l %d4, %d1
	bsr.w L024f4
	add.l %d7, %d0
	move.l %d0, %d6
	bra.s L01bb0
L01ba6:
	move.l #0x100, -0x7ff4(%a6)
	moveq #-1,%d6
L01bb0:
	addq.l #0x1, %a2
L01bb2:
	move.b (%a2), %d0
	ext.w %d0
	ext.l %d0
	lea.l -0x7abd(%a6), %a0
	move.b (%a0, %d0.l), %d0
	ext.w %d0
	btst.b #0x3, %d0
	beq.w L01c54
	move.b (%a2), %d0
	ext.w %d0
	subi.w #0x30, %d0
	ext.l %d0
	move.l %d0, %d7
	cmp.l %d4, %d0
	bcs.s L01b8a
	bra.w L01c54
L01bde:
	moveq #-1,%d0
	sub.l %d7, %d0
	move.l %d4, %d1
	bsr.w L02566
	cmp.l %d6, %d0
	bcs.s L01bfa
	move.l %d6, %d0
	move.l %d4, %d1
	bsr.w L024f4
	add.l %d7, %d0
	move.l %d0, %d6
	bra.s L01c04
L01bfa:
	move.l #0x100, -0x7ff4(%a6)
	moveq #-1,%d6
L01c04:
	addq.l #0x1, %a2
L01c06:
	move.b (%a2), %d0
	ext.w %d0
	ext.l %d0
	lea.l -0x7abd(%a6), %a0
	move.b (%a0, %d0.l), %d0
	ext.w %d0
	btst.b #0x3, %d0
	beq.s L01c2a
	move.b (%a2), %d0
	ext.w %d0
	subi.w #0x30, %d0
	ext.l %d0
	move.l %d0, %d7
	bra.s L01bde
L01c2a:
	move.b (%a2), %d0
	ext.w %d0
	ext.l %d0
	lea.l -0x7abd(%a6), %a0
	move.b (%a0, %d0.l), %d0
	ext.w %d0
	andi.w #0x6, %d0
	beq.s L01c54
	move.b (%a2), %d0
	ext.w %d0
	andi.w #0xdf, %d0
	ext.l %d0
	moveq #55,%d1
	sub.l %d1, %d0
	move.l %d0, %d7
	cmp.l %d4, %d0
	bcs.s L01bde
L01c54:
	move.l %a3, %d0
	beq.s L01c5a
	move.l %a2, (%a3)
L01c5a:
	tst.l %d5
	beq.s L01c64
	move.l %d6, %d0
	neg.l %d0
	move.l %d0, %d6
L01c64:
	move.l %d6, %d0
L01c66:
	movem.l -0x1c(%a5), %d4-%d7/%a0/%a2-%a3
	unlk %a5
	rts
L01c70:
	link.w %a5, #0x0
	movem.l %d0, -(%a7)
	move.w #0x41, -0x7eae(%a6)
	clr.w -0x7eac(%a6)
	move.w #0x2, -0x7e92(%a6)
	move.w #0x1, -0x7e90(%a6)
	move.w #0x2, -0x7e76(%a6)
	move.w #0x2, -0x7e74(%a6)
	unlk %a5
	rts
L01c9e:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a2-%a4, -(%a7)
	movea.l %d0, %a2
	lea.l -0x7ace(%a6), %a4
	movea.l -0x7ace(%a6), %a3
	bra.s L01d1a
L01cb2:
	move.l 0x4(%a2), %d0
	lsl.l #0x3, %d0
	add.l %a2, %d0
	cmp.l %a3, %d0
	bne.s L01cee
	move.l %a2, (%a4)
	move.l (%a3), (%a2)
	move.l 0x4(%a3), %d0
	add.l %d0, 0x4(%a2)
	moveq #8,%d1
	move.l %a3, %d0
	bsr.w L0215a
	move.l 0x4(%a4), %d0
	lsl.l #0x3, %d0
	add.l %a4, %d0
	cmp.l %a2, %d0
	bne.s L01d22
	move.l 0x4(%a2), %d0
	add.l %d0, 0x4(%a4)
	move.l (%a2), (%a4)
	moveq #8,%d1
	move.l %a3, %d0
	bra.s L01d06
L01cee:
	move.l 0x4(%a3), %d0
	lsl.l #0x3, %d0
	add.l %a3, %d0
	cmp.l %a2, %d0
	bne.s L01d0c
	move.l 0x4(%a2), %d0
	add.l %d0, 0x4(%a3)
	moveq #8,%d1
	move.l %a2, %d0
L01d06:
	bsr.w L0215a
	bra.s L01d22
L01d0c:
	cmpa.l %a2, %a3
	bcc.s L01d16
	move.l %a2, (%a4)
	move.l %a3, (%a2)
	bra.s L01d22
L01d16:
	movea.l %a3, %a4
	movea.l (%a3), %a3
L01d1a:
	move.l %a3, %d0
	bne.s L01cb2
	move.l %a2, (%a4)
	clr.l (%a2)
L01d22:
	movem.l -0x10(%a5), %d1/%a2-%a4
	unlk %a5
	rts
L01d2c:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4/%a2, -(%a7)
	move.l %d0, %d4
	addq.l #0x1, %d4
	cmp.l -0x7b3a(%a6), %d4
	bcc.s L01d42
	move.l -0x7b3a(%a6), %d4
L01d42:
	move.l %d4, %d0
	lsl.l #0x3, %d0
	bsr.w L02b36
	movea.l %d0, %a2
	moveq #-1,%d1
	cmp.l %d0, %d1
	bne.s L01d56
	moveq #0,%d0
	bra.s L01d7a
L01d56:
	move.l -0x7b2a(%a6), %d0
	lsr.l #0x3, %d0
	move.l %d0, 0x4(%a2)
	move.l %a2, %d0
	bsr.w L01c9e
	move.l -0x7b2a(%a6), %d0
	subq.l #0x8, %d0
	move.l %d0, %d1
	move.l %a2, %d0
	addq.l #0x8, %d0
	bsr.w L0215a
	move.l -0x7ac6(%a6), %d0
L01d7a:
	movem.l -0xc(%a5), %d1/%d4/%a2
	unlk %a5
	rts
L01d84:
	link.w %a5, #0x0
	movem.l %d0/%d4-%d5/%a2-%a3, -(%a7)
	move.l %d0, %d4
	move.l %d4, %d0
	addq.l #0x7, %d0
	lsr.l #0x3, %d0
	move.l %d0, %d5
	tst.l -0x7ac6(%a6)
	bne.s L01d9e
	bsr.s L01dea
L01d9e:
	movea.l -0x7ac6(%a6), %a3
	bra.s L01dbc
L01da4:
	cmpa.l -0x7ac6(%a6), %a2
	bne.s L01dba
	move.l %d5, %d0
	bsr.w L01d2c
	movea.l %d0, %a2
	tst.l %d0
	bne.s L01dba
	moveq #0,%d0
	bra.s L01de0
L01dba:
	movea.l %a2, %a3
L01dbc:
	movea.l (%a3), %a2
	cmp.l 0x4(%a2), %d5
	bhi.s L01da4
	cmp.l 0x4(%a2), %d5
	bne.s L01dce
	move.l (%a2), (%a3)
	bra.s L01dda
L01dce:
	sub.l %d5, 0x4(%a2)
	move.l 0x4(%a2), %d0
	lsl.l #0x3, %d0
	adda.l %d0, %a2
L01dda:
	move.l %a3, -0x7ac6(%a6)
	move.l %a2, %d0
L01de0:
	movem.l -0x10(%a5), %d4-%d5/%a2-%a3
	unlk %a5
	rts
L01dea:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a0, -(%a7)
	subq.l #0x4, %a7
	lea.l -0x7ad6(%a6), %a0
	move.l %a0, -0x7ac6(%a6)
	moveq #4,%d1
	moveq #124,%d0
	bsr.w L029a8
	bge.s L01e08
	addq.l #0x7, %d0
L01e08:
	asr.l #0x3, %d0
	move.l %d0, (%a7)
	cmp.l -0x7ac2(%a6), %d0
	bls.s L01e16
	move.l (%a7), -0x7ac2(%a6)
L01e16:
	move.l -0x7ac2(%a6), %d0
	move.l %d0, -0x7b36(%a6)
	move.l %d0, -0x7b3a(%a6)
	addq.l #0x4, %a7
	movem.l -0x8(%a5), %d1/%a0
	unlk %a5
	rts
L01e2e:
	link.w %a5, #0x0
	movem.l %d0/%d4/%a2, -(%a7)
	move.l %d0, %d4
	tst.l %d4
	bne.s L01e40
	moveq #0,%d0
	bra.s L01e62
L01e40:
	addq.l #0x8, %d4
	move.l %d4, %d0
	bsr.w L01d84
	movea.l %d0, %a2
	tst.l %d0
	beq.s L01e60
	move.l %d4, %d0
	addq.l #0x7, %d0
	lsr.l #0x3, %d0
	move.l %d0, 0x4(%a2)
	move.l #0x8765abcd, (%a2)
	addq.l #0x8, %a2
L01e60:
	move.l %a2, %d0
L01e62:
	movem.l -0x8(%a5), %d4/%a2
	unlk %a5
	rts
L01e6c:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4-%d7/%a0/%a2-%a4, -(%a7)
	movea.l %d0, %a2
	move.l %d1, %d4
	move.l 0x30(%a7), %d5
	lea.l -0xc(%a7), %a7
	move.l %a2, %d0
	bne.s L01e8e
	move.l %d4, %d0
	bsr.w L01d84
	bra.w L01fc6
L01e8e:
	tst.l %d4
	bne.s L01e9c
	move.l %d5, %d1
	move.l %a2, %d0
	bsr.w L0203a
	bra.s L01ea8
L01e9c:
	move.l %d5, %d1
	move.l %a2, %d0
	bsr.w L021ea
	tst.l %d0
	bne.s L01eae
L01ea8:
	moveq #0,%d0
	bra.w L01fc6
L01eae:
	movea.l %a2, %a3
	move.l %d5, %d0
	addq.l #0x7, %d0
	lsr.l #0x3, %d0
	move.l %d0, %d7
	move.l %d4, %d0
	addq.l #0x7, %d0
	lsr.l #0x3, %d0
	move.l %d0, 0x8(%a7)
	cmp.l 0x8(%a7), %d7
	bcs.s L01eea
	cmp.l 0x8(%a7), %d7
	bls.w L01f62
	move.l %d7, %d0
	sub.l 0x8(%a7), %d0
	lsl.l #0x3, %d0
	move.l %d0, %d1
	move.l 0x8(%a7), %d0
	lsl.l #0x3, %d0
	add.l %a3, %d0
	bsr.w L0203a
	bra.w L01f62
L01eea:
	movea.l -0x7ac6(%a6), %a4
	bra.s L01ef2
L01ef0:
	movea.l (%a4), %a4
L01ef2:
	cmpa.l %a4, %a3
	bls.s L01efc
	cmpa.l (%a4), %a3
	bcs.s L01f04
	bra.s L01f00
L01efc:
	cmpa.l (%a4), %a3
	bcc.s L01ef0
L01f00:
	cmpa.l (%a4), %a4
	bcs.s L01ef0
L01f04:
	move.l (%a4), %d6
	move.l %d7, %d0
	lsl.l #0x3, %d0
	add.l %a3, %d0
	cmp.l %d6, %d0
	bne.s L01f66
	movea.l %d6, %a0
	move.l 0x4(%a0), %d0
	add.l %d7, %d0
	cmp.l 0x8(%a7), %d0
	bcs.s L01f66
	movea.l %d6, %a0
	move.l 0x4(%a0), %d0
	add.l %d7, %d0
	cmp.l 0x8(%a7), %d0
	bls.s L01f5a
	movea.l %d6, %a0
	move.l 0x8(%a7), %d0
	lsl.l #0x3, %d0
	move.l (%a0), (%a3, %d0.l)
	movea.l %d6, %a0
	move.l 0x4(%a0), %d0
	add.l %d7, %d0
	sub.l 0x8(%a7), %d0
	move.l 0x8(%a7), %d1
	lsl.l #0x3, %d1
	move.l %d0, 0x4(%a3, %d1.l)
	move.l 0x8(%a7), %d0
	lsl.l #0x3, %d0
	add.l %a3, %d0
	move.l %d0, (%a4)
	bra.s L01f5e
L01f5a:
	movea.l %d6, %a0
	move.l (%a0), (%a4)
L01f5e:
	move.l %a4, -0x7ac6(%a6)
L01f62:
	move.l %a3, %d0
	bra.s L01fc6
L01f66:
	move.l (%a3), (%a7)
	move.l 0x4(%a3), 0x4(%a7)
	move.l %d5, %d1
	move.l %a3, %d0
	bsr.w L0215a
	movea.l %d0, %a4
	move.l %d4, %d0
	bsr.w L01d84
	move.l %d0, %d6
	beq.s L01fba
	movea.l %d6, %a0
	move.l (%a7), (%a0)
	move.l 0x4(%a7), 0x4(%a0)
	move.l %d7, %d0
	subq.l #0x1, %d0
	lsl.l #0x3, %d0
	move.l %d0, -(%a7)
	move.l %a3, %d0
	addq.l #0x8, %d0
	move.l %d0, %d1
	move.l %d6, %d0
	addq.l #0x8, %d0
	bsr.w L0232c
	addq.l #0x4, %a7
	move.l %a4, %d0
	beq.s L01fc4
	cmpa.l %d6, %a4
	bcs.s L01fbe
	move.l 0x8(%a7), %d0
	lsl.l #0x3, %d0
	add.l %d6, %d0
	cmp.l %a4, %d0
	bhi.s L01fc4
	bra.s L01fbe
L01fba:
	move.l %a4, %d0
	beq.s L01fc4
L01fbe:
	move.l %a4, %d0
	bsr.w L022bc
L01fc4:
	move.l %d6, %d0
L01fc6:
	lea.l 0xc(%a7), %a7
	movem.l -0x20(%a5), %d4-%d7/%a0/%a2-%a4
	unlk %a5
	rts
L01fd4:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4/%a0/%a2-%a3, -(%a7)
	movea.l %d0, %a2
	move.l %d1, %d4
	move.l %a2, %d0
	bne.s L01fec
	move.l %d4, %d0
	bsr.w L01e2e
	bra.s L02030
L01fec:
	move.l %a2, %d0
	btst.b #0x0, %d0
	bne.s L02004
	move.l %a2, %d0
	subq.l #0x8, %d0
	movea.l %d0, %a3
	movea.l %d0, %a0
	cmpi.l #0x8765abcd, (%a0)
	beq.s L02008
L02004:
	moveq #0,%d0
	bra.s L02030
L02008:
	move.l 0x4(%a3), %d0
	lsl.l #0x3, %d0
	move.l %d0, -(%a7)
	addq.l #0x8, %d4
	move.l %d4, %d1
	move.l %a3, %d0
	bsr.w L01e6c
	addq.l #0x4, %a7
	movea.l %d0, %a3
	tst.l %d0
	beq.s L0202e
	move.l %d4, %d0
	addq.l #0x7, %d0
	lsr.l #0x3, %d0
	move.l %d0, 0x4(%a3)
	addq.l #0x8, %a3
L0202e:
	move.l %a3, %d0
L02030:
	movem.l -0x10(%a5), %d4/%a0/%a2-%a3
	unlk %a5
	rts
L0203a:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4/%a2-%a3, -(%a7)
	movea.l %d0, %a2
	move.l %d1, %d4
	move.l %d4, %d1
	move.l %a2, %d0
	bsr.w L021ea
	tst.l %d0
	beq.s L02066
	move.l %d4, %d1
	move.l %a2, %d0
	bsr.w L0215a
	movea.l %d0, %a3
	tst.l %d0
	beq.s L02066
	move.l %a3, %d0
	bsr.w L022bc
L02066:
	movem.l -0xc(%a5), %d4/%a2-%a3
	unlk %a5
	rts
L02070:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a0/%a2-%a3, -(%a7)
	movea.l %d0, %a2
	move.l %a2, %d0
	beq.s L020a2
	move.l %a2, %d0
	btst.b #0x0, %d0
	bne.s L020a2
	move.l %a2, %d0
	subq.l #0x8, %d0
	movea.l %d0, %a3
	movea.l %d0, %a0
	cmpi.l #0x8765abcd, (%a0)
	bne.s L020a2
	move.l 0x4(%a3), %d0
	lsl.l #0x3, %d0
	move.l %d0, %d1
	move.l %a3, %d0
	bsr.s L0203a
L020a2:
	movem.l -0x10(%a5), %d1/%a0/%a2-%a3
	unlk %a5
	rts
L020ac:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4, -(%a7)
	move.l %d0, %d4
	tst.l -0x7ac6(%a6)
	bne.s L020c0
	bsr.w L01dea
L020c0:
	tst.l %d4
	bge.s L020ce
	move.l #0x80000000, -0x7b36(%a6)
	bra.s L02100
L020ce:
	tst.l %d4
	bge.s L020d4
	addq.l #0x7, %d4
L020d4:
	asr.l #0x3, %d4
	cmp.l -0x7ac2(%a6), %d4
	bcs.s L02100
	move.l %d4, %d0
	add.l -0x7ac2(%a6), %d0
	subq.l #0x1, %d0
	move.l -0x7ac2(%a6), %d1
	bsr.w L02566
	move.l %d0, -0x7b36(%a6)
	move.l -0x7ac2(%a6), %d0
	move.l -0x7b36(%a6), %d1
	bsr.w L024f4
	move.l %d0, -0x7b36(%a6)
L02100:
	movem.l -0x8(%a5), %d1/%d4
	unlk %a5
	rts
L0210a:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4, -(%a7)
	move.l %d0, %d4
	tst.l -0x7ac6(%a6)
	bne.s L0211e
	bsr.w L01dea
L0211e:
	tst.l %d4
	bge.s L02124
	addq.l #0x7, %d4
L02124:
	asr.l #0x3, %d4
	cmp.l -0x7ac2(%a6), %d4
	bcs.s L02150
	move.l %d4, %d0
	add.l -0x7ac2(%a6), %d0
	subq.l #0x1, %d0
	move.l -0x7ac2(%a6), %d1
	bsr.w L02566
	move.l %d0, -0x7b3a(%a6)
	move.l -0x7ac2(%a6), %d0
	move.l -0x7b3a(%a6), %d1
	bsr.w L024f4
	move.l %d0, -0x7b3a(%a6)
L02150:
	movem.l -0x8(%a5), %d1/%d4
	unlk %a5
	rts
L0215a:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4/%a0/%a2-%a4, -(%a7)
	movea.l %d0, %a2
	move.l %d1, %d4
	movea.l %a2, %a4
	move.l %d4, %d0
	addq.l #0x7, %d0
	lsr.l #0x3, %d0
	move.l %d0, %d4
	movea.l -0x7ac6(%a6), %a3
	bra.s L02178
L02176:
	movea.l (%a3), %a3
L02178:
	cmpa.l %a3, %a2
	bls.s L02182
	cmpa.l (%a3), %a2
	bcs.s L0218a
	bra.s L02186
L02182:
	cmpa.l (%a3), %a2
	bcc.s L02176
L02186:
	cmpa.l (%a3), %a3
	bcs.s L02176
L0218a:
	move.l %d4, %d0
	lsl.l #0x3, %d0
	add.l %a2, %d0
	cmp.l (%a3), %d0
	bne.s L021a6
	movea.l (%a3), %a0
	move.l 0x4(%a0), %d0
	add.l %d4, %d0
	move.l %d0, 0x4(%a2)
	movea.l (%a3), %a0
	move.l (%a0), (%a2)
	bra.s L021ac
L021a6:
	move.l %d4, 0x4(%a2)
	move.l (%a3), (%a2)
L021ac:
	move.l 0x4(%a3), %d0
	lsl.l #0x3, %d0
	add.l %a3, %d0
	cmp.l %a2, %d0
	bne.s L021c6
	move.l 0x4(%a2), %d0
	add.l %d0, 0x4(%a3)
	move.l (%a2), (%a3)
	movea.l %a3, %a4
	bra.s L021c8
L021c6:
	move.l %a2, (%a3)
L021c8:
	move.l %a3, -0x7ac6(%a6)
	move.l -0x7b36(%a6), %d0
	subq.l #0x1, %d0
	cmp.l 0x4(%a4), %d0
	bhi.s L021dc
	movea.l %a4, %a0
	bra.s L021de
L021dc:
	suba.l %a0, %a0
L021de:
	move.l %a0, %d0
	movem.l -0x14(%a5), %d4/%a0/%a2-%a4
	unlk %a5
	rts
L021ea:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4/%a2-%a4, -(%a7)
	movea.l %d0, %a2
	move.l %d1, %d4
	tst.l -0x7ac6(%a6)
	beq.s L02234
	move.l %a2, %d0
	beq.s L02234
	move.l %a2, %d0
	btst.b #0x0, %d0
	bne.s L02234
	move.l %d4, %d0
	addq.l #0x7, %d0
	lsr.l #0x3, %d0
	lsl.l #0x3, %d0
	add.l %a2, %d0
	movea.l %d0, %a4
	movea.l -0x7ace(%a6), %a3
	bra.s L02230
L0221a:
	cmpa.l %a3, %a2
	bls.s L0222e
	move.l 0x4(%a3), %d0
	lsl.l #0x3, %d0
	add.l %a3, %d0
	cmp.l %a4, %d0
	bcs.s L0222e
	moveq #1,%d0
	bra.s L02236
L0222e:
	movea.l (%a3), %a3
L02230:
	move.l %a3, %d0
	bne.s L0221a
L02234:
	moveq #0,%d0
L02236:
	movem.l -0x10(%a5), %d4/%a2-%a4
	unlk %a5
	rts
L02240:
	link.w %a5, #0x0
	movem.l %d0-%d2/%d4-%d6/%a2, -(%a7)
	move.l %d0, %d4
	move.l %d1, %d5
	moveq #1,%d1
	move.l %d1, %d2
	move.l %d4, %d0
	move.l %d5, %d1
	bsr.w L024f4
	addq.l #0x8, %d0
	move.l %d0, %d6
	move.l %d2, %d1
	bsr.s L02284
	movea.l %d0, %a2
	tst.l %d0
	beq.s L02278
	move.l %d6, %d0
	addq.l #0x7, %d0
	lsr.l #0x3, %d0
	move.l %d0, 0x4(%a2)
	move.l #0x8765abcd, (%a2)
	addq.l #0x8, %a2
L02278:
	move.l %a2, %d0
	movem.l -0x14(%a5), %d2/%d4-%d6/%a2
	unlk %a5
	rts
L02284:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4-%d6/%a2, -(%a7)
	move.l %d0, %d4
	move.l %d1, %d5
	move.l %d4, %d0
	move.l %d5, %d1
	bsr.w L024f4
	move.l %d0, %d6
	bsr.w L01d84
	movea.l %d0, %a2
	tst.l %d0
	beq.s L022b0
	move.l %d6, -(%a7)
	moveq #0,%d1
	move.l %a2, %d0
	bsr.w L0243e
	addq.l #0x4, %a7
L022b0:
	move.l %a2, %d0
	movem.l -0x10(%a5), %d4-%d6/%a2
	unlk %a5
	rts
L022bc:
	link.w %a5, #0x0
	movem.l %d0-%d1/%d4/%a0/%a2-%a4, -(%a7)
	movea.l %d0, %a2
	move.l 0x4(%a2), %d0
	addq.l #0x1, %d0
	cmp.l -0x4(%a2), %d0
	bne.s L02322
	move.l %a2, %d0
	subq.l #0x8, %d0
	movea.l %d0, %a4
	lea.l -0x7ace(%a6), %a0
	move.l %a0, %d4
	movea.l -0x7ace(%a6), %a3
	bra.s L022ec
L022e4:
	cmpa.l %a4, %a3
	beq.s L022f0
	move.l %a3, %d4
	movea.l (%a3), %a3
L022ec:
	move.l %a3, %d0
	bne.s L022e4
L022f0:
	move.l %a3, %d0
	beq.s L02322
	movea.l %d4, %a0
	move.l (%a3), (%a0)
	move.l -0x7ac6(%a6), %d4
	bra.s L02302
L022fe:
	movea.l %d4, %a0
	move.l (%a0), %d4
L02302:
	movea.l %d4, %a0
	cmpa.l (%a0), %a2
	bne.s L022fe
	cmpa.l -0x7ac6(%a6), %a2
	bne.s L02312
	move.l %d4, -0x7ac6(%a6)
L02312:
	movea.l %d4, %a0
	move.l (%a2), (%a0)
	move.l %a3, %d1
	move.l 0x4(%a3), %d0
	lsl.l #0x3, %d0
	bsr.w L02b50
L02322:
	movem.l -0x18(%a5), %d1/%d4/%a0/%a2-%a4
	unlk %a5
	rts
L0232c:
	link.w %a5, #0x0
	movem.l %d0-%d2/%a0-%a2, -(%a7)
	movea.l %d0, %a0
	movea.l %d1, %a2
	move.l 0x8(%a5), %d2
	beq.s L02340
	bsr.s L0234a
L02340:
	movem.l -0x18(%a5), %d0-%d2/%a0-%a2
	unlk %a5
	rts
L0234a:
	tst.l %d2
	beq.s L02398
	cmpa.l %a2, %a0
	bhi.s L0239a
	beq.s L02398
	move.w %a2, %d0
	btst.b #0x0, %d0
	beq.s L02360
	move.b (%a2)+, (%a0)+
	subq.l #0x1, %d2
L02360:
	move.w %a0, %d0
	btst.b #0x0, %d0
	bne.s L0238c
	lsr.l #0x1, %d2
	bcc.s L02372
	bsr.s L02372
	move.b (%a2)+, (%a0)+
	rts
L02372:
	lsr.l #0x1, %d2
	bcc.s L0237c
	move.w (%a2)+, (%a0)+
	bra.s L0237c
L0237a:
	move.l (%a2)+, (%a0)+
L0237c:
	dbf d2,L0237a
	addq.w #0x1, %d2
	subq.l #0x1, %d2
	bcc.s L0237a
	moveq #0,%d2
	rts
L0238a:
	move.b (%a2)+, (%a0)+
L0238c:
	dbf d2,L0238a
	addq.w #0x1, %d2
	subq.l #0x1, %d2
	bcc.s L0238a
	moveq #0,%d2
L02398:
	rts
L0239a:
	adda.l %d2, %a2
	adda.l %d2, %a0
	move.w %a2, %d0
	btst.b #0x0, %d0
	beq.s L023aa
	move.b -(%a2), -(%a0)
	subq.l #0x1, %d2
L023aa:
	move.w %a0, %d0
	btst.b #0x0, %d0
	bne.s L023d6
	lsr.l #0x1, %d2
	bcc.s L023bc
	bsr.s L023bc
	move.b -(%a2), -(%a0)
	rts
L023bc:
	lsr.l #0x1, %d2
	bcc.s L023c6
	move.w -(%a2), -(%a0)
	bra.s L023c6
L023c4:
	move.l -(%a2), -(%a0)
L023c6:
	dbf d2,L023c4
	addq.w #0x1, %d2
	subq.l #0x1, %d2
	bcc.s L023c4
	moveq #0,%d2
	rts
L023d4:
	move.b -(%a2), -(%a0)
L023d6:
	dbf d2,L023d4
	addq.w #0x1, %d2
	subq.l #0x1, %d2
	bcc.s L023d4
	moveq #0,%d2
	rts
L023e4:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a0, -(%a7)
	move.l (%a7), %d0
	lea.l -0x7abd(%a6), %a0
	move.b (%a0, %d0.l), %d1
	ext.w %d1
	btst.b #0x2, %d1
	beq.s L02406
	andi.l #0xdf, %d0
	bra.s L02408
L02406:
	move.l (%a7), %d0
L02408:
	movem.l -0x8(%a5), %d1/%a0
	unlk %a5
	rts
L02412:
	link.w %a5, #0x0
	movem.l %d0-%d1/%a0, -(%a7)
	move.l (%a7), %d0
	lea.l -0x7abd(%a6), %a0
	move.b (%a0, %d0.l), %d1
	ext.w %d1
	btst.b #0x1, %d1
	beq.s L02432
	bset.b #0x5, %d0
	bra.s L02434
L02432:
	move.l (%a7), %d0
L02434:
	movem.l -0x8(%a5), %d1/%a0
	unlk %a5
	rts
L0243e:
	link.w %a5, #0x0
	movem.l %d0/%d2/%a0, -(%a7)
	movea.l %d0, %a0
	move.l 0x8(%a5), %d2
	cmpi.l #0xc, %d2
	bcc.s L02464
	subq.w #0x1, %d2
	bcs.w L024ea
L0245a:
	move.b %d1, (%a0)+
	dbf d2,L0245a
	bra.w L024ea
L02464:
	move.l %d1, -(%a7)
	asl.w #0x8, %d1
	move.b 0x3(%a7), %d1
	addq.l #0x4, %a7
	btst.b #0x0, %d0
	beq.s L0247a
	move.b %d1, (%a0)+
	subq.l #0x1, %d2
	move.l %a0, %d0
L0247a:
	btst.b #0x1, %d0
	beq.s L02484
	move.w %d1, (%a0)+
	subq.l #0x2, %d2
L02484:
	move.w %d1, %d0
	swap %d1
	move.w %d0, %d1
	moveq #96,%d0
	cmp.l %d0, %d2
	bcs.s L024ce
	move.l %d2, %d0
	.short 0xc47c,0x001f	| and.w #0x1f, %d2
	eor.w %d2, %d0
	lea.l (%a0, %d0.l), %a0
	movem.l %d3-%d7/%a0-%a2, -(%a7)
	move.l %d1, %d3
	move.l %d1, %d4
	move.l %d1, %d5
	move.l %d1, %d6
	move.l %d1, %d7
	movea.l %d1, %a1
	movea.l %d1, %a2
	lsr.l #0x5, %d0
	subq.l #0x1, %d0
L024b2:
	movem.l %d1/%d3-%d7/%a1-%a2, -(%a0)
	dbf d0,L024b2
	addq.w #0x1, %d0
	subq.l #0x1, %d0
	bcc.s L024b2
	movem.l (%a7)+, %d3-%d7/%a0-%a2
	move.w %d2, %d0
	beq.s L024ea
	lsr.w #0x2, %d0
	bne.s L024d2
	bra.s L024da
L024ce:
	move.w %d2, %d0
	lsr.w #0x2, %d0
L024d2:
	subq.w #0x1, %d0
L024d4:
	move.l %d1, (%a0)+
	dbf d0,L024d4
L024da:
	btst.b #0x1, %d2
	beq.s L024e2
	move.w %d1, (%a0)+
L024e2:
	btst.b #0x0, %d2
	beq.s L024ea
	move.b %d1, (%a0)
L024ea:
	movem.l -0xc(%a5), %d0/%d2/%a0
	unlk %a5
	rts
L024f4:
	movem.l %d2-%d4, -(%a7)
	move.l %d0, %d2
	move.l %d0, %d3
	swap %d3
	move.l %d1, %d4
	swap %d4
	mulu.w %d1, %d0
	mulu.w %d3, %d1
	mulu.w %d4, %d2
	mulu.w %d4, %d3
	swap %d0
	add.w %d1, %d0
	moveq #0,%d4
	addx.l %d4, %d3
	add.w %d2, %d0
	addx.l %d4, %d3
	swap %d0
	clr.w %d1
	swap %d1
	clr.w %d2
	swap %d2
	add.l %d2, %d1
	add.l %d3, %d1
	tst.l %d0
	movem.l (%a7)+, %d2-%d4
	rts
	.byte 0x2f,0x02,0x74,0x00,0x4a,0x80,0x6a,0x04,0x44,0x80,0x74,0x03,0x4a,0x81,0x6a,0x06
	.byte 0x44,0x81,0x0a,0x02,0x00,0x01,0x61,0x22,0xe2,0x0a,0x64,0x02,0x44,0x80,0xe2,0x0a
	.byte 0x64,0x02,0x44,0x81,0x24,0x1f,0x4a,0x80,0x4e,0x75,0x61,0xd4,0xc1,0x41,0x4a,0x80
	.byte 0x4e,0x75,0x61,0x06,0xc1,0x41,0x4a,0x80,0x4e,0x75
L02566:
	movem.l %d2-%d4, -(%a7)
	move.l %d1, %d2
	bne.s L02574
	divs.w #0x0, %d0
	bra.s L025e2
L02574:
	subq.l #0x1, %d1
	beq.s L025e2
	move.l %d1, %d4
	move.l %d0, %d1
	cmp.l %d1, %d2
	bcs.s L0258c
	beq.s L02586
	moveq #0,%d0
	bra.s L025e2
L02586:
	moveq #1,%d0
	sub.l %d2, %d1
	bra.s L025e2
L0258c:
	move.l %d2, %d3
	bmi.s L02586
	and.l %d4, %d3
	bne.s L025a6
	lsr.l #0x1, %d2
	moveq #-1,%d3
L02598:
	lsr.l #0x1, %d2
	dbcs d3,L02598
	neg.l %d3
	lsr.l %d3, %d0
	and.l %d4, %d1
	bra.s L025e2
L025a6:
	moveq #0,%d0
	moveq #-1,%d3
L025aa:
	asl.l #0x1, %d2
	bpl.s L025b4
	cmp.l %d1, %d2
	bhi.s L025bc
	bra.s L025c0
L025b4:
	cmp.l %d1, %d2
	dbcc d3,L025aa
	beq.s L025c0
L025bc:
	addq.l #0x1, %d3
	lsr.l #0x1, %d2
L025c0:
	neg.l %d3
	bra.s L025c8
L025c4:
	asl.l #0x1, %d0
	lsr.l #0x1, %d2
L025c8:
	sub.l %d2, %d1
	bcs.s L025dc
L025cc:
	addq.l #0x1, %d0
	dbf d3,L025c4
	bra.s L025e2
L025d4:
	asl.l #0x1, %d0
	lsr.l #0x1, %d2
	add.l %d2, %d1
	bcs.s L025cc
L025dc:
	dbf d3,L025d4
	add.l %d2, %d1
L025e2:
	movem.l (%a7)+, %d2-%d4
	tst.l %d0
	rts
L025ea:
	movea.l (%a7)+, %a5
L025ec:
	subq.l #0x1, %d5
	bcs.s L02652
	move.b (%a0)+, %d0
	beq.s L025ec
	cmpi.b #0xd, %d0
	beq.s L02652
	cmpi.b #0x20, %d0
	beq.s L025ec
	cmpi.b #0x9, %d0
	beq.s L025ec
	cmpi.b #0x2c, %d0
	beq.s L025ec
	addq.l #0x1, %d2
	cmpi.b #0x22, %d0
	beq.s L02644
	cmpi.b #0x27, %d0
	beq.s L02644
	pea.l -0x1(%a0)
L0261e:
	subq.l #0x1, %d5
	bcs.s L02652
	move.b (%a0)+, %d0
	beq.s L025ec
	cmpi.b #0xd, %d0
	beq.s L0263e
	cmpi.b #0x20, %d0
	beq.s L0263e
	cmpi.b #0x9, %d0
	beq.s L0263e
	cmpi.b #0x2c, %d0
	bne.s L0261e
L0263e:
	clr.b -0x1(%a0)
	bra.s L025ec
L02644:
	pea.l (%a0)
L02646:
	subq.l #0x1, %d5
	bcs.s L02652
	move.b (%a0)+, %d1
	cmp.b %d1, %d0
	bne.s L02646
	bra.s L0263e
L02652:
	movea.l %a7, %a0
	pea.l (%a7)
	move.l %d2, -(%a7)
	subq.l #0x1, %d2
	beq.s L0266c
	asl.l #0x2, %d2
L0265e:
	move.l (%a0, %d2.l), %d0
	move.l (%a0), (%a0, %d2.l)
	move.l %d0, (%a0)+
	subq.l #0x8, %d2
	bhi.s L0265e
L0266c:
	jmp (%a5)
L0266e:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	movea.l %d0, %a0
	move.w %d1, %d0
	trap #0
	.short 0x84	| I$Open
	bcs.w L02bb0
	trap #0
	.short 0x8f	| I$Close
	bra.w L02bb8
L0268a:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	movea.l %d0, %a0
	move.w %d1, %d0
	moveq #0,%d2
	trap #0
	.short 0x84	| I$Open
	bra.w L02bae
L026a0:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	trap #0
	.short 0x8f	| I$Close
	bra.w L02bae
	.byte 0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x20,0x40,0x70,0x82,0x74,0x00,0x4e,0x40
	.byte 0x00,0x85,0x60,0x00,0x04,0xf4,0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x20,0x40
	.byte 0x20,0x01,0x22,0x2f,0x00,0x14,0x24,0x2f,0x00,0x18,0x60,0xe2,0x4e,0x55,0x00,0x00
	.byte 0x48,0xe7,0x60,0x80,0x20,0x40,0x30,0x01,0x22,0x2f,0x00,0x14,0x24,0x2f,0x00,0x18
	.byte 0x4e,0x40,0x00,0x83,0x60,0x00,0x04,0xb8,0x4e,0x55,0x00,0x00,0x48,0xe7,0xe0,0x80
	.byte 0x20,0x40,0x30,0x01,0x02,0x41,0x00,0x24,0x00,0x41,0x00,0x03,0x74,0x00,0x4e,0x40
	.byte 0x00,0x83,0x20,0x5f,0x64,0x00,0x04,0x98,0x0c,0x01,0x00,0xda,0x66,0x00,0x04,0x92
	.byte 0x30,0x2f,0x00,0x02,0x6b,0x00,0x04,0x8a,0x02,0x40,0x00,0x07,0x4e,0x40,0x00,0x84
	.byte 0x65,0x00,0x04,0x7e,0x74,0x00,0x72,0x02,0x4e,0x40,0x00,0x8e,0x64,0x00,0x04,0x70
	.byte 0x34,0x01,0x4e,0x40,0x00,0x8f,0x32,0x02,0x60,0x00,0x04,0x66,0x4e,0x55,0x00,0x00
	.byte 0x48,0xe7,0x60,0x80,0x20,0x40,0x30,0x01,0x4e,0x40,0x00,0x87,0x60,0x00,0x04,0x5a
	.byte 0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x20,0x40,0x70,0x02,0x4e,0x40,0x00,0x87
	.byte 0x60,0x00,0x04,0x46,0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x4e,0x40,0x00,0x82
	.byte 0x60,0x00,0x04,0x2c,0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x20,0x41,0x22,0x2d
	.byte 0x00,0x08,0x4e,0x40,0x00,0x89,0x64,0x20
L02798:
	cmpi.w #0xd3, %d1
	bne.w L02bb0
	bra.w L02bb8
L027a4:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	movea.l %d1, %a0
	move.l 0x8(%a5), %d1
	trap #0
	.short 0x8b	| I$ReadLn
	bcs.s L02798
	move.l %d1, %d0
	bra.w L02bae
	.byte 0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x20,0x41,0x22,0x2d,0x00,0x08,0x4e,0x40
	.byte 0x00,0x8a,0x64,0xe6,0x60,0x00,0x03,0xdc,0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80
	.byte 0x20,0x41,0x22,0x2d,0x00,0x08,0x4e,0x40,0x00,0x8c,0x64,0xce,0x60,0x00,0x03,0xc4
L027ee:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.b 0xb(%a5), %d1
	beq.s L02822
	cmpi.b #0x1, %d1
	beq.s L02818
	cmpi.b #0x2, %d1
	beq.s L0280e
	moveq #-53,%d1
L0280a:
	bra.w L02bb0
L0280e:
	moveq #2,%d1
	trap #0
	.short 0x8d	| I$GetStt
	bcc.s L02824
	bra.s L0280a
L02818:
	moveq #5,%d1
	trap #0
	.short 0x8d	| I$GetStt
	bcc.s L02824
	bra.s L0280a
L02822:
	moveq #0,%d2
L02824:
	add.l (%a7), %d2
	move.l %d2, %d1
	trap #0
	.short 0x88	| I$Seek
	bcs.s L0280a
	move.l %d1, %d0
	bra.w L02bae
	.byte 0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x70,0x00,0x4e,0x40,0x00,0x0a,0x60,0x00
	.byte 0x03,0x6a,0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x20,0x6d,0x00,0x08,0x22,0x10
	.byte 0x20,0x40,0x20,0x17,0x4e,0x40,0x00,0x17,0x65,0x00,0x03,0x52,0x20,0x6d,0x00,0x08
	.byte 0x20,0x81,0x60,0x00,0x03,0x50,0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x4e,0x40
	.byte 0x00,0x0f,0x60,0x00,0x03,0x36
L0287a:
	lsl.l #0x8, %d0
	bset.b #0x1f, %d0
L02880:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	trap #0
	.short 0x0a	| F$Sleep
	bra.w L02bae
	.byte 0x4e,0x55,0x00,0x00,0x48,0xe7,0x00,0xc0,0x20,0x41,0x22,0x40,0x22,0x2d,0x00,0x08
	.byte 0x4e,0x40,0x00,0x11,0x65,0x60,0x70,0x00,0x60,0x68,0x4e,0x55,0x00,0x00,0x48,0xe7
	.byte 0xc0,0xc0,0x20,0x40,0x4e,0x40,0x00,0x10,0x64,0x54,0x60,0x4a,0x4e,0x55,0x00,0x00
	.byte 0x48,0xe7,0xc0,0xc0,0x20,0x40,0x22,0x48,0x10,0x19,0x0c,0x00,0x00,0x2f,0x67,0x1a
	.byte 0x0c,0x00,0x00,0x2e,0x66,0x22,0x0c,0x19,0x00,0x2e,0x67,0xfa,0x10,0x21,0x67,0x2e
	.byte 0x0c,0x00,0x00,0x2f,0x66,0x12,0x20,0x49,0x60,0xde,0x10,0x19,0x0c,0x00,0x00,0x2f
	.byte 0x67,0x06,0x0c,0x00,0x00,0x2e,0x67,0xde,0x4e,0x40,0x00,0x10,0x65,0x08,0x4a,0x00
	.byte 0x67,0x0c,0x20,0x49,0x60,0xc2,0x2d,0x41,0x80,0x0c,0x70,0xff,0x60,0x04,0x20,0x09
	.byte 0x90,0x97,0x4c,0xed,0x03,0x02,0xff,0xf4,0x4e,0x5d,0x4e,0x75
L0291c:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	movem.l %d3-%d4/%a1-%a2, -(%a7)
	move.l 0xc(%a5), %d2
	btst.b #0xf, %d2
	beq.s L0293a
	move.l 0x10(%a5), %d3
	move.l 0x14(%a5), %d4
L0293a:
	movea.l %d0, %a0
	move.l %d1, %d0
	move.l 0x8(%a5), %d1
	trap #0
	.short 0x25	| F$DatMod
	bcs.s L0294a
	move.l %a2, %d0
L0294a:
	movem.l (%a7)+, %d3-%d4/%a1-%a2
	bra.w L02bae
	.byte 0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x20,0x40,0x4e,0x40,0x00,0x1a,0x65,0x00
	.byte 0x02,0x4e,0x20,0x01,0x60,0x00,0x02,0x46,0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80
	.byte 0x20,0x40,0x4e,0x40,0x00,0x1f,0x65,0x00,0x02,0x36,0x20,0x01,0x60,0x00,0x02,0x2e
	.byte 0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x20,0x6d,0x00,0x08,0x4e,0x40,0x00,0x18
	.byte 0x60,0x00,0x02,0x1a,0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x20,0x40,0x4e,0x40
	.byte 0x00,0x26,0x60,0x00,0x02,0x08
L029a8:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	bset.b #0x1f, %d1
	bra.s L029c2
L029b6:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x8(%a5), %d2
L029c2:
	trap #0
	.short 0x27	| F$SetSys
	bcs.w L02bb0
	move.l %d2, %d0
	bra.w L02bae
	.byte 0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x4e,0x40,0x00,0x0b,0x60,0x00,0x01,0xd0
	.byte 0x4e,0x55,0x00,0x00,0x4e,0x40,0x00,0x52,0x4e,0x5d,0x4e,0x75	| NU\000\000N@\000RN]Nu
L029ec:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	move.l %a1, -(%a7)
	movea.l 0x8(%a5), %a0
	movea.l 0xc(%a5), %a1
	trap #0
	.short 0x1b	| F$CpyMem
	movea.l (%a7)+, %a1
	bra.w L02bae
L02a08:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	movea.l %d0, %a0
	move.w %d1, %d0
	movem.l %a1-%a2, -(%a7)
	trap #0
	.short 0x00	| F$Link
	bcs.s L02a20
	move.l %a2, %d0
L02a20:
	movem.l (%a7)+, %a1-%a2
	bra.w L02bae
	.byte 0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x20,0x40,0x30,0x01,0x48,0xe7,0x00,0x60
	.byte 0x4e,0x40,0x00,0x01,0x60,0xde,0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x2f,0x0a
	.byte 0x24,0x40,0x4e,0x40,0x00,0x02,0x24,0x5f,0x60,0x00,0x01,0x5c
L02a54:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	movea.l %d0, %a0
	move.w %d1, %d0
	trap #0
	.short 0x1d	| F$UnLoad
	bra.w L02bae
	.byte 0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x22,0x00,0x66,0x06,0x72,0xcb,0x60,0x00
	.byte 0x01,0x38,0x52,0x81,0xc2,0x3c,0x00,0xfe,0x24,0x2e,0x84,0xd2,0x94,0x81,0x65,0x10
	.byte 0x20,0x2e,0x84,0xce,0xd3,0xae,0x84,0xce,0x93,0xae,0x84,0xd2,0x60,0x00,0x00,0x82
	.byte 0x20,0x2e,0x85,0xc4,0xb0,0x81,0x62,0x02,0x20,0x01,0x20,0x4a,0x4e,0x40,0x00,0x28
	.byte 0xc5,0x48,0x65,0x00,0x01,0x04,0x2d,0x48,0x84,0xce,0x2d,0x40,0x84,0xd2,0xd1,0xae
	.byte 0x80,0x10,0x60,0xbe,0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x22,0x00,0x52,0x81
	.byte 0xc2,0x3c,0x00,0xfe,0x24,0x01,0xd2,0xae,0x80,0x04,0x65,0x12,0xb2,0xae,0x80,0x08
	.byte 0x64,0x0c,0x20,0x2e,0x80,0x04,0x2d,0x41,0x80,0x04,0x22,0x02,0x60,0x32,0x72,0xcf
	.byte 0x60,0x00,0x00,0xc6,0x4e,0x55,0x00,0x00,0x48,0xe7,0x60,0x80,0x52,0x80,0xc0,0x3c
	.byte 0x00,0xfe,0x22,0x00,0xd0,0xae,0x80,0x14,0x20,0x49,0x4e,0x40,0x00,0x07,0xc3,0x48
	.byte 0x65,0x00,0x00,0xa6,0x2d,0x40,0x80,0x14,0xd3,0xae,0x80,0x10,0x20,0x08,0x90,0x81
	.byte 0x20,0x40,0x74,0x00,0xe4,0x89,0x64,0x06,0x30,0xc2,0x60,0x02,0x20,0xc2,0x51,0xc9
	.byte 0xff,0xfc,0x52,0x41,0x53,0x81,0x64,0xf4,0x20,0x00,0x60,0x00,0x00,0x7a
L02b36:
	link.w %a5, #0xfffc
	move.l %a2, (%a7)
	trap #0
	.short 0x28	| F$SRqMem
	bcs.s L02b5e
	move.l %d0, -0x7b2a(%a6)
	move.l %a2, %d0
L02b48:
	movea.l -0x4(%a5), %a2
	unlk %a5
	rts
L02b50:
	link.w %a5, #0xfffc
	move.l %a2, (%a7)
	movea.l %d1, %a2
	trap #0
	.short 0x29	| F$SRtMem
	bcc.s L02b48
L02b5e:
	moveq #-1,%d0
	move.l %d1, -0x7ff4(%a6)
	bra.s L02b48
L02b66:
	link.w %a5, #0x0
	movem.l %d1-%d2/%a0, -(%a7)
	lea.l L02b82(%pc), %a0
	move.l %d0, -0x7b26(%a6)
	bne.s L02b7a
	movea.l %d0, %a0
L02b7a:
	trap #0
	.short 0x09	| F$Icpt
	bra.w L02bae
L02b82:
	.byte 0x20,0x01,0x20,0x6e,0x84,0xda,0x4e,0x90,0x4e,0x40,0x00,0x1e
L02b8e:
	link.w %a5, #0x0
	move.l %d1, -(%a7)
	move.l %d0, %d1
	moveq #0,%d0
	trap #0
	.short 0x57	| ?
	bcs.s L02ba6
	moveq #0,%d0
L02ba0:
	move.l (%a7)+, %d1
	unlk %a5
	rts
L02ba6:
	move.l %d1, -0x7ff4(%a6)
	moveq #-1,%d0
	bra.s L02ba0
L02bae:
	bcc.s L02bbc
L02bb0:
	move.l %d1, -0x7ff4(%a6)
	moveq #-1,%d0
	bra.s L02bbc
L02bb8:
	bcs.s L02bb0
	moveq #0,%d0
L02bbc:
	movem.l -0xc(%a5), %d1-%d2/%a0
	unlk %a5
	rts
L02bc6:
	link.w %a5, #0x0
	move.l %d0, %d1
	bsr.w L02bec
	bsr.w L02bee
	bra.s L02bde
L02bd6:
	link.w %a5, #0x0
	.short 0x4afc	| illegal #0x4afc
L02bdc:
	move.l %d0, %d1
L02bde:
	trap #0
	.short 0x06	| F$Exit
	add.l -0x2153(%a5), %d7
L02be6:
	ori.b #0x1, %ccr
	rts
L02bec:
	rts
L02bee:
	rts
