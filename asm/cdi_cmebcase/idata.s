idata:
	.long 0x0,irefs-idata-8	| destination, size
	.long 0xec0,0x4a84
	.short 1,0x4ef9	| jmp
	.long _cstart-mod_start
	.short 1,0x4ef9	| jmp
	.long evnull-mod_start
	.short 1,0x4ef9	| jmp
	.long ULMULT-mod_start
	.short 1,0x4ef9	| jmp
	.long ULMODT-mod_start
	.short 1,0x4ef9	| jmp
	.long ULDIVT-mod_start
	.short 1,0x4ef9	| jmp
	.long LMODT-mod_start
	.short 1,0x4ef9	| jmp
	.long LDIVT-mod_start
	.short 1,0x4ef9	| jmp
	.long ss_abort-mod_start
	.short 1,0x4ef9	| jmp
	.long ss_cont-mod_start
	.short 1,0x4ef9	| jmp
	.long ss_play-mod_start
	.short 1,0x4ef9	| jmp
	.long ss_cchan-mod_start
	.short 1,0x4ef9	| jmp
	.long ss_slink-mod_start
	.short 1,0x4ef9	| jmp
	.long sm_creat-mod_start
	.short 1,0x4ef9	| jmp
	.long sm_out-mod_start
	.short 1,0x4ef9	| jmp
	.long sm_off-mod_start
	.short 1,0x4ef9	| jmp
	.long sm_info-mod_start
	.short 1,0x4ef9	| jmp
	.long sd_loop-mod_start
	.short 1,0x4ef9	| jmp
	.long sc_atten-mod_start
	.short 1,0x4ef9	| jmp
	.long gc_pos-mod_start
	.short 1,0x4ef9	| jmp
	.long gc_show-mod_start
	.short 1,0x4ef9	| jmp
	.long gc_hide-mod_start
	.short 1,0x4ef9	| jmp
	.long gc_ptn-mod_start
	.short 1,0x4ef9	| jmp
	.long gc_col-mod_start
	.short 1,0x4ef9	| jmp
	.long gc_org-mod_start
	.short 1,0x4ef9	| jmp
	.long gc_blnk-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_crfct-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_wrfct-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_wrfi-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_dlfct-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_crlct-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_dllct-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_wrlct-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_pwrlct-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_nop-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_setcmp-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_intl-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_flnk-mod_start
	.short 1,0x4ef9	| jmp
	.long dc_exec-mod_start
	.short 1,0x4ef9	| jmp
	.long pt_coord-mod_start
	.short 1,0x4ef9	| jmp
	.long pt_org-mod_start
	.short 1,0x4ef9	| jmp
	.long pt_pos-mod_start
	.short 1,0x4ef9	| jmp
	.long csd_devname-mod_start
	.short 1,0x4ef9	| jmp
	.long csd_devparam-mod_start
	.short 1,0x4ef9	| jmp
	.long mv_abort-mod_start
	.short 1,0x4ef9	| jmp
	.long mv_continue-mod_start
	.short 1,0x4ef9	| jmp
	.long mv_release-mod_start
	.short 1,0x4ef9	| jmp
	.long ma_release-mod_start
	.short 1,0x4ef9	| jmp
	.long ma_abort-mod_start
	.short 1,0x4ef9	| jmp
	.long AsmProject-mod_start
	.short 1,0x4ef9	| jmp
	.long GpCopy-mod_start
	.short 1,0x4ef9	| jmp
	.long GpBox-mod_start
	.short 1,0x4ef9	| jmp
	.long GpFrame-mod_start
	.short 1,0x4ef9	| jmp
	.long GpFrame2-mod_start
	.short 1,0x4ef9	| jmp
	.long GpCopyTr-mod_start
	.short 1,0x4ef9	| jmp
	.long RL7_Blit-mod_start
	.short 1,0x4ef9	| jmp
	.long ScrollRL7View-mod_start
	.short 1,0x4ef9	| jmp
	.long GetStackAddr-mod_start
	.short 1,0x4ef9	| jmp
	.long Move6Longs-mod_start
	.short 1,0x4ef9	| jmp
	.long Move3Longs-mod_start
	.short 1,0x4ef9	| jmp
	.long ClearBuff-mod_start
	.short 1,0x4ef9	| jmp
	.long DeCompressDyuv-mod_start
	.short 1,0x4ef9	| jmp
	.long DeCompressBWToDyuv-mod_start
	.short 1,0x4ef9	| jmp
	.long DrawCLine-mod_start
	.short 1,0x4ef9	| jmp
	.long GDrawText-mod_start
	.short 1,0x4ef9	| jmp
	.long GDrawChar-mod_start
	.short 1,0x4ef9	| jmp
	.long GStringWidth-mod_start
	.short 1,0x4ef9	| jmp
	.long GCharWidth-mod_start
	.short 1,0x4ef9	| jmp
	.long GetEvent-mod_start
	.short 1,0x4ef9	| jmp
	.long FlushAllEvents-mod_start
	.short 1,0x4ef9	| jmp
	.long IsPtrStillDown-mod_start
	.short 1,0x4ef9	| jmp
	.long GetPtr-mod_start
	.short 1,0x4ef9	| jmp
	.long ConstrainRect-mod_start
	.short 1,0x4ef9	| jmp
	.long StartCursorLess-mod_start
	.short 1,0x4ef9	| jmp
	.long StopCursorLess-mod_start
	.short 2,0x4ef9	| jmp
	.long _DataInit-mod_start
	.short 3,0x4ef9	| jmp
	.long os9exec-mod_start
	.short 3,0x4ef9	| jmp
	.long toupper-mod_start
	.short 3,0x4ef9	| jmp
	.long strlen-mod_start
	.short 3,0x4ef9	| jmp
	.long strcpy-mod_start
	.short 3,0x4ef9	| jmp
	.long strcat-mod_start
	.short 3,0x4ef9	| jmp
	.long strcmp-mod_start
	.short 3,0x4ef9	| jmp
	.long strncpy-mod_start
	.short 3,0x4ef9	| jmp
	.long strncmp-mod_start
	.short 3,0x4ef9	| jmp
	.long atoi-mod_start
	.short 3,0x4ef9	| jmp
	.long _iobinit-mod_start
	.short 3,0x4ef9	| jmp
	.long malloc-mod_start
	.short 3,0x4ef9	| jmp
	.long realloc-mod_start
	.short 3,0x4ef9	| jmp
	.long free-mod_start
	.short 3,0x4ef9	| jmp
	.long open-mod_start
	.short 3,0x4ef9	| jmp
	.long close-mod_start
	.short 3,0x4ef9	| jmp
	.long create-mod_start
	.short 3,0x4ef9	| jmp
	.long unlink-mod_start
	.short 3,0x4ef9	| jmp
	.long exit-mod_start
	.short 3,0x4ef9	| jmp
	.long _exit-mod_start
	.short 3,0x4ef9	| jmp
	.long _initarg-mod_start
	.short 3,0x4ef9	| jmp
	.long intercept-mod_start
	.short 3,0x4ef9	| jmp
	.long read-mod_start
	.short 3,0x4ef9	| jmp
	.long readln-mod_start
	.short 3,0x4ef9	| jmp
	.long write-mod_start
	.short 3,0x4ef9	| jmp
	.long writeln-mod_start
	.short 3,0x4ef9	| jmp
	.long lseek-mod_start
	.short 3,0x4ef9	| jmp
	.long _srtmem-mod_start
	.short 3,0x4ef9	| jmp
	.long sleep-mod_start
	.short 3,0x4ef9	| jmp
	.long tsleep-mod_start
	.short 3,0x4ef9	| jmp
	.long modlink-mod_start
	.short 3,0x4ef9	| jmp
	.long munlink-mod_start
	.short 3,0x4ef9	| jmp
	.long wait-mod_start
	.short 3,0x4ef9	| jmp
	.long os9forkc-mod_start
	.short 3,0x4ef9	| jmp
	.long srqcmem-mod_start
	.short 3,0x4ef9	| jmp
	.long modcload-mod_start
	.short 4,0x4ef9	| jmp
	.long CAnimationPlay..Initialize-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasKey..Initialize-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasKey..Start-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasKey..DoCommand-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasKey..DoClick-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasKey..DisplayMatching-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasKey..ReadBlock-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasKey..ListSelection-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasMap..Initialize-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasMap..Start-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasMap..DoCommand-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasMap..MapHeight-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasMap..DoIdle-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasMap..DoClick-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasMap..SaveArea-mod_start
	.short 4,0x4ef9	| jmp
	.long CAtlasMap..RestoreSavedArea-mod_start
	.short 4,0x4ef9	| jmp
	.long CBookmark..Initialize-mod_start
	.short 4,0x4ef9	| jmp
	.long CBookmark..Start-mod_start
	.short 4,0x4ef9	| jmp
	.long CBookmark..DoCommand-mod_start
	.short 4,0x4ef9	| jmp
	.long CBookmark..DoClick-mod_start
	.short 4,0x4ef9	| jmp
	.long CBookmark..ReadBlock-mod_start
	.short 4,0x4ef9	| jmp
	.long CBookmark..ListSelection-mod_start
	.short 4,0x4ef9	| jmp
	.long CBookmark..DoIdle-mod_start
	.short 5,0x4ef9	| jmp
	.long CCmeArticle..Initialize-mod_start
	.short 5,0x4ef9	| jmp
	.long CCmeArticle..Start-mod_start
	.short 5,0x4ef9	| jmp
	.long CCmeArticle..DoCommand-mod_start
	.short 5,0x4ef9	| jmp
	.long CCmeArticle..DoClick-mod_start
	.short 5,0x4ef9	| jmp
	.long CCmeArticle..ListSelection-mod_start
	.short 5,0x4ef9	| jmp
	.long CCmeArticle..ReadBlock-mod_start
	.short 5,0x4ef9	| jmp
	.long CContent..Initialize-mod_start
	.short 5,0x4ef9	| jmp
	.long CContent..Start-mod_start
	.short 5,0x4ef9	| jmp
	.long CContent..DoCommand-mod_start
	.short 5,0x4ef9	| jmp
	.long CContent..DoClick-mod_start
	.short 5,0x4ef9	| jmp
	.long CContent..DisplayMatching-mod_start
	.short 5,0x4ef9	| jmp
	.long CContent..ReadBlock-mod_start
	.short 5,0x4ef9	| jmp
	.long CContent..ListSelection-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryDef..Initialize-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryDef..Start-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryDef..DoCommand-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryDef..DoClick-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryDef..ReadBlock-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryDef..ListSelection-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryKey..Initialize-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryKey..Start-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryKey..DoCommand-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryKey..DoClick-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryKey..DisplayMatching-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryKey..ReadBlock-mod_start
	.short 5,0x4ef9	| jmp
	.long CDictionaryKey..ListSelection-mod_start
	.short 5,0x4ef9	| jmp
	.long CMainMenu..Initialize-mod_start
	.short 5,0x4ef9	| jmp
	.long CMainMenu..Start-mod_start
	.short 5,0x4ef9	| jmp
	.long CMainMenu..DoClick-mod_start
	.short 5,0x4ef9	| jmp
	.long CMainMenu..DoCommand-mod_start
	.short 5,0x4ef9	| jmp
	.long CMainMenu..DoIdle-mod_start
	.short 6,0x4ef9	| jmp
	.long CME..PreStartUpAction-mod_start
	.short 6,0x4ef9	| jmp
	.long CME..StartUpAction-mod_start
	.short 6,0x4ef9	| jmp
	.long CME..HideContext-mod_start
	.short 6,0x4ef9	| jmp
	.long CME..ShowContext-mod_start
	.short 6,0x4ef9	| jmp
	.long CME..DimScreen-mod_start
	.short 6,0x4ef9	| jmp
	.long CME..DoCommand-mod_start
	.short 6,0x4ef9	| jmp
	.long CME..DoTransition-mod_start
	.short 6,0x4ef9	| jmp
	.long CME..DrawFrame-mod_start
	.short 6,0x4ef9	| jmp
	.long CME..CloseFrame-mod_start
	.short 6,0x4ef9	| jmp
	.long CME..ErrorMessage-mod_start
	.short 6,0x4ef9	| jmp
	.long CME..PlayHelp-mod_start
	.short 6,0x4ef9	| jmp
	.long CME..PlayHelpMsg-mod_start
	.short 6,0x4ef9	| jmp
	.long CPicture..Start-mod_start
	.short 6,0x4ef9	| jmp
	.long CPicture..DoCommand-mod_start
	.short 6,0x4ef9	| jmp
	.long CPicture..DoClick-mod_start
	.short 6,0x4ef9	| jmp
	.long CPicture..DoIdle-mod_start
	.short 6,0x4ef9	| jmp
	.long CFlexion..FindClosestWord-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearch..Initialize-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearch..Start-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearch..DoCommand-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearch..DoClick-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearch..ListSelection-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearch..DisplayMatching-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearch..ReadBlock-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearch..DoIdle-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearchResult..Initialize-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearchResult..Start-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearchResult..DoCommand-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearchResult..DoClick-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearchResult..ListSelection-mod_start
	.short 7,0x4ef9	| jmp
	.long CSearchResult..ReadBlock-mod_start
	.short 7,0x4ef9	| jmp
	.long CSlideShow..Initialize-mod_start
	.short 7,0x4ef9	| jmp
	.long CSlideShow..Start-mod_start
	.short 7,0x4ef9	| jmp
	.long CSlideShow..DoCommand-mod_start
	.short 7,0x4ef9	| jmp
	.long CSlideShow..DoClick-mod_start
	.short 7,0x4ef9	| jmp
	.long CSlideShow..DoIdle-mod_start
	.short 7,0x4ef9	| jmp
	.long CSoundPlay..ISoundPlay-mod_start
	.short 7,0x4ef9	| jmp
	.long CSoundPlay..Start-mod_start
	.short 7,0x4ef9	| jmp
	.long CSoundPlay..DoCommand-mod_start
	.short 7,0x4ef9	| jmp
	.long CSoundPlay..DoIdle-mod_start
	.short 7,0x4ef9	| jmp
	.long CTimeMachEvents..Initialize-mod_start
	.short 7,0x4ef9	| jmp
	.long CTimeMachEvents..Start-mod_start
	.short 7,0x4ef9	| jmp
	.long CTimeMachEvents..DoCommand-mod_start
	.short 7,0x4ef9	| jmp
	.long CTimeMachEvents..DoClick-mod_start
	.short 7,0x4ef9	| jmp
	.long CTimeMachEvents..ReadBlock-mod_start
	.short 7,0x4ef9	| jmp
	.long CTimeMachEvents..ListSelection-mod_start
	.short 7,0x4ef9	| jmp
	.long CTimeMachEvents..DoIdle-mod_start
	.short 7,0x4ef9	| jmp
	.long CTimeMachTravel..Initialize-mod_start
	.short 7,0x4ef9	| jmp
	.long CTimeMachTravel..Start-mod_start
	.short 7,0x4ef9	| jmp
	.long CTimeMachTravel..DoCommand-mod_start
	.short 7,0x4ef9	| jmp
	.long CTimeMachTravel..DoIdle-mod_start
	.short 7,0x4ef9	| jmp
	.long CTimeMachTravel..DoClick-mod_start
	.short 7,0x4ef9	| jmp
	.long CTopicMenu..Initialize-mod_start
	.short 7,0x4ef9	| jmp
	.long CTopicMenu..Start-mod_start
	.short 7,0x4ef9	| jmp
	.long CTopicMenu..DoCommand-mod_start
	.short 8,0x4ef9	| jmp
	.long CTopicTree..Initialize-mod_start
	.short 8,0x4ef9	| jmp
	.long CTopicTree..Start-mod_start
	.short 8,0x4ef9	| jmp
	.long CTopicTree..DoCommand-mod_start
	.short 8,0x4ef9	| jmp
	.long CTopicTree..ReadBlock-mod_start
	.short 8,0x4ef9	| jmp
	.long CTopicTree..ListSelection-mod_start
	.short 8,0x4ef9	| jmp
	.long CTopicTree..DoIdle-mod_start
	.short 8,0x4ef9	| jmp
	.long CTopicTree..DoClick-mod_start
	.short 8,0x4ef9	| jmp
	.long CVideoPlay..Initialize-mod_start
	.short 8,0x4ef9	| jmp
	.long CVideoPlay..Start-mod_start
	.short 8,0x4ef9	| jmp
	.long CVideoPlay..DoCommand-mod_start
	.short 8,0x4ef9	| jmp
	.long CVideoPlay..DoIdle-mod_start
	.short 8,0x4ef9	| jmp
	.long CVideoPlay..Signal-mod_start
	.short 8,0x4ef9	| jmp
	.long CVideoPlay..DoClick-mod_start
	.short 8,0x4ef9	| jmp
	.long main-mod_start
	.short 8,0x4ef9	| jmp
	.long PanicExit-mod_start
	.short 8,0x4ef9	| jmp
	.long __nw-mod_start
	.short 8,0x4ef9	| jmp
	.long __dl-mod_start
	.short 8,0x4ef9	| jmp
	.long PlayPimaBumper-mod_start
	.short 9,0x4ef9	| jmp
	.long InitPrepareName-mod_start
	.short 9,0x4ef9	| jmp
	.long WebsterName-mod_start
	.short 9,0x4ef9	| jmp
	.long PrepareName-mod_start
	.short 9,0x4ef9	| jmp
	.long NearChar-mod_start
	.short 9,0x4ef9	| jmp
	.long CAtlasMap..Draw-mod_start
	.short 9,0x4ef9	| jmp
	.long CAtlasMap..ZoomToLevel-mod_start
	.short 9,0x4ef9	| jmp
	.long CAtlasMap..ILabData-mod_start
	.short 9,0x4ef9	| jmp
	.long CAtlasMap..PointDistance-mod_start
	.short 9,0x4ef9	| jmp
	.long CAtlasMap..HiliteLabel-mod_start
	.short 9,0x4ef9	| jmp
	.long CAtlasMap..XYToLatLon-mod_start
	.short 9,0x4ef9	| jmp
	.long CAtlasMap..SetLLWind-mod_start
	.short 9,0x4ef9	| jmp
	.long CMapData..IData-mod_start
	.short 9,0x4ef9	| jmp
	.long CMapDataFile..IDataFile-mod_start
	.short 9,0x4ef9	| jmp
	.long FillCircle-mod_start
	.short 9,0x4ef9	| jmp
	.long IDataPoint-mod_start
	.short 10,0x4ef9	| jmp
	.long CCaption..ICaption-mod_start
	.short 10,0x4ef9	| jmp
	.long CCaption..GetCaptionRect-mod_start
	.short 10,0x4ef9	| jmp
	.long CCaption..StartCaption-mod_start
	.short 10,0x4ef9	| jmp
	.long CCaption..DoCommand-mod_start
	.short 10,0x4ef9	| jmp
	.long CCaption..CloseCaption-mod_start
	.short 10,0x4ef9	| jmp
	.long CCaption..ListSelection-mod_start
	.short 10,0x4ef9	| jmp
	.long CCaption..ReadBlock-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..Signal-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..IAnimation-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..PrepareAnimation-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..FreeAnimation-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..ResetAnimationPcb-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..SetAnimationPcl-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..IsAnimationFinished-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..EorReceived-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..TriggerReceived-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..DoStopAnimation-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..DoIdleAnimation-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..GetCurrAnim-mod_start
	.short 10,0x4ef9	| jmp
	.long CDiscAnimation..PlayAnimation-mod_start
	.short 10,0x4ef9	| jmp
	.long CKeyboard..IKeyboard-mod_start
	.short 10,0x4ef9	| jmp
	.long CKeyboard..StartKeyboard-mod_start
	.short 10,0x4ef9	| jmp
	.long CKeyboard..DoCommand-mod_start
	.short 10,0x4ef9	| jmp
	.long CKeyboard..DoIdle-mod_start
	.short 10,0x4ef9	| jmp
	.long CKeyboard..CloseKeyboard-mod_start
	.short 10,0x4ef9	| jmp
	.long CKeyboard..DisplayMatching-mod_start
	.short 10,0x4ef9	| jmp
	.long CKeyboard..DoClick-mod_start
	.short 10,0x4ef9	| jmp
	.long CKeyboard..ReadBlock-mod_start
	.short 10,0x4ef9	| jmp
	.long CKeyboard..ListSelection-mod_start
	.short 10,0x4ef9	| jmp
	.long CMatch..IMatch-mod_start
	.short 10,0x4ef9	| jmp
	.long CMatch..LoadHeader-mod_start
	.short 10,0x4ef9	| jmp
	.long CMatch..UnloadHeader-mod_start
	.short 10,0x4ef9	| jmp
	.long CMatch..StartMatching-mod_start
	.short 10,0x4ef9	| jmp
	.long CMatch..GetMatching-mod_start
	.short 10,0x4ef9	| jmp
	.long CMatch..HasNext-mod_start
	.short 10,0x4ef9	| jmp
	.long CMatch..HasPrevious-mod_start
	.short 10,0x4ef9	| jmp
	.long CMatch..GetNext-mod_start
	.short 10,0x4ef9	| jmp
	.long CMatch..GetPrevious-mod_start
	.short 10,0x4ef9	| jmp
	.long CMatch..GetObject-mod_start
	.short 10,0x4ef9	| jmp
	.long CMatch..AllocateBlocks-mod_start
	.short 10,0x4ef9	| jmp
	.long CMatch..ReadOneBlock-mod_start
	.short 10,0x4ef9	| jmp
	.long CScrollList..IScrollList-mod_start
	.short 10,0x4ef9	| jmp
	.long CScrollList..StartList-mod_start
	.short 10,0x4ef9	| jmp
	.long CScrollList..CloseList-mod_start
	.short 10,0x4ef9	| jmp
	.long CScrollList..DoCommand-mod_start
	.short 10,0x4ef9	| jmp
	.long CScrollList..DoLeave-mod_start
	.short 10,0x4ef9	| jmp
	.long CScrollList..DoIdle-mod_start
	.short 10,0x4ef9	| jmp
	.long CScrollList..DoClick-mod_start
	.short 10,0x4ef9	| jmp
	.long CScrollList..ListSelection-mod_start
	.short 10,0x4ef9	| jmp
	.long CScrollList..ScrollToLine-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..StartText-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..DrawPage-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..ClearPage-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..ClearOffscreen-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..DrawLine-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..GetWord-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..ReadBlock-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..SetHiliteMode-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..ResetLCT-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..DrawIcon-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..LineSize-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..BlinkText-mod_start
	.short 10,0x4ef9	| jmp
	.long CText..DoCommand-mod_start
	.short 11,0x4ef9	| jmp
	.long SignalHandler-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..IApplication-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..Run-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..Quit-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..Exit-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..DiscError-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..DoKeyDown-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..DoKeyUp-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..DoCommand-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..StartUpAction-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..Idle-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..SetGopher-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..GetGopher-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..PreStartUpAction-mod_start
	.short 11,0x4ef9	| jmp
	.long CApplication..PlayHelp-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..IBureaucrat-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..Dispose-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..GetSupervisor-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..Start-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..DoKeyDown-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..DoKeyUp-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..DoCommand-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..DoIdle-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..DoHelp-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..DoClick-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..DoEnter-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..DoLeave-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..LoadResourceSegment-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..FreeResource-mod_start
	.short 11,0x4ef9	| jmp
	.long CBureaucrat..Signal-mod_start
	.short 11,0x4ef9	| jmp
	.long CCluster..ICluster-mod_start
	.short 11,0x4ef9	| jmp
	.long CCluster..Dispose-mod_start
	.short 11,0x4ef9	| jmp
	.long CCluster..Add-mod_start
	.short 11,0x4ef9	| jmp
	.long CCluster..Offset-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..IControls-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..DisposeControls-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..CreateButton-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..CreateScrollBar-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..ShowControls-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..HideControls-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..DeleteControl-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..DisableControl-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..EnableControl-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..RefreshControls-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..GetControlInfo-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..DoIdle-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..SetCtlMin-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..SetCtlMax-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..SetCtlValue-mod_start
	.short 11,0x4ef9	| jmp
	.long CControl..GetCtlValue-mod_start
	.short 11,0x4ef9	| jmp
	.long CDispatch..IDispatch-mod_start
	.short 11,0x4ef9	| jmp
	.long CDispatch..GoBack-mod_start
	.short 11,0x4ef9	| jmp
	.long CMovie..IMovie-mod_start
	.short 11,0x4ef9	| jmp
	.long CMovie..Signal-mod_start
	.short 11,0x4ef9	| jmp
	.long CMovie..Start-mod_start
	.short 11,0x4ef9	| jmp
	.long CMovie..GotoMovie-mod_start
	.short 11,0x4ef9	| jmp
	.long CMovie..GetFirstFrame-mod_start
	.short 11,0x4ef9	| jmp
	.long CMovie..CloseMovie-mod_start
	.short 11,0x4ef9	| jmp
	.long CMovie..DoCommand-mod_start
	.short 11,0x4ef9	| jmp
	.long CMovie..DoIdle-mod_start
	.short 11,0x4ef9	| jmp
	.long CMovie..IsMovieFinished-mod_start
	.short 11,0x4ef9	| jmp
	.long CMovie..StopMovie-mod_start
	.short 11,0x4ef9	| jmp
	.long CMovie..PlayMovie-mod_start
	.short 11,0x4ef9	| jmp
	.long CFMV..Stop-mod_start
	.short 11,0x4ef9	| jmp
	.long CFMV..IsPlayFinished-mod_start
	.short 11,0x4ef9	| jmp
	.long CGrafport..Create-mod_start
	.short 11,0x4ef9	| jmp
	.long CGrafport..Dispose-mod_start
	.short 11,0x4ef9	| jmp
	.long CGrafport..SetClip-mod_start
	.short 11,0x4ef9	| jmp
	.long CMemory..BankMalloc-mod_start
	.short 11,0x4ef9	| jmp
	.long CMemory..MarkMem-mod_start
	.short 11,0x4ef9	| jmp
	.long CMemory..ReleaseMarkedMem-mod_start
	.short 12,0x4ef9	| jmp
	.long CCache..ICache-mod_start
	.short 12,0x4ef9	| jmp
	.long CCache..ReadSector-mod_start
	.short 13,0x4ef9	| jmp
	.long CObject..Dispose-mod_start
	.short 13,0x4ef9	| jmp
	.long CResource..IResource-mod_start
	.short 13,0x4ef9	| jmp
	.long CResource..GetSegmentSize-mod_start
	.short 13,0x4ef9	| jmp
	.long CResource..LoadSegment-mod_start
	.short 13,0x4ef9	| jmp
	.long CResource..UseSegment-mod_start
	.short 13,0x4ef9	| jmp
	.long CResource..GetResInfo-mod_start
	.short 13,0x4ef9	| jmp
	.long CResource..GetResource-mod_start
	.short 13,0x4ef9	| jmp
	.long CResource..GetSResource-mod_start
	.short 13,0x4ef9	| jmp
	.long CResource..LoadResource-mod_start
	.short 13,0x4ef9	| jmp
	.long CResource..CreatePort-mod_start
	.short 13,0x4ef9	| jmp
	.long CResource..CreateSPort-mod_start
	.short 13,0x4ef9	| jmp
	.long CSound..ISound-mod_start
	.short 13,0x4ef9	| jmp
	.long CSound..StartSound-mod_start
	.short 13,0x4ef9	| jmp
	.long CSound..DoIdle-mod_start
	.short 13,0x4ef9	| jmp
	.long CSound..CloseSound-mod_start
	.short 13,0x4ef9	| jmp
	.long CStack..Initialize-mod_start
	.short 13,0x4ef9	| jmp
	.long CStack..Push-mod_start
	.short 13,0x4ef9	| jmp
	.long CStack..Pop-mod_start
	.short 13,0x4ef9	| jmp
	.long CStack..GetEntry-mod_start
	.short 13,0x4ef9	| jmp
	.long CStack..GetTopEntry-mod_start
	.short 13,0x4ef9	| jmp
	.long CStack..Flush-mod_start
	.short 13,0x4ef9	| jmp
	.long CStack..CompareType-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..IView-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..Dispose-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..GlobalToLocal-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..LocalToGlobal-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..AddSubview-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..RemoveSubview-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..GetOrigin-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..GetPort-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..GetMask-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..GetFrame-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..SetFrame-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..DoMouseUp-mod_start
	.short 13,0x4ef9	| jmp
	.long CView..Quit-mod_start
	.short 13,0x4ef9	| jmp
	.long CViewport..IViewport-mod_start
	.short 13,0x4ef9	| jmp
	.long CViewport..Dispose-mod_start
	.short 13,0x4ef9	| jmp
	.long CViewport..Create-mod_start
	.short 13,0x4ef9	| jmp
	.long CViewport..SetDyuv-mod_start
	.short 13,0x4ef9	| jmp
	.long CVirtualFile..IVirtualFile-mod_start
	.short 13,0x4ef9	| jmp
	.long CVirtualFile..Open-mod_start
	.short 13,0x4ef9	| jmp
	.long CVirtualFile..SetPos-mod_start
	.short 13,0x4ef9	| jmp
	.long CVirtualFile..Read-mod_start
	.short 13,0x4ef9	| jmp
	.long CVirtualFile..SS_Play-mod_start
	.short 13,0x4ef9	| jmp
	.long FctObj..Dispose-mod_start
	.short 13,0x4ef9	| jmp
	.long FctObj..SetContribution-mod_start
	.short 13,0x4ef9	| jmp
	.long LctObj..Dispose-mod_start
	.short 13,0x4ef9	| jmp
	.long LctObj..InsertGrafport-mod_start
	.short 13,0x4ef9	| jmp
	.long LctObj..WriteBlock-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..SwitchOneLct-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..IVideo-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..Dispose-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..ShowCursor-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..HideCursor-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..MoveCursor-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..ActiveVideo-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..RefreshPlanes-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..SetPlte-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..SetClutEntry-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..SetTransCol-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..SetTransparency-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..SetPlaneOrder-mod_start
	.short 13,0x4ef9	| jmp
	.long CVideo..Dissolve-mod_start
	.short 13,0x4ef9	| jmp
	.long PtInRect-mod_start
	.short 13,0x4ef9	| jmp
	.long SetRect-mod_start
	.short 13,0x4ef9	| jmp
	.long SectRect-mod_start
	.short 13,0x4ef9	| jmp
	.long strchr-mod_start
	.short 13,0x4ef9	| jmp
	.long GetTicks-mod_start
	.short 13,0x4ef9	| jmp
	.long OS9BlockMove-mod_start
	.short 13,0x4ef9	| jmp
	.long stricmp-mod_start
	.short 13,0x4ef9	| jmp
	.long OffsetRect-mod_start
	.short 13,0x4ef9	| jmp
	.long AddRect-mod_start
	.short 13,0x4ef9	| jmp
	.long OS9CharInStr-mod_start
	.short 13,0x4ef9	| jmp
	.long GetShort-mod_start
	.short 13,0x4ef9	| jmp
	.long StoreCommand-mod_start
	.short 13,0x4ef9	| jmp
	.long SetPtr-mod_start
	.short 13,0x4ef9	| jmp
	.long ReduceText-mod_start
	.short 13,0x4ef9	| jmp
	.long CreateRL7View-mod_start
	.short 13,0x4ef9	| jmp
	.long DuplicateRL7View-mod_start
	.short 13,0x4ef9	| jmp
	.long DisplayRL7View-mod_start
irefs:
	| one entry per jump table slot
	.short 0,468
	.set i, 0
	.rept 468
	.short 12+8*i
	.set i, i+1
	.endr
	.byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
