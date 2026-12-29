ss_abort:			| 0x00334
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x10(%a7), %d0
	moveq #49,%d1
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L0034e
	move.l 0x60a.w, %d0
L00348:
	movem.l (%a7)+, %d1-%d2/%a0
	rts
L0034e:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L00348

ss_cont:			| 0x00356
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x10(%a7), %d0
	moveq #55,%d1
	trap #0
	.short 0x8e	| I$SetStt
	bcc.s L0036e
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L00370
L0036e:
	moveq #0,%d0
L00370:
	movem.l (%a7)+, %d1-%d2/%a0
	rts

ss_play:			| 0x00376
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x10(%a7), %d0
	movea.l 0x14(%a7), %a0
	moveq #45,%d1
	trap #0
	.short 0x8e	| I$SetStt
	bcc.s L00392
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L00394
L00392:
	moveq #0,%d0
L00394:
	movem.l (%a7)+, %d1-%d2/%a0
	rts

ss_cchan:			| 0x0039a
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x10(%a7), %d0
	move.l #0x91, %d1
	trap #0
	.short 0x8e	| I$SetStt
	bcc.s L003b6
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L003b8
L003b6:
	moveq #0,%d0
L003b8:
	movem.l (%a7)+, %d1-%d2/%a0
	rts

ss_slink:			| 0x003be
	movem.l %d1-%d2/%a0, -(%a7)
	move.l 0x10(%a7), %d0
	movea.l 0x14(%a7), %a0
	moveq #90,%d1
	trap #0
	.short 0x8e	| I$SetStt
	bcc.s L003da
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L003dc
L003da:
	moveq #0,%d0
L003dc:
	movem.l (%a7)+, %d1-%d2/%a0
	rts

sm_creat:			| 0x003e2
	movem.l %d1-%d4/%a0-%a1, -(%a7)
	move.l 0x1c(%a7), %d0
	move.l 0x20(%a7), %d3
	move.l 0x24(%a7), %d4
	movea.l 0x28(%a7), %a1
	moveq #59,%d1
	moveq #0,%d2
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00404
	move.l %a0, (%a1)
	bra.s L0040a
L00404:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L0040a:
	movem.l (%a7)+, %d1-%d4/%a0-%a1
	rts

sm_out:			| 0x00410
	movem.l %d1-%d3/%a0, -(%a7)
	move.l 0x14(%a7), %d0
	move.l 0x18(%a7), %d3
	movea.l 0x1c(%a7), %a0
	moveq #59,%d1
	moveq #1,%d2
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00432
	moveq #0,%d0
L0042c:
	movem.l (%a7)+, %d1-%d3/%a0
	rts
L00432:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L0042c

sm_off:			| 0x0043a
	movem.l %d1-%d2, -(%a7)
	move.l 0xc(%a7), %d0
	moveq #59,%d1
	moveq #2,%d2
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00454
	moveq #0,%d0
L0044e:
	movem.l (%a7)+, %d1-%d2
	rts
L00454:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L0044e

sm_info:			| 0x0045c
	movem.l %d1-%d3, -(%a7)
	move.l 0x10(%a7), %d0
	moveq #59,%d1
	moveq #0,%d2
	move.l 0x14(%a7), %d3
	trap #0
	.short 0x8d	| I$GetStt
	bcs.s L00476
	move.l %a0, %d0
	bra.s L0047c
L00476:
	moveq #0,%d0
	move.l %d1, G.49c8(%a5)
L0047c:
	movem.l (%a7)+, %d1-%d3
	rts

sd_loop:			| 0x00482
	movem.l %d1-%d7, -(%a7)
	move.l 0x20(%a7), %d0
	moveq #60,%d1
	moveq #2,%d2
	move.l 0x24(%a7), %d3
	move.l 0x28(%a7), %d4
	move.l 0x2c(%a7), %d5
	move.l 0x30(%a7), %d6
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L004a8
	moveq #0,%d0
	bra.s L004ae
L004a8:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L004ae:
	movem.l (%a7)+, %d1-%d7
	rts

sc_atten:			| 0x004b4
	movem.l %d1-%d3, -(%a7)
	move.l 0x10(%a7), %d0
	moveq #61,%d1
	moveq #0,%d2
	move.l 0x14(%a7), %d3
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L004ce
	moveq #0,%d0
	bra.s L004d4
