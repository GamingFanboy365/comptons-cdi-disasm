	.include "equates.inc"
	.text
mod_start:
	.include "header.s"
	.include "bumper.s"
	.include "idata.s"
	.byte 0,0,0	| CRC, filled in by tools/build.py
mod_end:
