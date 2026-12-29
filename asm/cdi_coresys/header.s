	.short 0x4afc	| module sync
	.short 0x0001	| system revision
	.long mod_end-mod_start	| size
	.long 0x00000000	| owner
	.long 0xaf0	| name offset
	.short 0x0555	| access
	.short 0x0e01	| type, language
	.short 0xa001	| attributes, revision
	.short 0x0001	| edition
	.long 0x00000000
	.long 0x00000000
	.long 0x00000000
	.long 0x00000000
	.long 0x00000000
	.short 0x0000
	.short 0	| header parity, filled in by tools/build.py
