CME..PreStartUpAction:			| 0x0bbc6
	link.w %a6, #0xfffc
	movem.l %d3-%d7/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	pea.l G.3bee(%a5)	| "COMPTON"
	movea.l %a3, %a2
	lea.l 0x36e(%a2), %a2
	move.l %a2, -(%a7)
	jsr JT.strcat(%a5)
	addq.w #0x8, %a7
	movea.l %a3, %a0
	movea.l 0x352(%a0), %a2
	movea.l 0x62(%a2), %a0
	move.l 0x4(%a0), %d0
	move.l %d0, %d5
	movea.l 0x66(%a2), %a0
	move.l 0x4(%a0), %d1
	move.l %d1, %d6
	movea.l 0x6a(%a2), %a0
	move.b 0x19(%a0), %d2
	ext.w %d2
	ext.l %d2
	asl.l #0x2, %d2
	movea.l 0x6a(%a2), %a0
	addq.w #0x4, %a0
	add.l %a0, %d2
	movea.l %d2, %a0
	move.l (%a0), %d2
	move.l %d2, %d7
	movea.l 0x6e(%a2), %a0
	move.b 0x19(%a0), %d3
	ext.w %d3
	ext.l %d3
	asl.l #0x2, %d3
	movea.l 0x6e(%a2), %a0
	addq.w #0x4, %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	move.l (%a0), %d3
	move.l %d3, -0x4(%a6)
	move.l #0x230, -(%a7)
	move.w 0x5c(%a2), %d4
	ext.l %d4
	move.l %d4, -(%a7)
	move.l %d3, -(%a7)
	move.l %d2, -(%a7)
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	jsr JT.PlayPimaBumper(%a5)
	lea.l 0x18(%a7), %a7
	movem.l (%a7)+, %d3-%d7/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CME..StartUpAction:			| 0x0bc62
	link.w %a6, #0xfde8
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr CME..Initialize(%pc)
	pea.l G.3c76(%a5)
	clr.l -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	move.l G.3c52(%a5), -(%a7)
	move.l G.3c56(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
	move.l G.3c4e(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_col(%a5)
	addq.w #0x8, %a7
	movea.l 0x8(%a6), %a2
	lea.l 0x3ae(%a2), %a2
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	move.b #0x4, 0x1c(%a0)
	moveq #1,%d0
	movea.l (%a2), %a0
	move.l %d0, 0x4c(%a0)
	movea.l G.022a(%a5), %a0
	move.w 0x5a(%a0), %d0
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	move.w %d0, 0xc(%a0)
	movea.l G.022a(%a5), %a0
	move.w 0x5c(%a0), %d0
	moveq #16,%d1
	add.w %d1, %d0
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	move.w %d0, 0xe(%a0)
	moveq #1,%d0
	movea.l (%a2), %a0
	move.l %d0, 0x24(%a0)
	clr.w %d0
	movea.l (%a2), %a0
	move.w %d0, 0x22(%a0)
	clr.w %d0
	movea.l (%a2), %a0
	move.w %d0, 0x20(%a0)
	movea.l 0x8(%a6), %a2
	lea.l 0x3b2(%a2), %a2
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	move.b #0x4, 0x1c(%a0)
	movea.l G.022a(%a5), %a0
	move.w 0x5a(%a0), %d0
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	move.w %d0, 0xc(%a0)
	movea.l G.022a(%a5), %a0
	move.w 0x5c(%a0), %d0
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	move.w %d0, 0xe(%a0)
	moveq #1,%d0
	movea.l (%a2), %a0
	move.l %d0, 0x4c(%a0)
	moveq #1,%d0
	movea.l (%a2), %a0
	move.l %d0, 0x24(%a0)
	clr.w %d0
	movea.l (%a2), %a0
	move.w %d0, 0x22(%a0)
	clr.w %d0
	movea.l (%a2), %a0
	move.w %d0, 0x20(%a0)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	move.l #0x80, -(%a7)
	clr.l -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetClutEntry(%a5)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransCol(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #5,%d0
	move.l %d0, -(%a7)
	moveq #10,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetTransCol(%a5)
	clr.w %d0
	move.w %d0, -0x218(%a6)
	clr.w %d0
	move.w %d0, -0x216(%a6)
	movea.l G.022a(%a5), %a2
	move.w 0x5a(%a2), %d0
	move.w %d0, -0x214(%a6)
	move.w 0x5c(%a2), %d0
	move.w %d0, -0x212(%a6)
	clr.l -(%a7)
	pea.l -0x218(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	clr.l -(%a7)
	pea.l -0x218(%a6)
	movea.l G.34c4(%a5), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	pea.l G.3be6(%a5)	| "DISCANIMATIONS.RTR"
	movea.l 0x8(%a6), %a0
	move.l 0x3b6(%a0), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3ba(%a0)
	moveq #-1,%d1
	cmp.l %d1, %d0
	pea.l G.3bd2(%a5)	| "HELP"
	movea.l 0x8(%a6), %a2
	move.l 0x3b6(%a2), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	move.l %d0, 0x43c(%a2)
	moveq #-1,%d1
	cmp.l %d1, %d0
	move.l #0x18c, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x204(%a6)
	tst.l %d0
	beq.s L0be5c
	move.l %d0, -0x1a8(%a6)
	move.l %d0, -0x1a4(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x1a8(%a6), %a0
	move.l %a2, (%a0)
L0be5c:
	move.l -0x204(%a6), %d0
	movea.l 0x8(%a6), %a2
	move.l %d0, 0x41c(%a2)
	move.l #0x5000, -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x210(%a6)
	tst.l %d0
	bne.s L0be88
	pea.l G.3bcc(%a5)	| "CME:Not cache"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0be88:
	move.l -0x210(%a6), -(%a7)
	move.l #0x5000, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0x41c(%a2), -(%a7)
	jsr JT.CCache..ICache(%a5)
	move.l #0x51c, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x200(%a6)
	tst.l %d0
	beq.s L0bef4
	move.l %d0, -0x1a0(%a6)
	move.l %d0, -0x19c(%a6)
	move.l %d0, -0x198(%a6)
	move.l %d0, -0x194(%a6)
	move.l %d0, -0x190(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x194(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat___(%a5), %a0
	movea.l -0x198(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat__(%a5), %a0
	movea.l -0x19c(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CCaption(%a5), %a0
	movea.l -0x1a0(%a6), %a1
	move.l %a0, (%a1)
L0bef4:
	move.l -0x200(%a6), %d0
	lea.l 0x420(%a2), %a2
	move.l %d0, (%a2)
	movea.l 0x8(%a6), %a3
	lea.l 0x3c2(%a3), %a3
	move.l (%a3), -(%a7)
	movea.l 0x8(%a6), %a4
	lea.l 0x410(%a4), %a4
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CCaption..ICaption(%a5)
	move.l #0x496, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1fc(%a6)
	tst.l %d0
	movem.l %a2, -0x1c(%a6)
	movem.l %a3, -0x18(%a6)
	beq.s L0bf6c
	move.l %d0, -0x18c(%a6)
	move.l %d0, -0x188(%a6)
	move.l %d0, -0x184(%a6)
	move.l %d0, -0x180(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x184(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat(%a5), %a0
	movea.l -0x188(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CMainMenu(%a5), %a0
	movea.l -0x18c(%a6), %a1
	move.l %a0, (%a1)
L0bf6c:
	move.l -0x1fc(%a6), %d0
	move.l %d0, (%a3)
	move.l %d0, -(%a7)
	jsr JT.CMainMenu..Initialize(%a5)
	move.l #0x51e, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1f8(%a6)
	tst.l %d0
	beq.s L0bfce
	move.l %d0, -0x17c(%a6)
	move.l %d0, -0x178(%a6)
	move.l %d0, -0x174(%a6)
	move.l %d0, -0x170(%a6)
	move.l %d0, -0x16c(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x170(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat___(%a5), %a0
	movea.l -0x174(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat__(%a5), %a0
	movea.l -0x178(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBookmark(%a5), %a0
	movea.l -0x17c(%a6), %a1
	move.l %a0, (%a1)
L0bfce:
	move.l -0x1f8(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3c6(%a0)
	move.l (%a3), -(%a7)
	movea.l %a0, %a2
	lea.l 0x3ae(%a2), %a2
	movea.l (%a2), %a1
	move.l 0xc(%a1), -(%a7)
	movea.l %a0, %a3
	lea.l 0x3b2(%a3), %a3
	movea.l (%a3), %a1
	move.l 0xc(%a1), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CBookmark..Initialize(%a5)
	move.l #0x7ea, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1f4(%a6)
	tst.l %d0
	movem.l %a2, -0x10(%a6)
	beq.s L0c066
	move.l %d0, -0x168(%a6)
	move.l %d0, -0x164(%a6)
	move.l %d0, -0x160(%a6)
	move.l %d0, -0x15c(%a6)
	move.l %d0, -0x158(%a6)
	move.l %d0, -0x154(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x158(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat___(%a5), %a0
	movea.l -0x15c(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat__(%a5), %a0
	movea.l -0x160(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat_(%a5), %a0
	movea.l -0x164(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CSearch(%a5), %a0
	movea.l -0x168(%a6), %a1
	move.l %a0, (%a1)
L0c066:
	move.l -0x1f4(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3ca(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l (%a3), %a0
	move.l 0xc(%a0), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CSearch..Initialize(%a5)
	move.l #0x546, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1f0(%a6)
	tst.l %d0
	beq.s L0c0e2
	move.l %d0, -0x150(%a6)
	move.l %d0, -0x14c(%a6)
	move.l %d0, -0x148(%a6)
	move.l %d0, -0x144(%a6)
	move.l %d0, -0x140(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x144(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat___(%a5), %a0
	movea.l -0x148(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat__(%a5), %a0
	movea.l -0x14c(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CSearchResult(%a5), %a0
	movea.l -0x150(%a6), %a1
	move.l %a0, (%a1)
L0c0e2:
	move.l -0x1f0(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3ce(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l (%a3), %a0
	move.l 0xc(%a0), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CSearchResult..Initialize(%a5)
	move.l #0x642, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1ec(%a6)
	tst.l %d0
	beq.s L0c16c
	move.l %d0, -0x13c(%a6)
	move.l %d0, -0x138(%a6)
	move.l %d0, -0x134(%a6)
	move.l %d0, -0x130(%a6)
	move.l %d0, -0x12c(%a6)
	move.l %d0, -0x128(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x12c(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat___(%a5), %a0
	movea.l -0x130(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat__(%a5), %a0
	movea.l -0x134(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat_(%a5), %a0
	movea.l -0x138(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CContent(%a5), %a0
	movea.l -0x13c(%a6), %a1
	move.l %a0, (%a1)
L0c16c:
	move.l -0x1ec(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x406(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l (%a3), %a0
	move.l 0xc(%a0), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CContent..Initialize(%a5)
	move.l #0x2ce, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1e8(%a6)
	tst.l %d0
	beq.s L0c1da
	move.l %d0, -0x124(%a6)
	move.l %d0, -0x120(%a6)
	move.l %d0, -0x11c(%a6)
	move.l %d0, -0x118(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x11c(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat___(%a5), %a0
	movea.l -0x120(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CTopicMenu(%a5), %a0
	movea.l -0x124(%a6), %a1
	move.l %a0, (%a1)
L0c1da:
	move.l -0x1e8(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3e6(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l (%a3), %a0
	move.l 0xc(%a0), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CTopicMenu..Initialize(%a5)
	move.l #0x558, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1e4(%a6)
	tst.l %d0
	beq.s L0c250
	move.l %d0, -0x114(%a6)
	move.l %d0, -0x110(%a6)
	move.l %d0, -0x10c(%a6)
	move.l %d0, -0x108(%a6)
	move.l %d0, -0x104(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x108(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat___(%a5), %a0
	movea.l -0x10c(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat__(%a5), %a0
	movea.l -0x110(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CTopicTree(%a5), %a0
	movea.l -0x114(%a6), %a1
	move.l %a0, (%a1)
L0c250:
	move.l -0x1e4(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3ea(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l (%a3), %a0
	move.l 0xc(%a0), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CTopicTree..Initialize(%a5)
	move.l #0x5dc, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1e0(%a6)
	tst.l %d0
	beq.s L0c2cc
	move.l %d0, -0x100(%a6)
	move.l %d0, -0xfc(%a6)
	move.l %d0, -0xf8(%a6)
	move.l %d0, -0xf4(%a6)
	move.l %d0, -0xf0(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0xf4(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat___(%a5), %a0
	movea.l -0xf8(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat__(%a5), %a0
	movea.l -0xfc(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CCmeArticle(%a5), %a0
	movea.l -0x100(%a6), %a1
	move.l %a0, (%a1)
L0c2cc:
	move.l -0x1e0(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3d2(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l (%a3), %a0
	move.l 0xc(%a0), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CCmeArticle..Initialize(%a5)
	move.l #0x63a, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1dc(%a6)
	tst.l %d0
	beq.s L0c356
	move.l %d0, -0xec(%a6)
	move.l %d0, -0xe8(%a6)
	move.l %d0, -0xe4(%a6)
	move.l %d0, -0xe0(%a6)
	move.l %d0, -0xdc(%a6)
	move.l %d0, -0xd8(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0xdc(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat___(%a5), %a0
	movea.l -0xe0(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat__(%a5), %a0
	movea.l -0xe4(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat_(%a5), %a0
	movea.l -0xe8(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CDictionaryKey(%a5), %a0
	movea.l -0xec(%a6), %a1
	move.l %a0, (%a1)
L0c356:
	move.l -0x1dc(%a6), %d0
	movea.l 0x8(%a6), %a2
	lea.l 0x3d6(%a2), %a2
	move.l %d0, (%a2)
	movea.l -0x18(%a6), %a0
	move.l (%a0), -(%a7)
	movea.l -0x10(%a6), %a1
	movea.l (%a1), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l (%a3), %a0
	move.l 0xc(%a0), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CDictionaryKey..Initialize(%a5)
	move.l #0x526, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1d8(%a6)
	tst.l %d0
	movem.l %a2, -0x8(%a6)
	beq.s L0c3de
	move.l %d0, -0xd4(%a6)
	move.l %d0, -0xd0(%a6)
	move.l %d0, -0xcc(%a6)
	move.l %d0, -0xc8(%a6)
	move.l %d0, -0xc4(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0xc8(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat___(%a5), %a0
	movea.l -0xcc(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat__(%a5), %a0
	movea.l -0xd0(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CDictionaryDef(%a5), %a0
	movea.l -0xd4(%a6), %a1
	move.l %a0, (%a1)
L0c3de:
	move.l -0x1d8(%a6), %d0
	movea.l 0x8(%a6), %a2
	lea.l 0x3da(%a2), %a2
	move.l %d0, (%a2)
	movea.l -0x18(%a6), %a0
	move.l (%a0), -(%a7)
	movea.l -0x10(%a6), %a1
	movea.l (%a1), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l (%a3), %a0
	move.l 0xc(%a0), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CDictionaryDef..Initialize(%a5)
	move.l #0x16a6, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1d4(%a6)
	tst.l %d0
	movem.l %a2, -0x4(%a6)
	beq.s L0c44a
	move.l %d0, -0xc0(%a6)
	move.l %d0, -0xbc(%a6)
	move.l %d0, -0xb8(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0xbc(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CAtlasMap(%a5), %a0
	movea.l -0xc0(%a6), %a1
	move.l %a0, (%a1)
L0c44a:
	move.l -0x1d4(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3ee(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l (%a3), %a0
	move.l 0xc(%a0), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CAtlasMap..Initialize(%a5)
	move.l #0x63e, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1d0(%a6)
	tst.l %d0
	beq.s L0c4ce
	move.l %d0, -0xb4(%a6)
	move.l %d0, -0xb0(%a6)
	move.l %d0, -0xac(%a6)
	move.l %d0, -0xa8(%a6)
	move.l %d0, -0xa4(%a6)
	move.l %d0, -0xa0(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0xa4(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat___(%a5), %a0
	movea.l -0xa8(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat__(%a5), %a0
	movea.l -0xac(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat_(%a5), %a0
	movea.l -0xb0(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CAtlasKey(%a5), %a0
	movea.l -0xb4(%a6), %a1
	move.l %a0, (%a1)
L0c4ce:
	move.l -0x1d0(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3f2(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l -0x10(%a6), %a0
	movea.l (%a0), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l (%a3), %a0
	move.l 0xc(%a0), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CAtlasKey..Initialize(%a5)
	move.l #0x158, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1cc(%a6)
	tst.l %d0
	beq.s L0c532
	move.l %d0, -0x9c(%a6)
	move.l %d0, -0x98(%a6)
	move.l %d0, -0x94(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x98(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CPicture(%a5), %a0
	movea.l -0x9c(%a6), %a1
	move.l %a0, (%a1)
L0c532:
	move.l -0x1cc(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3f6(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l -0x10(%a6), %a0
	movea.l (%a0), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l -0x1c(%a6), %a0
	move.l (%a0), -(%a7)
	move.l %d0, -(%a7)
	jsr CPicture..IPicture(%pc)
	move.l #0xa6, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1c8(%a6)
	tst.l %d0
	beq.s L0c59e
	move.l %d0, -0x90(%a6)
	move.l %d0, -0x8c(%a6)
	move.l %d0, -0x88(%a6)
	move.l %d0, -0x84(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x88(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CVideoPlay(%a5), %a2
	movea.l -0x8c(%a6), %a0
	move.l %a2, (%a0)
	movea.l -0x90(%a6), %a0
	move.l %a2, (%a0)
L0c59e:
	move.l -0x1c8(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3fe(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l -0x10(%a6), %a2
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l -0x1c(%a6), %a0
	move.l (%a0), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CAnimationPlay..Initialize(%a5)
	move.l #0xa6, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1c4(%a6)
	tst.l %d0
	beq.s L0c600
	move.l %d0, -0x80(%a6)
	move.l %d0, -0x7c(%a6)
	move.l %d0, -0x78(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x7c(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CVideoPlay(%a5), %a0
	movea.l -0x80(%a6), %a1
	move.l %a0, (%a1)
L0c600:
	move.l -0x1c4(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3fa(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l -0x1c(%a6), %a0
	move.l (%a0), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CVideoPlay..Initialize(%a5)
	move.l #0xa6, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1c0(%a6)
	tst.l %d0
	beq.s L0c65e
	move.l %d0, -0x74(%a6)
	move.l %d0, -0x70(%a6)
	move.l %d0, -0x6c(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x70(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CSlideShow(%a5), %a0
	movea.l -0x74(%a6), %a1
	move.l %a0, (%a1)
L0c65e:
	move.l -0x1c0(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x402(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	movea.l -0x1c(%a6), %a0
	move.l (%a0), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CSlideShow..Initialize(%a5)
	move.l #0x4a6, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1bc(%a6)
	tst.l %d0
	beq.s L0c6ca
	move.l %d0, -0x68(%a6)
	move.l %d0, -0x64(%a6)
	move.l %d0, -0x60(%a6)
	move.l %d0, -0x5c(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x60(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat(%a5), %a0
	movea.l -0x64(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CTimeMachTravel(%a5), %a0
	movea.l -0x68(%a6), %a1
	move.l %a0, (%a1)
L0c6ca:
	move.l -0x1bc(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3de(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l (%a3), %a3
	move.l 0xc(%a3), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CTimeMachTravel..Initialize(%a5)
	move.l #0x506, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1b8(%a6)
	tst.l %d0
	beq.s L0c740
	move.l %d0, -0x58(%a6)
	move.l %d0, -0x54(%a6)
	move.l %d0, -0x50(%a6)
	move.l %d0, -0x4c(%a6)
	move.l %d0, -0x48(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x4c(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat___(%a5), %a0
	movea.l -0x50(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat__(%a5), %a0
	movea.l -0x54(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CTimeMachEvents(%a5), %a0
	movea.l -0x58(%a6), %a1
	move.l %a0, (%a1)
L0c740:
	move.l -0x1b8(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x3e2(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l (%a2), %a3
	move.l 0xc(%a3), -(%a7)
	move.l (%a4), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CTimeMachEvents..Initialize(%a5)
	move.l #0x18c, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1b4(%a6)
	tst.l %d0
	beq.s L0c7a8
	move.l %d0, -0x44(%a6)
	move.l %d0, -0x40(%a6)
	move.l %d0, -0x3c(%a6)
	move.l %d0, -0x38(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x3c(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CPicture(%a5), %a0
	movea.l -0x40(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CSoundPlay(%a5), %a0
	movea.l -0x44(%a6), %a1
	move.l %a0, (%a1)
L0c7a8:
	move.l -0x1b4(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x428(%a0)
	movea.l -0x18(%a6), %a1
	move.l (%a1), -(%a7)
	movea.l (%a2), %a1
	move.l 0xc(%a1), -(%a7)
	movea.l -0x1c(%a6), %a1
	move.l (%a1), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CSoundPlay..ISoundPlay(%a5)
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1b0(%a6)
	tst.l %d0
	beq.s L0c7fc
	move.l %d0, -0x34(%a6)
	move.l %d0, -0x30(%a6)
	move.l %d0, -0x2c(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x30(%a6), %a0
	move.l %a2, (%a0)
	movea.l -0x34(%a6), %a0
	move.l %a2, (%a0)
L0c7fc:
	move.l -0x1b0(%a6), %d0
	movea.l 0x8(%a6), %a0
	move.l %d0, 0x424(%a0)
	movea.l -0x8(%a6), %a0
	movea.l (%a0), %a0
	move.l %d0, 0x636(%a0)
	movea.l -0x4(%a6), %a0
	movea.l (%a0), %a0
	move.l 0x4ee(%a0), %d0
	ble.s L0c884
	movea.l 0x8(%a6), %a2
	movea.l 0x3da(%a2), %a0
	move.l 0x4ee(%a0), -(%a7)
	clr.l -(%a7)
	move.l G.3028(%a5), -(%a7)
	jsr JT.CCache..ReadSector(%a5)
	move.l %d0, -0x208(%a6)
	movea.l %d0, %a0
	move.l 0x32(%a0), %d0
	addq.l #0x1, %d0
	moveq #11,%d1
	asl.l %d1, %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x210(%a6)
	tst.l %d0
	bne.s L0c860
	pea.l G.3bbe(%a5)	| "CME:no mem for dict indice"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0c860:
	move.l -0x210(%a6), -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0x3da(%a2), %a0
	move.l 0x4ee(%a0), -(%a7)
	lea.l 0x424(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CMatch..LoadHeader(%a5)
L0c884:
	move.l #0xb2, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1ac(%a6)
	tst.l %d0
	beq.s L0c8be
	move.l %d0, -0x28(%a6)
	move.l %d0, -0x24(%a6)
	move.l %d0, -0x20(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x24(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CMovie(%a5), %a0
	movea.l -0x28(%a6), %a1
	move.l %a0, (%a1)
L0c8be:
	move.l -0x1ac(%a6), %d0
	movea.l 0x8(%a6), %a2
	lea.l 0x418(%a2), %a2
	move.l %d0, (%a2)
	movea.l 0x8(%a6), %a0
	move.l 0x3c2(%a0), -(%a7)
	clr.l -(%a7)
	movea.l 0x3b2(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CMovie..IMovie(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L0c8f2
	moveq #0,%d0
	move.l %d0, (%a2)
L0c8f2:
	movea.l 0x8(%a6), %a2
	move.l 0x418(%a2), %d0
	move.l %d0, G.2f44(%a5)
	moveq #0,%d0
	move.l %d0, 0x414(%a2)
	move.l %d0, G.2f40(%a5)
	moveq #1,%d0
	move.l %d0, 0x450(%a2)
	clr.l -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..UseSegment(%a5)
	move.l #0x42494e20, -(%a7)	| 'BIN '
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x20c(%a6)
	move.l %d0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	jsr JT.InitPrepareName(%a5)
	clr.l -(%a7)
	move.l 0x3c2(%a2), %d3
	move.l %d3, -(%a7)
	movea.l %d3, %a0
	movea.l (%a0), %a0
	movea.l 0x8(%a0), %a0
	jsr (%a0)
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CME..Initialize:			| 0x0c958
	link.w %a6, #0xff94
	movem.l %d3-%d4/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	move.l #0x48a, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x4c(%a6)
	tst.l %d0
	beq.s L0c98c
	move.l %d0, -0x38(%a6)
	move.l %d0, -0x34(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x38(%a6), %a0
	move.l %a2, (%a0)
L0c98c:
	move.l -0x4c(%a6), %d0
	movea.l %a4, %a2
	lea.l 0x3b6(%a2), %a2
	move.l %d0, (%a2)
	move.l %d0, G.2e64(%a5)
	pea.l G.35c4(%a5)
	move.l (%a2), -(%a7)
	jsr JT.CVirtualFile..IVirtualFile(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L0c9b6
	pea.l G.3ba2(%a5)	| "CME:Can't init virtualfile"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0c9b6:
	movea.l %a4, %a0
	tst.b 0x38e(%a0)
	beq.s L0ca28
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CMemory..MarkMem(%a5)
	move.l #0x914, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x68(%a6)
	move.l #0x3a4, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x48(%a6)
	tst.l %d0
	beq.s L0ca04
	move.l %d0, -0x30(%a6)
	move.l %d0, -0x2c(%a6)
	lea.l G.338e(%a5), %a2
	movea.l %d0, %a0
	move.l %a2, (%a0)
	movea.l -0x30(%a6), %a0
	move.l %a2, (%a0)
L0ca04:
	move.l -0x48(%a6), %d0
	movea.l %a4, %a0
	move.l %d0, 0x35a(%a0)
	lea.l 0x38e(%a0), %a0
	move.l %a0, -(%a7)
	move.l -0x68(%a6), -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CResource..IResource(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CMemory..ReleaseMarkedMem(%a5)
L0ca28:
	move.l #0xa368, -(%a7)
	clr.l -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x68(%a6)
	tst.l %d0
	bne.s L0ca48
	pea.l G.3b86(%a5)	| "CME:can't allocate segment 0"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0ca48:
	clr.l -(%a7)
	move.l -0x68(%a6), -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..LoadSegment(%a5)
	move.l #0x42494e20, -(%a7)	| 'BIN '
	moveq #2,%d0
	move.l %d0, -(%a7)
	pea.l -0x64(%a6)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResInfo(%a5)
	move.l -0x58(%a6), %d0
	moveq #6,%d1
	jsr JT.ULDIVT(%a5)
	movea.l %a4, %a2
	move.w %d0, 0x442(%a2)
	move.l #0x42494e20, -(%a7)	| 'BIN '
	moveq #2,%d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, 0x444(%a2)
	tst.l %d0
	bne.s L0caa0
	pea.l G.3b68(%a5)	| "CME: can't get Help data"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0caa0:
	moveq #0,%d0
	move.l %d0, %d4
L0caa4:
	cmpi.l #0xf, %d4
	bcc.s L0cad4
	move.l #0x464f4e54, -(%a7)	| 'FONT'
	move.l %d4, %d3
	addi.l #0x100, %d3
	move.l %d3, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d4, %d1
	asl.l #0x2, %d1
	lea.l G.3afc(%a5), %a0
	move.l %d0, (%a0, %d1.w)
	addq.l #0x1, %d4
	bra.s L0caa4
L0cad4:
	move.l #0x2d64, -(%a7)
	clr.l -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	movea.l %a4, %a0
	move.l %d0, 0x410(%a0)
	tst.l %d0
	bne.s L0caf6
	pea.l G.3b4e(%a5)	| "CME: bad data"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L0caf6:
	move.l #0x1000, -(%a7)
	clr.l -(%a7)
	movea.l %a4, %a2
	move.l 0x35e(%a2), -(%a7)
	jsr JT.CDispatch..IDispatch(%a5)
	moveq #1,%d0
	move.l %d0, 0x3be(%a2)
	clr.w %d0
	move.w %d0, -0x6c(%a6)
	clr.w %d0
	move.w %d0, -0x6a(%a6)
	moveq #86,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x44(%a6)
	tst.l %d0
	beq.s L0cb60
	move.l %d0, -0x28(%a6)
	move.l %d0, -0x24(%a6)
	move.l %d0, -0x20(%a6)
	move.l %d0, -0x1c(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x20(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CView(%a5), %a0
	movea.l -0x24(%a6), %a1
	move.l %a0, (%a1)
	lea.l G.2ec8(%a5), %a0
	movea.l -0x28(%a6), %a1
	move.l %a0, (%a1)
L0cb60:
	move.l -0x44(%a6), %d0
	lea.l 0x3ae(%a2), %a2
	move.l %d0, (%a2)
	moveq #86,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x40(%a6)
	tst.l %d0
	beq.s L0cbb0
	move.l %d0, -0x18(%a6)
	move.l %d0, -0x14(%a6)
	move.l %d0, -0x10(%a6)
	move.l %d0, -0xc(%a6)
	lea.l G.338e(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
	lea.l VT.CBureaucrat____(%a5), %a0
	movea.l -0x10(%a6), %a1
	move.l %a0, (%a1)
	lea.l VT.CView(%a5), %a0
	movea.l -0x14(%a6), %a1
	move.l %a0, (%a1)
	lea.l G.2ec8(%a5), %a0
	movea.l -0x18(%a6), %a1
	move.l %a0, (%a1)
L0cbb0:
	move.l -0x40(%a6), %d0
	movea.l %a4, %a3
	lea.l 0x3b2(%a3), %a3
	move.l %d0, (%a3)
	move.l G.022a(%a5), -(%a7)
	move.l G.022a(%a5), -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CViewport..IViewport(%a5)
	move.l G.022a(%a5), -(%a7)
	move.l G.022a(%a5), -(%a7)
	move.l (%a3), -(%a7)
	jsr JT.CViewport..IViewport(%a5)
	move.l #0x1865c, -(%a7)
	clr.l -(%a7)
	move.l %a4, -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x68(%a6)
	tst.l %d0
	bne.s L0cbf6
	clr.l -(%a7)
	jsr JT.exit(%a5)
	addq.w #0x4, %a7
L0cbf6:
	move.l #0x180, -(%a7)
	move.l #0x100, -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l -0x6c(%a6), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.b -(%a7)
	move.l -0x68(%a6), -(%a7)
	movea.l %a4, %a2
	move.l 0x3ae(%a2), -(%a7)
	jsr JT.CViewport..Create(%a5)
	move.l #0x16b20, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CMemory..BankMalloc(%a5)
	move.l %d0, -0x68(%a6)
	tst.l %d0
	bne.s L0cc42
	clr.l -(%a7)
	jsr JT.exit(%a5)
	addq.w #0x4, %a7
L0cc42:
	move.l #0x180, -(%a7)
	move.l #0xf0, -(%a7)
	clr.l -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	moveq #4,%d0
	move.l %d0, -(%a7)
	move.l -0x6c(%a6), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	clr.b -(%a7)
	move.l -0x68(%a6), -(%a7)
	movea.l %a4, %a2
	move.l 0x3b2(%a2), -(%a7)
	jsr JT.CViewport..Create(%a5)
	moveq #42,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x3c(%a6)
	tst.l %d0
	beq.s L0cc96
	move.l %d0, -0x8(%a6)
	move.l %d0, -0x4(%a6)
	lea.l G.338e(%a5), %a3
	movea.l %d0, %a0
	move.l %a3, (%a0)
	movea.l -0x8(%a6), %a0
	move.l %a3, (%a0)
L0cc96:
	move.l -0x3c(%a6), %d0
	move.l %d0, 0x40a(%a2)
	moveq #24,%d1
	move.l %d1, -(%a7)
	moveq #1,%d1
	move.l %d1, -(%a7)
	move.l %d0, -(%a7)
	jsr JT.CControl..IControls(%a5)
	moveq #0,%d0
	movem.l (%a7)+, %d3-%d4/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CME..HideContext:			| 0x0ccba
	link.w %a6, #0xfffc
	movem.l %d3-%d4/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	tst.l 0x3be(%a0)
	beq.s L0ccd0
	bra.s L0cd10
L0ccd0:
	clr.w %d0
	move.w %d0, -0x2(%a6)
	clr.w %d0
	move.w %d0, -0x4(%a6)
	moveq #63,%d0
	move.l %d0, %d4
L0cce0:
	cmpi.l #0x0, %d4
	bmi.s L0cd08
	move.l %d4, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x62(%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	move.l %d4, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x66(%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	subq.l #0x1, %d4
	bra.s L0cce0
L0cd08:
	moveq #1,%d0
	movea.l %a2, %a0
	move.l %d0, 0x3be(%a0)
L0cd10:
	movem.l (%a7)+, %d3-%d4/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CME..ShowContext:			| 0x0cd1c
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	movea.l %a2, %a0
	tst.l 0x3be(%a0)
	bne.s L0cd38
	jmp L0cdd6(%pc)
L0cd38:
	cmpi.l #0xffffffff, %d3
	bne.s L0cd62
	moveq #63,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x62(%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	moveq #63,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x66(%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	bra.s L0cdca
L0cd62:
	clr.l -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x62(%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	clr.l -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x66(%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	cmpi.l #0x1, %d3
	bne.s L0cd8e
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..RefreshPlanes(%a5)
L0cd8e:
	moveq #0,%d0
	move.l %d0, %d4
L0cd92:
	cmpi.l #0x3f, %d4
	bgt.s L0cdca
	move.l %d4, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x62(%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	move.l %d4, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x66(%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	cmpi.l #0x1, %d3
	ble.s L0cdc6
	move.l %d3, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
L0cdc6:
	addq.l #0x1, %d4
	bra.s L0cd92
L0cdca:
	moveq #0,%d0
	movea.l %a2, %a0
	move.l %d0, 0x3be(%a0)
	jsr JT.FlushAllEvents(%a5)
L0cdd6:
	movem.l (%a7)+, %d3-%d4/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CME..DimScreen:			| 0x0cde2
	link.w %a6, #0xffe4
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	moveq #10,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x62(%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	moveq #10,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x66(%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	clr.l -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_col(%a5)
	addq.w #0x8, %a7
	pea.l -0x1c(%a6)
	jsr JT.GetPtr(%a5)
	addq.w #0x4, %a7
L0ce24:
	pea.l -0x14(%a6)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	jsr JT.GetEvent(%a5)
	addq.w #0x8, %a7
	tst.l %d0
	bne.s L0ce54
	pea.l -0x18(%a6)
	jsr JT.GetPtr(%a5)
	addq.w #0x4, %a7
	move.w -0x18(%a6), %d0
	cmp.w -0x1c(%a6), %d0
	bne.s L0ce54
	move.w -0x16(%a6), %d0
	cmp.w -0x1a(%a6), %d0
	beq.s L0ce24
L0ce54:
	jsr JT.GetTicks(%a5)
	movea.l G.3018(%a5), %a0
	move.l %d0, 0xc(%a0)
	moveq #63,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x62(%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	moveq #63,%d0
	move.l %d0, -(%a7)
	movea.l G.022a(%a5), %a0
	move.l 0x66(%a0), -(%a7)
	jsr JT.FctObj..SetContribution(%a5)
	movea.l %a2, %a0
	tst.l 0x36a(%a0)
	beq.s L0ce98
	move.l G.3bf6(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_col(%a5)
	addq.w #0x8, %a7
	bra.s L0cea6
L0ce98:
	move.l G.3c4e(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_col(%a5)
	addq.w #0x8, %a7
L0cea6:
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CME..DoCommand:			| 0x0ceb2
	link.w %a6, #0xfff4
	movem.l %d3-%d4/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l %d4, %d0
	moveq #14,%d1
	cmp.l %d1, %d0
	beq.s L0cee8
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L0cef6
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L0cf08
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.s L0cf28
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.w L0cfd0
	bra.w L0cff2
L0cee8:
	moveq #0,%d0
	movea.l G.34c4(%a5), %a0
	move.l %d0, 0x366(%a0)
	bra.w L0d030
L0cef6:
	movea.l %a3, %a0
	move.l 0x35e(%a0), -(%a7)
	jsr JT.CDispatch..GoBack(%a5)
	tst.l %d0
	beq.s L0cf08
	bra.w L0d030
L0cf08:
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Flush(%a5)
	clr.l -(%a7)
	movea.l %a3, %a0
	move.l 0x3c2(%a0), %d3
	move.l %d3, -(%a7)
	movea.l %d3, %a0
	movea.l (%a0), %a0
	movea.l 0x8(%a0), %a0
	jsr (%a0)
	bra.w L0d030
L0cf28:
	movea.l %a3, %a0
	tst.l 0x36a(%a0)
	beq.s L0cf76
	pea.l G.3c76(%a5)
	clr.l -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	move.l G.3c52(%a5), -(%a7)
	move.l G.3c56(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
	move.l G.3c4e(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_col(%a5)
	addq.w #0x8, %a7
	moveq #0,%d0
	movea.l %a3, %a2
	move.l %d0, 0x36a(%a2)
	moveq #0,%d0
	movea.l 0x40a(%a2), %a0
	move.l %d0, 0x22(%a0)
	bra.w L0d030
L0cf76:
	pea.l G.3c1e(%a5)
	clr.l -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	moveq #16,%d0
	move.l %d0, -(%a7)
	move.l G.3bfa(%a5), -(%a7)
	move.l G.3bfe(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_ptn(%a5)
	lea.l 0x1c(%a7), %a7
	move.l G.3bf6(%a5), -(%a7)
	move.l G.022e(%a5), -(%a7)
	jsr JT.gc_col(%a5)
	addq.w #0x8, %a7
	moveq #1,%d0
	movea.l %a3, %a2
	move.l %d0, 0x36a(%a2)
	moveq #1,%d0
	movea.l 0x40a(%a2), %a0
	move.l %d0, 0x22(%a0)
	move.l G.3bf2(%a5), %d0
	bne.s L0d030
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %a3, -(%a7)
	jsr CME..PlayHelpMsg(%pc)
	moveq #1,%d0
	move.l %d0, G.3bf2(%a5)
	bra.s L0d030
L0cfd0:
	movea.l %a3, %a2
	move.l 0x3c6(%a2), -(%a7)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..Push(%a5)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	move.l %a2, -(%a7)
	movea.l (%a2), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	bra.s L0d030
L0cff2:
	pea.l -0xc(%a6)
	pea.l -0x8(%a6)
	pea.l -0x4(%a6)
	move.l G.2f30(%a5), -(%a7)
	jsr JT.CStack..GetTopEntry(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L0d01c
	movea.l %a3, %a0
	move.l 0x3c2(%a0), %d0
	move.l %d0, -0xc(%a6)
	moveq #0,%d0
	move.l %d0, -0x8(%a6)
L0d01c:
	move.l -0x8(%a6), -(%a7)
	move.l -0xc(%a6), -(%a7)
	movea.l -0xc(%a6), %a0
	movea.l (%a0), %a0
	movea.l 0x8(%a0), %a0
	jsr (%a0)
L0d030:
	movem.l (%a7)+, %d3-%d4/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CME..DoTransition:			| 0x0d03c
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	lea.l 0x3ae(%a2), %a2
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l 0xc(%a6), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	moveq #-3,%d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..Dissolve(%a5)
	clr.l -(%a7)
	clr.l -(%a7)
	movea.l 0x8(%a6), %a3
	lea.l 0x3b2(%a3), %a3
	movea.l (%a3), %a4
	movea.l 0xc(%a4), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a4), -(%a7)
	movea.l (%a2), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	movea.l (%a3), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l 0xc(%a6), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	movea.l (%a3), %a0
	movea.l 0xc(%a0), %a0
	move.b 0x1b(%a0), %d0
	ext.w %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr CME..ShowContext(%pc)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CME..DrawFrame:			| 0x0d0ea
	link.w %a6, #0x0
	movem.l %d3-%d6/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l 0x10(%a6), %d4
	move.l 0x14(%a6), %d5
	movea.l 0x18(%a6), %a3
	movea.l 0x1c(%a6), %a4
	moveq #0,%d0
	move.l %d0, %d6
L0d10e:
	move.l %d6, %d0
	cmp.l %d5, %d0
	bge.s L0d138
	move.l %d3, -(%a7)
	move.l %d4, -(%a7)
	move.l %a3, -(%a7)
	move.l %a4, -(%a7)
	jsr JT.GpFrame2(%a5)
	lea.l 0x10(%a7), %a7
	movea.l %a3, %a0
	subq.w #0x1, (%a0)
	addq.w #0x1, 0x4(%a0)
	addq.w #0x1, 0x6(%a0)
	subq.w #0x1, 0x2(%a0)
	addq.l #0x1, %d6
	bra.s L0d10e
L0d138:
	movem.l (%a7)+, %d3-%d6/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x18(%a7), %a7
	jmp (%a0)

CME..OpenFrame:			| 0x0d146
	link.w %a6, #0xffcc
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d5
	move.l 0x10(%a6), %d6
	move.l 0x14(%a6), %d7
	movea.l 0x20(%a6), %a4
	movea.l %a4, %a2
	move.w 0x4(%a2), %d0
	ext.l %d0
	move.w (%a2), %d3
	ext.l %d3
	sub.l %d3, %d0
	move.l 0x18(%a6), %d1
	jsr JT.LDIVT(%a5)
	move.l %d0, -0x8(%a6)
	move.w 0x6(%a2), %d0
	ext.l %d0
	move.w 0x2(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l 0x18(%a6), %d1
	jsr JT.LDIVT(%a5)
	move.l %d0, -0x4(%a6)
	move.w 0x4(%a2), %d0
	ext.l %d0
	sub.l %d3, %d0
	asr.l #0x1, %d0
	add.l %d3, %d0
	move.l %d0, -0x14(%a6)
	move.w 0x6(%a2), %d0
	ext.l %d0
	move.w 0x2(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	asr.l #0x1, %d0
	move.w 0x2(%a2), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -0x10(%a6)
	movea.l 0x24(%a6), %a2
	moveq #18,%d0
	adda.l %d0, %a2
	lea.l -0x1c(%a6), %a0
	move.l (%a2)+, (%a0)+
	move.l (%a2)+, (%a0)+
	movea.l G.022a(%a5), %a2
	move.w 0x5c(%a2), %d0
	move.w %d0, -0x2e(%a6)
	clr.w %d0
	move.w %d0, -0x32(%a6)
	clr.w %d0
	move.w %d0, -0x34(%a6)
	move.w 0x5a(%a2), %d0
	move.w %d0, -0x30(%a6)
	lea.l -0x34(%a6), %a0
	movea.l 0x24(%a6), %a1
	moveq #18,%d0
	adda.l %d0, %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.w -0x12(%a6), %d3
	move.w %d3, -0x34(%a6)
	move.w -0xe(%a6), %d4
	move.w %d4, -0x32(%a6)
	move.w %d3, -0x30(%a6)
	move.w %d4, -0x2e(%a6)
	moveq #0,%d0
	move.l %d0, -0xc(%a6)
L0d220:
	move.l -0xc(%a6), %d0
	cmp.l -0x8(%a6), %d0
	bgt.w L0d35a
	lea.l -0x34(%a6), %a0
	lea.l -0x2c(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.w -0x12(%a6), %d3
	move.w -0xa(%a6), %d4
	muls.w -0x6(%a6), %d4
	sub.w %d4, %d3
	move.w %d3, -0x34(%a6)
	add.w -0x12(%a6), %d4
	move.w %d4, -0x30(%a6)
	move.w -0xe(%a6), %d3
	move.w -0xa(%a6), %d4
	muls.w -0x2(%a6), %d4
	sub.w %d4, %d3
	move.w %d3, -0x32(%a6)
	add.w -0xe(%a6), %d4
	move.w %d4, -0x2e(%a6)
	movea.l %a4, %a0
	move.w (%a0), %d3
	cmp.w -0x34(%a6), %d3
	ble.s L0d27a
	move.w %d3, -0x34(%a6)
L0d27a:
	movea.l %a4, %a2
	move.w 0x4(%a2), %d0
	cmp.w -0x30(%a6), %d0
	bge.s L0d28e
	move.w 0x4(%a2), %d0
	move.w %d0, -0x30(%a6)
L0d28e:
	movea.l %a4, %a2
	move.w 0x6(%a2), %d0
	cmp.w -0x2e(%a6), %d0
	bge.s L0d2a2
	move.w 0x6(%a2), %d0
	move.w %d0, -0x2e(%a6)
L0d2a2:
	movea.l %a4, %a2
	move.w 0x2(%a2), %d0
	cmp.w -0x32(%a6), %d0
	ble.s L0d2b6
	move.w 0x2(%a2), %d0
	move.w %d0, -0x32(%a6)
L0d2b6:
	move.w -0x34(%a6), -0x24(%a6)
	move.w -0x30(%a6), -0x20(%a6)
	move.w -0x32(%a6), -0x22(%a6)
	move.w -0x2a(%a6), -0x1e(%a6)
	clr.l -(%a7)
	pea.l -0x24(%a6)
	move.l 0x24(%a6), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.w -0x26(%a6), -0x22(%a6)
	move.w -0x2e(%a6), -0x1e(%a6)
	clr.l -(%a7)
	pea.l -0x24(%a6)
	move.l 0x24(%a6), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.w -0x2a(%a6), -0x22(%a6)
	move.w -0x34(%a6), -0x24(%a6)
	move.w -0x2c(%a6), -0x20(%a6)
	move.w -0x26(%a6), -0x1e(%a6)
	clr.l -(%a7)
	pea.l -0x24(%a6)
	move.l 0x24(%a6), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.w -0x28(%a6), -0x24(%a6)
	move.w -0x30(%a6), -0x20(%a6)
	clr.l -(%a7)
	pea.l -0x24(%a6)
	move.l 0x24(%a6), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	move.l %d7, %d0
	beq.s L0d352
	move.l %d7, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
L0d352:
	addq.l #0x1, -0xc(%a6)
	bra.w L0d220
L0d35a:
	move.l 0x24(%a6), -(%a7)
	pea.l -0x34(%a6)
	move.l 0x1c(%a6), -(%a7)
	move.l %d6, -(%a7)
	move.l %d5, -(%a7)
	move.l %a3, -(%a7)
	jsr CME..DrawFrame(%pc)
	lea.l -0x1c(%a6), %a0
	movea.l 0x24(%a6), %a1
	moveq #18,%d0
	adda.l %d0, %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x20(%a7), %a7
	jmp (%a0)

CME..CloseFrame:			| 0x0d38e
	link.w %a6, #0xffe0
	movem.l %d3-%d7/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d4
	move.l 0x10(%a6), %d5
	move.l 0x14(%a6), %d6
	movea.l 0x18(%a6), %a4
	movea.l %a4, %a2
	move.w 0x4(%a2), %d0
	ext.l %d0
	move.w (%a2), %d3
	move.w %d3, %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d5, %d1
	jsr JT.LDIVT(%a5)
	move.l %d0, -0x8(%a6)
	move.w 0x6(%a2), %d0
	ext.l %d0
	move.w 0x2(%a2), %d1
	ext.l %d1
	sub.l %d1, %d0
	move.l %d5, %d1
	jsr JT.LDIVT(%a5)
	move.l %d0, -0x4(%a6)
	move.w %d3, -0x20(%a6)
	move.w 0x4(%a2), %d0
	move.w %d0, -0x1c(%a6)
	move.w 0x2(%a2), %d0
	move.w %d0, -0x1e(%a6)
	move.w 0x6(%a2), %d0
	move.w %d0, -0x1a(%a6)
	moveq #0,%d0
	move.l %d0, %d7
L0d3fc:
	lea.l -0x20(%a6), %a0
	lea.l -0x10(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	move.w -0x6(%a6), %d3
	add.w %d3, -0x20(%a6)
	sub.w %d3, -0x1c(%a6)
	move.w -0x2(%a6), %d3
	add.w %d3, -0x1e(%a6)
	sub.w %d3, -0x1a(%a6)
	move.w -0x20(%a6), %d0
	cmp.w -0x1c(%a6), %d0
	bgt.s L0d434
	move.w -0x1e(%a6), %d0
	cmp.w -0x1a(%a6), %d0
	ble.s L0d470
L0d434:
	move.w %d6, %d3
	sub.w %d3, -0x10(%a6)
	add.w %d3, -0xc(%a6)
	add.w %d3, -0xa(%a6)
	sub.w %d3, -0xe(%a6)
	move.w -0xe(%a6), %d0
	move.w %d0, %d1
	ext.l %d1
	move.l %d1, -(%a7)
	move.w -0x10(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x10(%a6)
	move.l 0x1c(%a6), -(%a7)
	move.l 0x20(%a6), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	bra.w L0d58a
L0d470:
	move.w -0x10(%a6), %d0
	sub.w %d6, %d0
	move.w %d0, -0x18(%a6)
	move.w -0xe(%a6), %d0
	sub.w %d6, %d0
	move.w %d0, -0x16(%a6)
	move.w -0xc(%a6), %d0
	add.w %d6, %d0
	move.w %d0, -0x14(%a6)
	move.w -0x1e(%a6), %d0
	sub.w %d6, %d0
	move.w %d0, -0x12(%a6)
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x18(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x18(%a6)
	move.l 0x1c(%a6), -(%a7)
	move.l 0x20(%a6), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	move.w -0x1a(%a6), %d0
	add.w %d6, %d0
	move.w %d0, -0x16(%a6)
	move.w -0xa(%a6), %d0
	add.w %d6, %d0
	move.w %d0, -0x12(%a6)
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x18(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x18(%a6)
	move.l 0x1c(%a6), -(%a7)
	move.l 0x20(%a6), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	move.w -0x10(%a6), %d0
	sub.w %d6, %d0
	move.w %d0, -0x18(%a6)
	move.w -0x1e(%a6), %d0
	sub.w %d6, %d0
	move.w %d0, -0x16(%a6)
	move.w -0x20(%a6), %d0
	sub.w %d6, %d0
	move.w %d0, -0x14(%a6)
	move.w -0x1a(%a6), %d0
	add.w %d6, %d0
	move.w %d0, -0x12(%a6)
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x18(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x18(%a6)
	move.l 0x1c(%a6), -(%a7)
	move.l 0x20(%a6), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	move.w -0x1c(%a6), %d0
	add.w %d6, %d0
	move.w %d0, -0x18(%a6)
	move.w -0xc(%a6), %d0
	add.w %d6, %d0
	move.w %d0, -0x14(%a6)
	move.w -0x16(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	move.w -0x18(%a6), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	pea.l -0x18(%a6)
	move.l 0x1c(%a6), -(%a7)
	move.l 0x20(%a6), -(%a7)
	jsr JT.GpCopy(%a5)
	lea.l 0x14(%a7), %a7
	move.l %d4, %d0
	beq.s L0d584
	move.l %d4, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
L0d584:
	addq.l #0x1, %d7
	bra.w L0d3fc
L0d58a:
	movem.l (%a7)+, %d3-%d7/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x1c(%a7), %a7
	jmp (%a0)

CME..ErrorMessage:			| 0x0d598
	link.w %a6, #0xffd4
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	move.l 0xc(%a6), %d3
	lea.l G.3b40(%a5), %a0
	lea.l -0x20(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	clr.l -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..UseSegment(%a5)
	move.l #0x504c5445, -(%a7)	| 'PLTE'
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x2c(%a6)
	movea.l %d0, %a0
	clr.b 0x4(%a0)
	clr.b 0x5(%a0)
	clr.b 0x6(%a0)
	move.l 0x8(%a6), -(%a7)
	jsr CME..HideContext(%pc)
	clr.l -(%a7)
	move.l -0x2c(%a6), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l -0x2c(%a6), -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlte(%a5)
	moveq #8,%d0
	movea.l 0x8(%a6), %a2
	lea.l 0x3ae(%a2), %a2
	movea.l (%a2), %a0
	move.l %d0, 0x4c(%a0)
	moveq #8,%d0
	movea.l 0x8(%a6), %a3
	lea.l 0x3b2(%a3), %a3
	movea.l (%a3), %a0
	move.l %d0, 0x4c(%a0)
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	move.b #0x4, 0x1c(%a0)
	movea.l (%a3), %a0
	movea.l 0xc(%a0), %a0
	move.b #0x4, 0x1c(%a0)
	clr.l -(%a7)
	movea.l (%a2), %a4
	movea.l 0xc(%a4), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	move.l 0xc(%a4), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	clr.l -(%a7)
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	movea.l (%a3), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GpBox(%a5)
	lea.l 0xc(%a7), %a7
	clr.l -(%a7)
	move.l G.022a(%a5), -(%a7)
	jsr JT.CVideo..SetPlaneOrder(%a5)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l 0x8(%a6), -(%a7)
	jsr CME..ShowContext(%pc)
	movea.l (%a2), %a0
	movea.l 0xc(%a0), %a0
	moveq #18,%d0
	adda.l %d0, %a0
	lea.l -0x28(%a6), %a1
	move.l (%a0)+, (%a1)+
	move.l (%a0)+, (%a1)+
	moveq #40,%d0
	move.w %d0, -0x26(%a6)
	move.l %d3, %d4
L0d6a2:
	move.l #0x54455854, -(%a7)	| 'TEXT'
	move.l %d4, -(%a7)
	move.l G.2f38(%a5), -(%a7)
	jsr JT.CResource..GetResource(%a5)
	move.l %d0, -0x18(%a6)
	tst.l %d0
	bne.s L0d6bc
	bra.s L0d738
L0d6bc:
	move.w -0x24(%a6), %d0
	ext.l %d0
	move.w -0x28(%a6), %d1
	ext.l %d1
	sub.l %d1, %d0
	movea.l %d0, %a2
	move.l G.3afc(%a5), -(%a7)
	move.l -0x18(%a6), -(%a7)
	jsr JT.GStringWidth(%a5)
	addq.w #0x8, %a7
	move.l %d0, %d1
	move.l %a2, %d0
	sub.l %d1, %d0
	asr.l #0x1, %d0
	move.l %d0, %d5
	moveq #1,%d1
	move.l %d1, -(%a7)
	move.l %d4, %d1
	addi.l #0xfffffc18, %d1
	move.l %d1, %d2
	mulu.w #0xe, %d1
	swap %d2
	mulu.w #0xe, %d2
	swap %d2
	clr.w %d2
	add.l %d2, %d1
	move.w -0x26(%a6), %d2
	ext.l %d2
	add.l %d2, %d1
	move.l %d1, -(%a7)
	move.w -0x28(%a6), %d1
	ext.l %d1
	add.l %d0, %d1
	move.l %d1, -(%a7)
	move.l -0x18(%a6), -(%a7)
	move.l G.3afc(%a5), -(%a7)
	movea.l 0x8(%a6), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
	addq.l #0x1, %d4
	bra.w L0d6a2
L0d738:
	jsr JT.FlushAllEvents(%a5)
L0d73c:
	pea.l -0x14(%a6)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	jsr JT.GetEvent(%a5)
	addq.w #0x8, %a7
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L0d752
	bra.s L0d73c
L0d752:
	cmpi.b #0x1, -0xc(%a6)
	bne.w L0d7de
	addq.l #0x1, %d4
L0d75e:
	pea.l -0x14(%a6)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	jsr JT.GetEvent(%a5)
	addq.w #0x8, %a7
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L0d774
	bra.s L0d75e
L0d774:
	move.b -0xc(%a6), %d0
	bne.s L0d7de
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l %d4, %d0
	addi.l #0xfffffc18, %d0
	move.l %d0, %d1
	mulu.w #0xe, %d0
	swap %d1
	mulu.w #0xe, %d1
	swap %d1
	clr.w %d1
	add.l %d1, %d0
	move.w -0x26(%a6), %d1
	ext.l %d1
	add.l %d1, %d0
	move.l %d0, -(%a7)
	move.w -0x28(%a6), %d0
	ext.l %d0
	add.l %d5, %d0
	move.l %d0, -(%a7)
	pea.l G.3610(%a5)
	move.l G.3afc(%a5), -(%a7)
	movea.l 0x8(%a6), %a0
	movea.l 0x3ae(%a0), %a0
	move.l 0xc(%a0), -(%a7)
	jsr JT.GDrawText(%a5)
	lea.l 0x18(%a7), %a7
L0d7c8:
	pea.l -0x14(%a6)
	moveq #-1,%d0
	move.l %d0, -(%a7)
	jsr JT.GetEvent(%a5)
	addq.w #0x8, %a7
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L0d7de
	bra.s L0d7c8
L0d7de:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CME..PlayHelp:			| 0x0d7ea
	link.w %a6, #0x0
	movem.l %d3-%d5/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d4
	movea.l 0x10(%a6), %a3
	cmpi.l #0x1, %d4
	bne.s L0d818
	move.l %d4, -(%a7)
	move.l %a2, -(%a7)
	movea.l %a2, %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	jmp L0dd96(%pc)
L0d818:
	move.l %d4, %d0
	moveq #4,%d1
	cmp.l %d1, %d0
	beq.s L0d854
	moveq #3,%d1
	cmp.l %d1, %d0
	beq.s L0d85c
	moveq #13,%d1
	cmp.l %d1, %d0
	beq.s L0d864
	moveq #2,%d1
	cmp.l %d1, %d0
	beq.s L0d86c
	moveq #10,%d1
	cmp.l %d1, %d0
	beq.s L0d874
	moveq #9,%d1
	cmp.l %d1, %d0
	beq.s L0d87c
	moveq #11,%d1
	cmp.l %d1, %d0
	beq.s L0d884
	moveq #12,%d1
	cmp.l %d1, %d0
	beq.s L0d88c
	cmpi.l #0x147, %d0
	beq.s L0d894
	bra.s L0d89c
L0d854:
	moveq #102,%d0
	move.l %d0, %d5
	bra.w L0dd8e
L0d85c:
	moveq #101,%d0
	move.l %d0, %d5
	bra.w L0dd8e
L0d864:
	moveq #105,%d0
	move.l %d0, %d5
	bra.w L0dd8e
L0d86c:
	moveq #2,%d0
	move.l %d0, %d5
	bra.w L0dd8e
L0d874:
	moveq #103,%d0
	move.l %d0, %d5
	bra.w L0dd8e
L0d87c:
	moveq #104,%d0
	move.l %d0, %d5
	bra.w L0dd8e
L0d884:
	moveq #103,%d0
	move.l %d0, %d5
	bra.w L0dd8e
L0d88c:
	moveq #104,%d0
	move.l %d0, %d5
	bra.w L0dd8e
L0d894:
	moveq #107,%d0
	move.l %d0, %d5
	bra.w L0dd8e
L0d89c:
	movea.l %a2, %a0
	movea.l 0x3c2(%a0), %a0
	cmpa.l %a3, %a0
	bne.s L0d8b8
	cmpi.l #0xe, %d4
	bne.w L0dd8c
	moveq #3,%d0
	move.l %d0, %d5
	bra.w L0dd8e
L0d8b8:
	movea.l %a2, %a0
	movea.l 0x3de(%a0), %a0
	cmpa.l %a3, %a0
	bne.s L0d934
	move.l %d4, %d0
	cmpi.l #0x144, %d0
	beq.s L0d8f8
	cmpi.l #0x145, %d0
	beq.s L0d902
	cmpi.l #0x11b, %d0
	beq.s L0d90c
	cmpi.l #0x11c, %d0
	beq.s L0d916
	cmpi.l #0x10b, %d0
	beq.s L0d920
	cmpi.l #0x117, %d0
	beq.s L0d92a
	bra.w L0dd8c
L0d8f8:
	move.l #0xcc, %d5
	bra.w L0dd8e
L0d902:
	move.l #0xcd, %d5
	bra.w L0dd8e
L0d90c:
	move.l #0xcb, %d5
	bra.w L0dd8e
L0d916:
	move.l #0xca, %d5
	bra.w L0dd8e
L0d920:
	move.l #0xcf, %d5
	bra.w L0dd8e
L0d92a:
	move.l #0xce, %d5
	bra.w L0dd8e
L0d934:
	movea.l %a2, %a0
	movea.l 0x3e2(%a0), %a0
	cmpa.l %a3, %a0
	bne.s L0d968
	move.l %d4, %d0
	cmpi.l #0x144, %d0
	beq.s L0d954
	cmpi.l #0x145, %d0
	beq.s L0d95e
	bra.w L0dd8c
L0d954:
	move.l #0xcc, %d5
	bra.w L0dd8e
L0d95e:
	move.l #0xcd, %d5
	bra.w L0dd8e
L0d968:
	movea.l %a2, %a0
	movea.l 0x406(%a0), %a0
	cmpa.l %a3, %a0
	bne.s L0d9e4
	move.l %d4, %d0
	cmpi.l #0x124, %d0
	beq.s L0d9a8
	cmpi.l #0x125, %d0
	beq.s L0d9b2
	cmpi.l #0x126, %d0
	beq.s L0d9bc
	cmpi.l #0x127, %d0
	beq.s L0d9c6
	cmpi.l #0x128, %d0
	beq.s L0d9d0
	cmpi.l #0x129, %d0
	beq.s L0d9da
	bra.w L0dd8c
L0d9a8:
	move.l #0x12d, %d5
	bra.w L0dd8e
L0d9b2:
	move.l #0x12e, %d5
	bra.w L0dd8e
L0d9bc:
	move.l #0x12f, %d5
	bra.w L0dd8e
L0d9c6:
	move.l #0x130, %d5
	bra.w L0dd8e
L0d9d0:
	move.l #0x131, %d5
	bra.w L0dd8e
L0d9da:
	move.l #0x132, %d5
	bra.w L0dd8e
L0d9e4:
	movea.l %a2, %a0
	movea.l 0x3d2(%a0), %a0
	cmpa.l %a3, %a0
	bne.s L0da02
	cmpi.l #0x120, %d4
	bne.w L0dd8c
	move.l #0x191, %d5
	bra.w L0dd8e
L0da02:
	movea.l %a2, %a0
	movea.l 0x3c6(%a0), %a0
	cmpa.l %a3, %a0
	bne.s L0da36
	move.l %d4, %d0
	cmpi.l #0x11a, %d0
	beq.s L0da22
	cmpi.l #0x119, %d0
	beq.s L0da2c
	bra.w L0dd8c
L0da22:
	move.l #0x57a, %d5
	bra.w L0dd8e
L0da2c:
	move.l #0x579, %d5
	bra.w L0dd8e
L0da36:
	movea.l %a2, %a0
	movea.l 0x3f6(%a0), %a0
	cmpa.l %a3, %a0
	bne.s L0da8e
	move.l %d4, %d0
	cmpi.l #0x101, %d0
	beq.s L0da66
	cmpi.l #0x104, %d0
	beq.s L0da70
	cmpi.l #0x144, %d0
	beq.s L0da7a
	cmpi.l #0x145, %d0
	beq.s L0da84
	bra.w L0dd8c
L0da66:
	move.l #0x1f6, %d5
	bra.w L0dd8e
L0da70:
	move.l #0x1f5, %d5
	bra.w L0dd8e
L0da7a:
	move.l #0x1f7, %d5
	bra.w L0dd8e
L0da84:
	move.l #0x1f8, %d5
	bra.w L0dd8e
L0da8e:
	movea.l %a2, %a0
	movea.l 0x3fa(%a0), %a0
	cmpa.l %a3, %a0
	bne.w L0db2e
	move.l %d4, %d0
	cmpi.l #0x101, %d0
	beq.s L0dad8
	cmpi.l #0x104, %d0
	beq.s L0dae2
	cmpi.l #0x11b, %d0
	beq.s L0daec
	cmpi.l #0x11c, %d0
	beq.s L0daf6
	cmpi.l #0x116, %d0
	beq.s L0db00
	cmpi.l #0x118, %d0
	beq.s L0db0a
	cmpi.l #0x117, %d0
	beq.s L0db14
	bra.w L0dd8c
L0dad8:
	move.l #0x1f6, %d5
	bra.w L0dd8e
L0dae2:
	move.l #0x1f5, %d5
	bra.w L0dd8e
L0daec:
	move.l #0x259, %d5
	bra.w L0dd8e
L0daf6:
	move.l #0x25a, %d5
	bra.w L0dd8e
L0db00:
	move.l #0x25d, %d5
	bra.w L0dd8e
L0db0a:
	move.l #0x25c, %d5
	bra.w L0dd8e
L0db14:
	move.l G.2f40(%a5), %d0
	beq.s L0db24
	move.l #0x25b, %d5
	bra.w L0dd8e
L0db24:
	move.l #0x262, %d5
	bra.w L0dd8e
L0db2e:
	movea.l %a2, %a0
	movea.l 0x3fe(%a0), %a0
	cmpa.l %a3, %a0
	bne.w L0dbce
	move.l %d4, %d0
	cmpi.l #0x101, %d0
	beq.s L0db78
	cmpi.l #0x104, %d0
	beq.s L0db82
	cmpi.l #0x11b, %d0
	beq.s L0db8c
	cmpi.l #0x11c, %d0
	beq.s L0db96
	cmpi.l #0x116, %d0
	beq.s L0dba0
	cmpi.l #0x118, %d0
	beq.s L0dbaa
	cmpi.l #0x117, %d0
	beq.s L0dbb4
	bra.w L0dd8c
L0db78:
	move.l #0x1f6, %d5
	bra.w L0dd8e
L0db82:
	move.l #0x1f5, %d5
	bra.w L0dd8e
L0db8c:
	move.l #0x2bd, %d5
	bra.w L0dd8e
L0db96:
	move.l #0x2be, %d5
	bra.w L0dd8e
L0dba0:
	move.l #0x2c1, %d5
	bra.w L0dd8e
L0dbaa:
	move.l #0x2c0, %d5
	bra.w L0dd8e
L0dbb4:
	move.l G.2f40(%a5), %d0
	beq.s L0dbc4
	move.l #0x2bf, %d5
	bra.w L0dd8e
L0dbc4:
	move.l #0x2c6, %d5
	bra.w L0dd8e
L0dbce:
	movea.l %a2, %a0
	movea.l 0x402(%a0), %a0
	cmpa.l %a3, %a0
	bne.s L0dc4a
	move.l %d4, %d0
	cmpi.l #0x101, %d0
	beq.s L0dc0e
	cmpi.l #0x104, %d0
	beq.s L0dc18
	cmpi.l #0x11b, %d0
	beq.s L0dc22
	cmpi.l #0x11c, %d0
	beq.s L0dc2c
	cmpi.l #0x116, %d0
	beq.s L0dc36
	cmpi.l #0x118, %d0
	beq.s L0dc40
	bra.w L0dd8c
L0dc0e:
	move.l #0x1f6, %d5
	bra.w L0dd8e
L0dc18:
	move.l #0x1f5, %d5
	bra.w L0dd8e
L0dc22:
	move.l #0x322, %d5
	bra.w L0dd8e
L0dc2c:
	move.l #0x321, %d5
	bra.w L0dd8e
L0dc36:
	move.l #0x324, %d5
	bra.w L0dd8e
L0dc40:
	move.l #0x323, %d5
	bra.w L0dd8e
L0dc4a:
	movea.l %a2, %a0
	movea.l 0x428(%a0), %a0
	cmpa.l %a3, %a0
	bne.w L0dcda
	move.l %d4, %d0
	cmpi.l #0x101, %d0
	beq.s L0dc94
	cmpi.l #0x104, %d0
	beq.s L0dc9e
	cmpi.l #0x144, %d0
	beq.s L0dca8
	cmpi.l #0x145, %d0
	beq.s L0dcb2
	cmpi.l #0x116, %d0
	beq.s L0dcbc
	cmpi.l #0x118, %d0
	beq.s L0dcc6
	cmpi.l #0x117, %d0
	beq.s L0dcd0
	bra.w L0dd8c
L0dc94:
	move.l #0x1f6, %d5
	bra.w L0dd8e
L0dc9e:
	move.l #0x1f5, %d5
	bra.w L0dd8e
L0dca8:
	move.l #0x1f7, %d5
	bra.w L0dd8e
L0dcb2:
	move.l #0x1f8, %d5
	bra.w L0dd8e
L0dcbc:
	move.l #0x385, %d5
	bra.w L0dd8e
L0dcc6:
	move.l #0x387, %d5
	bra.w L0dd8e
L0dcd0:
	move.l #0x386, %d5
	bra.w L0dd8e
L0dcda:
	movea.l %a2, %a0
	movea.l 0x3ca(%a0), %a0
	cmpa.l %a3, %a0
	bne.s L0dcfc
	move.l %d4, %d0
	cmpi.l #0x105, %d0
	beq.s L0dcf2
	bra.w L0dd8c
L0dcf2:
	move.l #0x3e9, %d5
	bra.w L0dd8e
L0dcfc:
	movea.l %a2, %a0
	movea.l 0x3ee(%a0), %a0
	cmpa.l %a3, %a0
	bne.s L0dd3a
	move.l %d4, %d0
	cmpi.l #0x121, %d0
	beq.s L0dd22
	cmpi.l #0x122, %d0
	beq.s L0dd2a
	cmpi.l #0x110, %d0
	beq.s L0dd32
	bra.s L0dd8c
L0dd22:
	move.l #0x4b1, %d5
	bra.s L0dd8e
L0dd2a:
	move.l #0x4b2, %d5
	bra.s L0dd8e
L0dd32:
	move.l #0x4b3, %d5
	bra.s L0dd8e
L0dd3a:
	movea.l %a2, %a0
	movea.l 0x3e6(%a0), %a0
	cmpa.l %a3, %a0
	bne.s L0dd5e
	move.l %d4, %d3
	cmpi.l #0x12a, %d3
	blt.s L0dd8c
	cmpi.l #0x13d, %d3
	bge.s L0dd8c
	move.l #0x515, %d5
	bra.s L0dd8e
L0dd5e:
	movea.l %a2, %a0
	movea.l 0x3ea(%a0), %a0
	cmpa.l %a3, %a0
	bne.s L0dd8c
	move.l %d4, %d0
	cmpi.l #0x11b, %d0
	beq.s L0dd7c
	cmpi.l #0x11c, %d0
	beq.s L0dd84
	bra.s L0dd8c
L0dd7c:
	move.l #0x516, %d5
	bra.s L0dd8e
L0dd84:
	move.l #0x517, %d5
	bra.s L0dd8e
L0dd8c:
	bra.s L0dd96
L0dd8e:
	move.l %d5, -(%a7)
	move.l %a2, -(%a7)
	jsr CME..PlayHelpMsg(%pc)
L0dd96:
	movem.l (%a7)+, %d3-%d5/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xc(%a7), %a7
	jmp (%a0)

CME..PlayHelpMsg:			| 0x0dda4
	link.w %a6, #0xff38
	movem.l %d3-%d5/%a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	movea.l %a3, %a0
	move.l 0x444(%a0), %d0
	movea.l %d0, %a4
	moveq #0,%d0
	move.l %d0, %d4
L0ddc0:
	movea.l %a3, %a0
	move.w 0x442(%a0), %d0
	ext.l %d0
	cmp.l %d4, %d0
	ble.s L0ddde
	movea.l %a4, %a0
	move.w (%a0), %d0
	ext.l %d0
	cmp.l %d3, %d0
	bne.s L0ddd8
	bra.s L0ddde
L0ddd8:
	addq.l #0x1, %d4
	addq.w #0x6, %a4
	bra.s L0ddc0
L0ddde:
	movea.l %a3, %a0
	move.w 0x442(%a0), %d0
	ext.l %d0
	cmp.l %d4, %d0
	bne.s L0ddee
	jmp L0dfba(%pc)
L0ddee:
	movea.l %a3, %a0
	move.l 0x43c(%a0), -(%a7)
	movea.l %a4, %a2
	move.w 0x2(%a2), %d0
	ext.l %d0
	move.l %d0, -(%a7)
	clr.l -(%a7)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SetPos(%a5)
	clr.w %d0
	move.w %d0, G.0022(%a5)
	clr.w %d0
	move.w %d0, G.0020(%a5)
	moveq #1,%d0
	move.l %d0, G.001e(%a5)
	moveq #1,%d0
	move.w 0x4(%a2), %d1
	ext.l %d1
	asl.l %d1, %d0
	move.l %d0, G.001a(%a5)
	moveq #1,%d0
	move.w 0x4(%a2), %d1
	asl.w %d1, %d0
	move.w %d0, G.0016(%a5)
	moveq #0,%d0
	move.l %d0, G.0014(%a5)
	moveq #0,%d0
	move.l %d0, G.0010(%a5)
	moveq #0,%d0
	move.l %d0, G.000c(%a5)
	moveq #1,%d0
	move.l %d0, -0xc8(%a6)
L0de4c:
	move.l -0xc8(%a6), %d0
	moveq #3,%d1
	and.l %d1, %d0
	beq.s L0de7a
	pea.l -0xc0(%a6)
	pea.l -0xc4(%a6)
	pea.l -0xc8(%a6)
	move.l G.022e(%a5), -(%a7)
	jsr JT.pt_coord(%a5)
	lea.l 0x10(%a7), %a7
	moveq #4,%d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	bra.s L0de4c
L0de7a:
	movea.l %a3, %a0
	move.l 0x43c(%a0), -(%a7)
	pea.l G.0022(%a5)
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..SS_Play(%a5)
L0de8c:
	move.w G.0022(%a5), %d0
	ext.l %d0
	andi.l #0x101, %d0
	bne.s L0dedc
	pea.l -0xc0(%a6)
	pea.l -0xc4(%a6)
	pea.l -0xc8(%a6)
	move.l G.022e(%a5), -(%a7)
	jsr JT.pt_coord(%a5)
	lea.l 0x10(%a7), %a7
	move.l -0xc4(%a6), %d0
	asr.l #0x1, %d0
	move.w %d0, -0xbc(%a6)
	move.l -0xc0(%a6), %d0
	asr.l #0x1, %d0
	move.w %d0, -0xba(%a6)
	move.l -0xbc(%a6), -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DoIdle(%a5)
	move.l -0xc8(%a6), %d0
	moveq #3,%d1
	and.l %d1, %d0
	beq.s L0de8c
L0dedc:
	moveq #10,%d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	moveq #0,%d0
	move.l %d0, %d4
L0deea:
	cmpi.l #0x20, %d4
	bcc.s L0df06
	lea.l G.00be(%a5), %a0
	move.l %d4, %d0
	asl.l #0x2, %d0
	lea.l G.00a2(%a5), %a1
	move.l %a0, (%a1, %d0.w)
	addq.l #0x1, %d4
	bra.s L0deea
L0df06:
	clr.b G.00be(%a5)
	clr.w %d0
	move.w %d0, G.00ba(%a5)
	moveq #0,%d0
	move.l %d0, G.00b8(%a5)
	movea.l %a3, %a2
	move.l 0x110(%a2), %d0
	move.l 0x222(%a2), %d1
	cmp.l %d1, %d0
	ble.s L0df2e
	move.l 0x8(%a2), %d0
	move.l %d0, G.00b4(%a5)
	bra.s L0df38
L0df2e:
	movea.l %a3, %a0
	move.l 0x11a(%a0), %d0
	move.l %d0, G.00b4(%a5)
L0df38:
	moveq #0,%d0
	move.l %d0, G.00b0(%a5)
	moveq #0,%d0
	move.l %d0, G.00a6(%a5)
	lea.l G.00a2(%a5), %a2
	move.l %a2, G.0014(%a5)
	move.l %a2, G.0010(%a5)
	move.l %a2, G.000c(%a5)
	clr.w %d0
	move.w %d0, G.0016(%a5)
	moveq #1,%d0
	movea.l %a4, %a0
	move.w 0x4(%a0), %d1
	ext.l %d1
	asl.l %d1, %d0
	move.l %d0, G.001a(%a5)
	movea.l G.2e64(%a5), %a0
	move.l 0x4(%a0), -(%a7)
	jsr JT.ss_cchan(%a5)
	addq.w #0x4, %a7
	moveq #0,%d0
	move.l %d0, G.001e(%a5)
	jsr JT.GetTicks(%a5)
	moveq #100,%d1
	add.l %d1, %d0
	move.l %d0, %d5
L0df88:
	move.w G.0022(%a5), %d0
	ext.l %d0
	andi.l #0x100, %d0
	bne.s L0dfb6
	moveq #1,%d0
	move.l %d0, -(%a7)
	jsr JT.tsleep(%a5)
	addq.w #0x4, %a7
	jsr JT.GetTicks(%a5)
	cmp.l %d5, %d0
	bls.s L0df88
	movea.l G.2e64(%a5), %a0
	move.l 0x4(%a0), -(%a7)
	jsr JT.ss_abort(%a5)
	addq.w #0x4, %a7
L0dfb6:
	jsr JT.FlushAllEvents(%a5)
L0dfba:
	movem.l (%a7)+, %d3-%d5/%a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