L004ce:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L004d4:
	movem.l (%a7)+, %d1-%d3
	rts

gc_pos:			| 0x004da
	movem.l %d1-%d5/%a0, -(%a7)
	moveq #82,%d1
	moveq #0,%d2
	move.l 0x1c(%a7), %d0
	move.w 0x22(%a7), %d3
	swap %d3
	move.w 0x26(%a7), %d3
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L004fe
	moveq #0,%d0
L004f8:
	movem.l (%a7)+, %d1-%d5/%a0
	rts
L004fe:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L004f8

gc_show:			| 0x00506
	movem.l %d1-%d5/%a0, -(%a7)
	moveq #82,%d1
	moveq #1,%d2
	move.l 0x1c(%a7), %d0
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00520
	moveq #0,%d0
L0051a:
	movem.l (%a7)+, %d1-%d5/%a0
	rts
L00520:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L0051a

gc_hide:			| 0x00528
	movem.l %d1-%d5/%a0, -(%a7)
	moveq #82,%d1
	moveq #2,%d2
	move.l 0x1c(%a7), %d0
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00542
	moveq #0,%d0
L0053c:
	movem.l (%a7)+, %d1-%d5/%a0
	rts
L00542:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L0053c

gc_ptn:			| 0x0054a
	movem.l %d1-%d5/%a0, -(%a7)
	move.l 0x1c(%a7), %d0
	move.l 0x20(%a7), %d1
	move.l 0x24(%a7), %d2
	move.w %d1, %d3
	swap %d3
	move.w %d2, %d3
	move.l 0x28(%a7), %d1
	move.l 0x2c(%a7), %d2
	move.w %d1, %d4
	swap %d4
	move.w %d2, %d4
	move.l 0x30(%a7), %d5
	movea.l 0x34(%a7), %a0
	moveq #82,%d1
	moveq #3,%d2
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00588
	moveq #0,%d0
L00582:
	movem.l (%a7)+, %d1-%d5/%a0
	rts
L00588:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L00582

gc_col:			| 0x00590
	movem.l %d1-%d5/%a0, -(%a7)
	moveq #82,%d1
	moveq #4,%d2
	move.l 0x1c(%a7), %d0
	move.l 0x20(%a7), %d3
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L005ae
	moveq #0,%d0
L005a8:
	movem.l (%a7)+, %d1-%d5/%a0
	rts
L005ae:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L005a8

gc_org:			| 0x005b6
	movem.l %d1-%d5/%a0, -(%a7)
	moveq #82,%d1
	moveq #6,%d2
	move.l 0x1c(%a7), %d0
	move.w 0x22(%a7), %d3
	swap %d3
	move.w 0x26(%a7), %d3
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L005da
	moveq #0,%d0
L005d4:
	movem.l (%a7)+, %d1-%d5/%a0
	rts
L005da:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L005d4

gc_blnk:			| 0x005e2
	movem.l %d1-%d5/%a0, -(%a7)
	moveq #82,%d1
	moveq #5,%d2
	move.l 0x1c(%a7), %d0
	move.l 0x20(%a7), %d3
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00600
	moveq #0,%d0
L005fa:
	movem.l (%a7)+, %d1-%d5/%a0
	rts
L00600:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L005fa

dc_crfct:			| 0x00608
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #0,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	move.l 0x2c(%a7), %d4
	move.l 0x30(%a7), %d5
	trap #0
	.short 0x8e	| I$SetStt
	bcc.s L0062c
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L0062c:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

dc_wrfct:			| 0x00632
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #2,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	move.l 0x2c(%a7), %d4
	move.l 0x30(%a7), %d5
	movea.l 0x34(%a7), %a0
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00658
	moveq #0,%d0
	bra.s L0065e
L00658:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L0065e:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

dc_wrfi:			| 0x00664
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #4,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	move.l 0x2c(%a7), %d4
	move.l 0x30(%a7), %d5
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00686
	moveq #0,%d0
	bra.s L0068c
L00686:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L0068c:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

dc_dlfct:			| 0x00692
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #5,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L006ac
	moveq #0,%d0
	bra.s L006b2
L006ac:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L006b2:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

