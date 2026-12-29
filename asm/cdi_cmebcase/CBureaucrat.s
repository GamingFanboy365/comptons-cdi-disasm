CBureaucrat..IBureaucrat:			| 0x24716
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movea.l %a2, %a0
	move.l %a3, 0x4(%a0)
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CBureaucrat..Dispose:			| 0x24738
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CBureaucrat..GetSupervisor:			| 0x2474c
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l %a2, %a0
	move.l 0x4(%a0), %d0
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CBureaucrat..Start:			| 0x24766
	link.w %a6, #0x0
	movem.l %a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	movem.l (%a7)+, %a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CBureaucrat..DoKeyDown:			| 0x24782
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.b 0x10(%a6), -(%a7)
	move.l %a4, -(%a7)
	movea.l %a3, %a2
	move.l 0x4(%a2), -(%a7)
	movea.l 0x4(%a2), %a0
	movea.l (%a0), %a0
	movea.l 0x14(%a0), %a0
	jsr (%a0)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xa(%a7), %a7
	jmp (%a0)

CBureaucrat..DoKeyUp:			| 0x247b8
	link.w %a6, #0x0
	movem.l %a2-%a4, -(%a7)
	movea.l 0x8(%a6), %a3
	movea.l 0xc(%a6), %a4
	move.b 0x10(%a6), -(%a7)
	move.l %a4, -(%a7)
	movea.l %a3, %a2
	move.l 0x4(%a2), -(%a7)
	movea.l 0x4(%a2), %a0
	movea.l (%a0), %a0
	movea.l 0x18(%a0), %a0
	jsr (%a0)
	movem.l (%a7)+, %a2-%a4
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0xa(%a7), %a7
	jmp (%a0)

CBureaucrat..DoCommand:			| 0x247ee
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a3
	move.l 0xc(%a6), %d3
	movea.l %a3, %a2
	tst.l 0x4(%a2)
	beq.s L24818
	move.l %d3, -(%a7)
	move.l 0x4(%a2), -(%a7)
	movea.l 0x4(%a2), %a0
	movea.l (%a0), %a0
	movea.l 0x1c(%a0), %a0
	jsr (%a0)
L24818:
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CBureaucrat..DoIdle:			| 0x24824
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CBureaucrat..DoHelp:			| 0x24838
	link.w %a6, #0x0
	move.l %a2, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l (%a7)+, %a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CBureaucrat..DoClick:			| 0x2484c
	link.w %a6, #0x0
	movem.l %d3/%a2-%a3, -(%a7)
	movea.l 0x8(%a6), %a2
	movea.l 0xc(%a6), %a3
	move.l 0x10(%a6), %d3
	movem.l (%a7)+, %d3/%a2-%a3
	unlk %a6
	movea.l (%a7)+, %a0
	lea.l 0x10(%a7), %a7
	jmp (%a0)

CBureaucrat..DoEnter:			| 0x2486e
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CBureaucrat..DoLeave:			| 0x2488a
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CBureaucrat..LoadResourceSegment:			| 0x248a6
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	move.l %d3, -(%a7)
	movea.l G.30b4(%a5), %a0
	move.l 0x35a(%a0), -(%a7)
	jsr JT.CResource..GetSegmentSize(%a5)
	move.l %d0, %d4
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L248ce
	bra.s L24920
L248ce:
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr CMemory..MarkMem(%pc)
	move.l %d4, -(%a7)
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr CMemory..BankMalloc(%pc)
	movea.l %a2, %a0
	move.l %d0, 0x8(%a0)
	tst.l %d0
	bne.s L248fc
	pea.l G.30b0(%a5)	| "CBureaucrat: Not enough memory to load resource"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L248fc:
	move.l %d3, -(%a7)
	movea.l %a2, %a0
	move.l 0x8(%a0), -(%a7)
	movea.l G.30b4(%a5), %a0
	move.l 0x35a(%a0), -(%a7)
	jsr JT.CResource..LoadSegment(%a5)
	moveq #-1,%d1
	cmp.l %d1, %d0
	bne.s L24920
	pea.l G.3080(%a5)	| "CBureaucrat: Could not load segment"
	jsr JT.PanicExit(%a5)
	addq.w #0x4, %a7
L24920:
	movem.l (%a7)+, %d3-%d4/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)

CBureaucrat..FreeResource:			| 0x2492c
	link.w %a6, #0x0
	movem.l %d3-%d4/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	moveq #1,%d0
	move.l %d0, %d4
L2493c:
	cmpi.l #0x20, %d4
	bge.s L24978
	moveq #0,%d0
	move.l %d4, %d3
	asl.l #0x2, %d3
	movea.l G.30b4(%a5), %a0
	movea.l 0x35a(%a0), %a0
	lea.l 0x1ce(%a0), %a0
	add.l %a0, %d3
	movea.l %d3, %a0
	move.l %d0, (%a0)
	moveq #-1,%d0
	move.l %d4, %d1
	asl.l #0x1, %d1
	movea.l G.30b4(%a5), %a0
	movea.l 0x35a(%a0), %a0
	lea.l 0x2da(%a0), %a0
	add.l %a0, %d1
	movea.l %d1, %a0
	move.w %d0, (%a0)
	addq.l #0x1, %d4
	bra.s L2493c
L24978:
	moveq #1,%d0
	move.l %d0, -(%a7)
	move.l G.30b4(%a5), -(%a7)
	jsr CMemory..ReleaseMarkedMem(%pc)
	movem.l (%a7)+, %d3-%d4/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x4, %a7
	jmp (%a0)

CBureaucrat..Signal:			| 0x24990
	link.w %a6, #0x0
	movem.l %d3/%a2, -(%a7)
	movea.l 0x8(%a6), %a2
	move.l 0xc(%a6), %d3
	movem.l (%a7)+, %d3/%a2
	unlk %a6
	movea.l (%a7)+, %a0
	addq.w #0x8, %a7
	jmp (%a0)
