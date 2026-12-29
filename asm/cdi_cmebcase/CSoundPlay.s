CSoundPlay..ISoundPlay:			| 0x14bac
	link.w %a6, #0xffe0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a4
	movea.l %a4, %a2
	move.l 0x14(%a6), 0x4(%a2)
	pea.l G.3880(%a5)	| "SOUNDS"
	move.l G.2e64(%a5), -(%a7)
	jsr JT.CVirtualFile..Open(%a5)
	move.l %d0, 0xc(%a2)
	moveq #0,%d0
	move.l %d0, 0x10(%a2)
	move.l 0x10(%a6), 0xaa(%a2)
	moveq #118,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x20(%a6)
	tst.l %d0
	beq.s L14c02
	move.l %d0, -0x14(%a6)
	move.l %d0, -0x10(%a6)
	lea.l G.338e(%a5), %a3
	movea.l %d0, %a0
	move.l %a3, (%a0)
	movea.l -0x14(%a6), %a0
	move.l %a3, (%a0)
L14c02:
	move.l -0x20(%a6), %d0
	move.l %d0, 0x20(%a2)
	clr.l -(%a7)
	clr.l -(%a7)
	move.l 0x20(%a2), -(%a7)
	jsr JT.CMatch..IMatch(%a5)
	move.l 0xc(%a6), 0x24(%a2)
	moveq #104,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x1c(%a6)
	tst.l %d0
	beq.s L14c42
	move.l %d0, -0xc(%a6)
	move.l %d0, -0x8(%a6)
	lea.l G.338e(%a5), %a3
	movea.l %d0, %a0
	move.l %a3, (%a0)
	movea.l -0xc(%a6), %a0
	move.l %a3, (%a0)
L14c42:
	move.l -0x1c(%a6), %d0
	move.l %d0, 0x158(%a2)
	move.l %d0, -(%a7)
	jsr JT.CSound..ISound(%a5)
	moveq #0,%d0
	move.l %d0, 0x18(%a2)
	moveq #0,%d0
	move.l %d0, 0xba(%a2)
	moveq #0,%d0
	move.l %d0, 0xbe(%a2)
	moveq #30,%d0
	move.l %d0, -(%a7)
	jsr JT.__nw(%a5)
	move.l %d0, -0x18(%a6)
	tst.l %d0
	beq.s L14c7e
	move.l %d0, -0x4(%a6)
	lea.l G.2f3c(%a5), %a0
	movea.l %d0, %a1
	move.l %a0, (%a1)
L14c7e:
	move.l -0x18(%a6), %d0
	move.l %d0, 0x148(%a2)
	moveq #0,%d0
	move.l %d0, 0x14c(%a2)
	clr.w %d0
	move.w %d0, 0xe6(%a2)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CSoundPlay..Start:			| 0x14ca0
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l %a3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CPicture..Start(%a5)
	moveq #0,%d0
	movea.l %a2, %a0
	movea.l 0x158(%a0), %a0
	move.l %d0, 0x4(%a0)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CSoundPlay..DoCommand:			| 0x14cd0
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	move.l %d3, %d0
	cmpi.l #0x116, %d0
	beq.s L14d28
	cmpi.l #0x117, %d0
	beq.w L14d84
	cmpi.l #0x118, %d0
	beq.w L14dba
	cmpi.l #0x144, %d0
	beq.w L14de4
	cmpi.l #0x145, %d0
	beq.w L14df8
	moveq #1,%d1
	cmp.l %d1, %d0
	beq.w L14e0c
	cmpi.l #0x101, %d0
	beq.w L14e0c
	bra.w L14e0c
L14d28:
	movea.l %a3, %a2
	lea.l 0x158(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CSound..CloseSound(%a5)
	movea.l %a3, %a0
	moveq #122,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	movea.l %a3, %a0
	move.l 0xc(%a0), -(%a7)
	move.l 0x14(%a0), -(%a7)
	move.l 0xf0(%a0), -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CSound..StartSound(%a5)
	moveq #1,%d0
	move.l %d0, G.3884(%a5)
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x12e, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	bra.w L14e1e
L14d84:
	movea.l %a3, %a0
	move.l 0x158(%a0), -(%a7)
	jsr JT.CSound..CloseSound(%a5)
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x12e, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	bra.s L14e1e
L14dba:
	movea.l %a3, %a2
	lea.l 0x158(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CSound..CloseSound(%a5)
	movea.l %a3, %a0
	moveq #122,%d0
	adda.l %d0, %a0
	move.l %a0, -(%a7)
	movea.l %a3, %a0
	move.l 0xc(%a0), -(%a7)
	move.l 0x14(%a0), -(%a7)
	move.l 0xf0(%a0), -(%a7)
	move.l (%a2), -(%a7)
	jsr JT.CSound..StartSound(%a5)
	bra.s L14e1e
L14de4:
	movea.l %a3, %a2
	move.l 0x158(%a2), -(%a7)
	jsr JT.CSound..CloseSound(%a5)
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CPicture..DoCommand(%a5)
	bra.s L14e1e
L14df8:
	movea.l %a3, %a2
	move.l 0x158(%a2), -(%a7)
	jsr JT.CSound..CloseSound(%a5)
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CPicture..DoCommand(%a5)
	bra.s L14e1e
L14e0c:
	movea.l %a3, %a2
	move.l 0x158(%a2), -(%a7)
	jsr JT.CSound..CloseSound(%a5)
	move.l %d3, -(%a7)
	move.l %a2, -(%a7)
	jsr JT.CPicture..DoCommand(%a5)
L14e1e:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CSoundPlay..DoIdle:			| 0x14e2a
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l %a3, %a2
	lea.l 0x158(%a2), %a2
	move.l (%a2), -(%a7)
	jsr JT.CSound..DoIdle(%a5)
	movea.l (%a2), %a0
	tst.l 0x4(%a0)
	beq.s L14e58
	jsr JT.GetTicks(%a5)
	movea.l G.3018(%a5), %a0
	move.l %d0, 0xc(%a0)
	bra.s L14e8e
L14e58:
	move.l G.3884(%a5), %d0
	beq.s L14e8e
	move.l #0x12c, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..EnableControl(%a5)
	move.l #0x12d, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	move.l #0x12e, -(%a7)
	move.l G.301c(%a5), -(%a7)
	jsr JT.CControl..DisableControl(%a5)
	moveq #0,%d0
	move.l %d0, G.3884(%a5)
L14e8e:
	move.l %a3, -(%a7)
	jsr JT.CPicture..DoIdle(%a5)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)