dc_crlct:			| 0x006b8
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #6,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	move.l 0x2c(%a7), %d4
	move.l 0x30(%a7), %d5
	trap #0
	.short 0x8e	| I$SetStt
	bcc.s L006dc
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L006dc:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

dc_dllct:			| 0x006e2
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #11,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L006fc
	moveq #0,%d0
	bra.s L00702
L006fc:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L00702:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

dc_wrlct:			| 0x00708
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #8,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	move.l 0x2c(%a7), %d4
	move.l 0x30(%a7), %d5
	move.l 0x34(%a7), %d6
	move.l 0x38(%a7), %d7
	movea.l 0x3c(%a7), %a0
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00736
	moveq #0,%d0
	bra.s L0073c
L00736:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L0073c:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

dc_pwrlct:			| 0x00742
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #28,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	move.l 0x2c(%a7), %d4
	move.l 0x30(%a7), %d5
	move.l 0x34(%a7), %d6
	move.l 0x38(%a7), %d7
	movea.l 0x3c(%a7), %a0
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00770
	moveq #0,%d0
	bra.s L00776
L00770:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L00776:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

dc_nop:			| 0x0077c
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #16,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	move.l 0x2c(%a7), %d4
	move.l 0x30(%a7), %d5
	move.l 0x34(%a7), %d6
	move.l 0x38(%a7), %d7
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L007a6
	moveq #0,%d0
	bra.s L007ac
L007a6:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L007ac:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

dc_setcmp:			| 0x007b2
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #19,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L007cc
	moveq #0,%d0
	bra.s L007d2
L007cc:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L007d2:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

dc_intl:			| 0x007d8
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #15,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L007f2
	moveq #0,%d0
	bra.s L007f8
L007f2:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L007f8:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

dc_flnk:			| 0x007fe
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #12,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	move.l 0x2c(%a7), %d4
	move.l 0x30(%a7), %d5
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L00820
	moveq #0,%d0
	bra.s L00826
L00820:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L00826:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

dc_exec:			| 0x0082c
	movem.l %d1-%d7/%a0, -(%a7)
	moveq #86,%d1
	moveq #14,%d2
	move.l 0x24(%a7), %d0
	move.l 0x28(%a7), %d3
	move.l 0x2c(%a7), %d4
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L0084a
	moveq #0,%d0
	bra.s L00850
L0084a:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
L00850:
	movem.l (%a7)+, %d1-%d7/%a0
	rts

pt_coord:			| 0x00856
	movem.l %d1-%d4/%a0-%a2, -(%a7)
	moveq #89,%d1
	moveq #0,%d2
	move.l 0x20(%a7), %d0
	movea.l 0x24(%a7), %a0
	movea.l 0x28(%a7), %a1
	movea.l 0x2c(%a7), %a2
	trap #0
	.short 0x8d	| I$GetStt
	bcs.s L00890
	clr.l (%a0)
	move.w %d0, 0x2(%a0)
	clr.l (%a2)
	move.w %d1, 0x2(%a2)
	swap %d1
	clr.l (%a1)
	move.w %d1, 0x2(%a1)
	moveq #0,%d0
L0088a:
	movem.l (%a7)+, %d1-%d4/%a0-%a2
	rts
L00890:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L0088a

pt_org:			| 0x00898
	movem.l %d1-%d4, -(%a7)
	moveq #89,%d1
	moveq #4,%d2
	move.l 0x14(%a7), %d0
	move.w 0x1a(%a7), %d3
	swap %d3
	move.w 0x1e(%a7), %d3
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L008bc
	moveq #0,%d0
L008b6:
	movem.l (%a7)+, %d1-%d4
	rts
L008bc:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L008b6

pt_pos:			| 0x008c4
	movem.l %d1-%d4, -(%a7)
	moveq #89,%d1
	moveq #3,%d2
	move.l 0x14(%a7), %d0
	move.w 0x1a(%a7), %d3
	swap %d3
	move.w 0x1e(%a7), %d3
	trap #0
	.short 0x8e	| I$SetStt
	bcs.s L008e8
	moveq #0,%d0
L008e2:
	movem.l (%a7)+, %d1-%d4
	rts
L008e8:
	moveq #-1,%d0
	move.l %d1, G.49c8(%a5)
	bra.s L008e2
