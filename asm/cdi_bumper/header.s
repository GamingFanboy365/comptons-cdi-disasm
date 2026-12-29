	.short 0x4afc	| module sync
	.short 0x0001	| system revision
	.long mod_end-mod_start	| size
	.long 0x00000000	| owner
	.long 0x48	| name offset
	.short 0x0555	| access
	.short 0x0101	| type, language
	.short 0x8001	| attributes, revision
	.short 0x0007	| edition
	.long 0x00000000
	.long 0x00000000
	.long 0x00000000
	.long 0x00000000
	.long 0x00000000
	.short 0x0000
	.short 0	| header parity, filled in by tools/build.py
	.long _cstart-mod_start	| execution entry
	.long 0x1be	| exception entry
	.long 0x5c8	| data size
	.long 0xc00	| stack size
	.long idata-mod_start	| initialised data
	.long irefs-mod_start	| initialised references
