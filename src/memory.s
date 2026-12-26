/* Places in memory that aren't inside a program: the console's own, and those that more than one program uses. Every
 * program includes this file. Its own places are in its memory.s, the block of settings in src/shared.s, and a
 * program's variables are labels in its source. docs/ram_map.md goes through all of RAM, from the first address to the last.
 *
 * A CPU sees each place more than once: at the address here through its cache, and at the address + THROUGH past it. */
    .set THROUGH, 0x20000000

/* ---- Work RAM low, 00200000 to 002FFFFF ---- */
    .set LOW_RAM, 0x00200000
    .set LOW_RAM_END, 0x00300000
    .set CRASH_FILE, LOW_RAM  /* where the main program reads CRASH.BIN at the start; it moves on to crash_screen */
    .set CRASH_FILE_THROUGH, THROUGH + CRASH_FILE

/* The ghosts, 12288 (3000h) bytes each. The race writes and drives them, the others load and save them. */
    .set DISC_GHOST, 0x0020DF00  /* the course's own ghost, CSn_GST.PAD, when the time attack is against it */
    .set STORED_GHOSTS, 0x00210F00  /* the five courses' stored ghosts, one after the other. Its first long 0: none */
    .set STORED_GHOST_2, STORED_GHOSTS + 0x3000
    .set STORED_GHOST_3, STORED_GHOSTS + 0x6000
    .set STORED_GHOST_4, STORED_GHOSTS + 0x9000
    .set STORED_GHOST_5, STORED_GHOSTS + 0xC000
    .set GHOST_SAVE, 0x0021FF00  /* the tail of the ghosts' save file, which begins at STORED_GHOSTS: the five ghosts' times, and at + 10Dh the file's sum, a long, past 00220000 in LOAD_PLACE */
    .set LOAD_PLACE, 0x00220000  /* where most files are read, to be used there or handed out to other places */

/* ---- Work RAM high, 06000000 to 060FFFFF: the console's own part ---- */
    .set KERNEL, 0x06000000  /* the BIOS's, up to 06000FFF: the master CPU's interrupt table and the tables behind these. Names with SYS_ are Sega's */
    .set VBLANK_IN_VECTOR, KERNEL + 0x100  /* l: the master's interrupt 40h */
    .set SLAVE_START, KERNEL + 0x250  /* l: what the slave CPU runs when it is turned on */
    .set SYS_EXECDMP, KERNEL + 0x26C  /* l, a routine: leaves the game for the console's own screen */
    .set KERNEL_START_DISC, KERNEL + 0x288  /* l, a routine: starts the game on the disc. From public notes on the BIOS */
    .set KERNEL_CHECK_DISC, KERNEL + 0x29C  /* l, a routine: checks the disc. The same */
    .set SYS_SETUINT, KERNEL + 0x300  /* l, a routine: what the BIOS's own routine for one of the SCU's interrupts goes on to */
    .set SYS_SETSINT, KERNEL + 0x310  /* l, a routine: sets one of the CPU's interrupts itself */
    .set SYS_GETSINT, KERNEL + 0x314  /* l, a routine: r0 = the routine of one */
    .set SYS_CHGSYSCK, KERNEL + 0x320  /* l, a routine: the clock for 320 dots (0) or 352 (1) */
    .set SYS_GETSYSCK, KERNEL + 0x324  /* l: which of them it is */
    .set SYS_SETSCUIM, KERNEL + 0x340  /* l, a routine: sets the SCU's interrupt mask */
    .set SYS_CHGSCUIM, KERNEL + 0x344  /* l, a routine: changes bits of it */
    .set BUP_VECTORS, KERNEL + 0x354  /* l: the backup library's list of routines, once it is unpacked */
    .set BUP_LIBRARY, KERNEL + 0x358  /* l: its first routine, in the BIOS */
    .set KERNEL_DISC_IS, KERNEL + 0xCCC  /* b: 1 on a console that starts another disc; leave_game and Sega's file library ask it */
    .set KERNEL_DISC_IS_1, KERNEL + 0xCCD  /* b */
    .set KERNEL_DISC_IS_2, KERNEL + 0xCCE  /* w: the number of the file to begin at, by its use */
    .set MASTER_STACK, 0x06002000  /* the master CPU's stack goes down from here. The slave's goes down from 06001000 */

/* The modem library, from 06002F00: GAMEINFO/XBLIBNET.BIN. Its routines, by what the game calls them for; what isn't clear has its address for a name. */
    .set XBAND_ROUTINES, 0x06002F9C  /* l each */
    .set XBAND_EXCHANGE, XBAND_ROUTINES  /* sends the pad, takes both consoles' */
    .set XBAND_FIND, 0x06002FA4  /* r0 = 2: the modem is there, with a game set up */
    .set XBAND_IS_SECOND, 0x06002FB8  /* r0 = 0: this console is player 2 (link_player) */
    .set XBAND_CLOSE, 0x06002FBC
    .set XBAND_END_CALL, 0x06002FC8  /* r5: the error, or 0 */
    .set XBAND_VBLANK, 0x06002FDC  /* its work in each VBlank */
    .set XBAND_START, 0x06002FF0
    .set XBAND_2FF4, 0x06002FF4  /* only unused_xband_call calls it */
    .set XBAND_LEAVE, 0x06002FF8

/* What the slave CPU is to do. Written past the cache, or the other CPU would not see it. */
    .set SLAVE_LIST_END, 0x06003F00  /* l: the unit of the command list the slave got to; l + 4 and l + 8 the model for unused_draw_model_on_slave */
    .set SLAVE_LIST_END_THROUGH, THROUGH + SLAVE_LIST_END
    .set SLAVE_ROUTINE, 0x06005100  /* l: the routine slave_loop calls, then 0; "SLAV" once it runs. Behind it, to 06005117, what the race hands to it */
    .set SLAVE_ROUTINE_THROUGH, THROUGH + SLAVE_ROUTINE

/* The VDP1's command list as it is made in work RAM, 0601B000 to 06027FFF, in units of 8 bytes. A command is 32
 * bytes. commands_to_vdp1 copies it to VDP1_VRAM. */
    .set COMMANDS, 0x0601B000  /* the first commands: the clipping, and the player's own signs */
    .set COMMANDS_LINK, COMMANDS + 2  /* w: the first command's link */
    .set COMMANDS_VIEW_1, COMMANDS + 0xD00  /* the two views' clipping, with two players */
    .set COMMANDS_VIEW_2, COMMANDS + 0xE00
    .set GREY_SHADES, COMMANDS + 0xF00  /* the grey gouraud tables */
    .set COMMANDS_MASTER, COMMANDS + 0x1000  /* the master CPU's, up to 06020EFF */
    .set COMMANDS_SLAVE, COMMANDS + 0x6000  /* the slave CPU's, up to 06025EFF */
    .set SHADES_MASTER, COMMANDS + 0xB000  /* their gouraud tables, 8 bytes each */
    .set SHADES_SLAVE, COMMANDS + 0xC000
    .set OVERLAY, 0x06028000  /* the race, menu, name entry, backup, results and ending programs, one at a time */

/* Sega's 3D library's places, of the race and the name entry. The other programs have its code, but don't run it. */
    .set RENDER_MASTER, 0x06057800  /* 192 bytes, the master CPU's: the lens, light, clipping, and where the next lists go. At + 100h to 22Fh the corners of a polygon that the screen's edge cuts */
    .set RENDER_SLAVE, 0x06057C00  /* the slave's */
    .set POINTS_MASTER, 0x06058000  /* a model's points, turned to the camera */
    .set POINTS_SLAVE, 0x0605C000
    .set BUCKETS, 0x06060000  /* the drawing order: 2560 depths of 8 bytes, a list for the master, one for the slave */
    .set BUCKETS_SECOND_VIEW, BUCKETS + 0x2800
    .set BUCKET_FLAGS, 0x06065000  /* where the buckets end: whether a bucket has anything: b for the master, b for the slave */
    .set BUCKET_NOTES, BUCKET_FLAGS + 16  /* the race's use of the place: a byte a depth, 1 if it has a command. Either CPU writes it, link_buckets reads and clears it. The long before it is never 0 */
    .set BUCKET_NOTES_SIZE, 2560
    .set MODELS, 0x06069000  /* the race's models. Each file goes on where the last one's list of pointers was */

    .set BACKUP_LIBRARY, 0x060A0000  /* where the BIOS unpacks its backup library, for the menu, name entry and backup programs */
    .set TASK_LIST, 0x060FFC00  /* the main program's list of tasks: first, last, then w + 12 and w + 14 how many records and blocks are free */

/* ---- The sound CPU's memory, 25A00000 to 25A7FFFF; its places are at the top of src/sound/sound.s ---- */
    .set SOUND_RAM, 0x25A00000  /* SDDRVS.TSK, the driver */
    .set SOUND_RAM_NO_CACHE_BIT, 0x05A00000
    .set SOUND_TEST_RESULT, SOUND_RAM + 0x410
    .set SOUND_IS_MONO, SOUND_RAM + 0x483  /* b */
    .set SOUND_WAITING, SOUND_RAM + 0x4E0  /* b, bit 7: commands wait */
    .set SOUND_PARTS_OFF, SOUND_RAM + 0x4E1  /* b: parts of the driver's main loop off */
    .set SOUND_MAP_LOADED, SOUND_RAM + 0x504  /* b in each area's 8 bytes, bit 7: it is loaded */
    .set SOUND_COMMANDS, SOUND_RAM + 0x700  /* eight places of 16 bytes */
    .set SOUND_CONTROL_6, SOUND_RAM + 0x78C  /* b: what sequence 6 does */
    .set SOUND_CONTROL_7, SOUND_RAM + 0x78E
    .set SOUND_ENGINE, SOUND_RAM + 0x6F00  /* the engines, src/sound/engine */
    .set SOUND_MAPS, SOUND_RAM + 0xA000  /* the area map of the sound file */
    .set SOUND_FILE, SOUND_RAM + 0xB000  /* the .SND file, up to 25A7FFFF */
    .set SOUND_CHIP, 0x25B00000  /* the sound chip's registers; + 400h its common ones */

/* ---- The VDP1: the 3D's chip ---- */
    .set VDP1_VRAM, 0x25C00000  /* 512 KB: the commands, then the textures */
    .set VDP1_COMMANDS_SLAVE, VDP1_VRAM + 0x6000
    .set VDP1_TVMR, 0x25D00000
    .set VDP1_FBCR, 0x25D00002
    .set VDP1_PTMR, 0x25D00004
    .set VDP1_EWDR, 0x25D00006
    .set VDP1_EWLR, 0x25D00008
    .set VDP1_EWRR, 0x25D0000A
    .set VDP1_ENDR, 0x25D0000C
    .set VDP1_EDSR, 0x25D00010

/* ---- The VDP2: the flat screens' chip ---- */
    .set VDP2_VRAM, 0x25E00000  /* 512 KB */
    .set BACK_COLOUR, VDP2_VRAM + 0x7FFFE  /* w: the colour behind everything */
    .set COLOUR_RAM, 0x25F00000  /* 2048 colours, w each */
    .set VDP2_VRAM_NO_CACHE_BIT, 0x05E00000
/* The maps of the menu, name entry, backup and ending programs: two pages of 64 x 64 cells a layer. */
    .set MAP_NBG2, VDP2_VRAM + 0x60000
    .set MAP_NBG2_RIGHT, VDP2_VRAM + 0x62000
    .set MAP_NBG0, VDP2_VRAM + 0x64000
    .set MAP_NBG0_RIGHT, VDP2_VRAM + 0x66000
    .set MAP_NBG3, VDP2_VRAM + 0x68000
    .set MAP_NBG3_RIGHT, VDP2_VRAM + 0x6A000
    .set MAP_NBG1, VDP2_VRAM + 0x6C000
    .set MAP_NBG1_RIGHT, VDP2_VRAM + 0x6E000
/* Their characters. */
    .set CHARS_TEXT, VDP2_VRAM  /* the letters and words of the screen at hand */
    .set CHARS_LINK_DIGITS, VDP2_VRAM + 0x02000  /* the seconds while two consoles look for each other */
    .set CHARS_DIGITS, VDP2_VRAM + 0x09000  /* the select screens' digits */
    .set CHARS_OPTIONS, VDP2_VRAM + 0x0A000  /* the options' rows */
    .set CHARS_OTHER_CONSOLE, VDP2_VRAM + 0x0C000  /* what only linked play shows */
    .set CHARS_CAR_1, VDP2_VRAM + 0x10000  /* player 1's car. Its first character is empty: a layer is cleared with it */
    .set CHARS_CAR_2, VDP2_VRAM + 0x18000  /* player 2's car */
    .set CHARS_BACK, VDP2_VRAM + 0x20000  /* the background's */
    .set CHARS_MESSAGE, VDP2_VRAM + 0x30000  /* the backup messages' own background */
    .set CHARS_PICTURE, VDP2_VRAM + 0x40000  /* a second picture's: the course, the car, the controllers */
/* Its registers, with the names of Sega's manual. */
    .set VDP2_TVMD, 0x25F80000
    .set VDP2_TVSTAT, 0x25F80004
    .set VDP2_RAMCTL, 0x25F8000E
    .set VDP2_CYCA0L, 0x25F80010
    .set VDP2_CYCA1L, 0x25F80014
    .set VDP2_CYCB0L, 0x25F80018
    .set VDP2_CYCB1L, 0x25F8001C
    .set VDP2_BGON, 0x25F80020
    .set VDP2_CHCTLA, 0x25F80028
    .set VDP2_CHCTLB, 0x25F8002A
    .set VDP2_PNCN0, 0x25F80030
    .set VDP2_PNCN1, 0x25F80032
    .set VDP2_PNCN2, 0x25F80034
    .set VDP2_PNCN3, 0x25F80036
    .set VDP2_PLSZ, 0x25F8003A
    .set VDP2_MPOFN, 0x25F8003C
    .set VDP2_MPABN0, 0x25F80040
    .set VDP2_MPCDN0, 0x25F80042
    .set VDP2_MPABN1, 0x25F80044
    .set VDP2_MPCDN1, 0x25F80046
    .set VDP2_MPABN2, 0x25F80048
    .set VDP2_MPCDN2, 0x25F8004A
    .set VDP2_MPABN3, 0x25F8004C
    .set VDP2_MPCDN3, 0x25F8004E
    .set VDP2_SCXIN0, 0x25F80070
    .set VDP2_SCYIN0, 0x25F80074
    .set VDP2_SCXIN1, 0x25F80080
    .set VDP2_SCYIN1, 0x25F80084
    .set VDP2_SCXN2, 0x25F80090
    .set VDP2_SCYN2, 0x25F80092
    .set VDP2_SCXN3, 0x25F80094
    .set VDP2_SCYN3, 0x25F80096
    .set VDP2_SCRCTL, 0x25F8009A
    .set VDP2_LSTA0U, 0x25F800A0
    .set VDP2_LSTA0L, 0x25F800A2
    .set VDP2_LSTA1L, 0x25F800A6
    .set VDP2_WPSX0, 0x25F800C0
    .set VDP2_WPSY0, 0x25F800C2
    .set VDP2_WPEX0, 0x25F800C4
    .set VDP2_WPSX1, 0x25F800C8
    .set VDP2_WPSY1, 0x25F800CA
    .set VDP2_WPEX1, 0x25F800CC
    .set VDP2_WPEY1, 0x25F800CE
    .set VDP2_WCTLA, 0x25F800D0
    .set VDP2_WCTLB, 0x25F800D2
    .set VDP2_CCCTL, 0x25F800EC
    .set VDP2_SFCCMD, 0x25F800EE
    .set VDP2_PRISA, 0x25F800F0
    .set VDP2_PRINA, 0x25F800F8
    .set VDP2_PRINB, 0x25F800FA
    .set VDP2_CCRNA, 0x25F80108
    .set VDP2_CCRNB, 0x25F8010A
    .set VDP2_CLOFEN, 0x25F80110
    .set VDP2_CLOFSL, 0x25F80112
    .set VDP2_COAR, 0x25F80114
    .set VDP2_COAG, 0x25F80116
    .set VDP2_COAB, 0x25F80118
/* ---- The SMPC: pads, clock, resets ---- */
    .set SMPC_IREG0, 0x20100001
    .set SMPC_IREG1, 0x20100003
    .set SMPC_IREG2, 0x20100005
    .set SMPC_IREG3, 0x20100007
    .set SMPC_COMREG, 0x2010001F
    .set SMPC_OREG0, 0x20100021
    .set SMPC_OREG1, 0x20100023
    .set SMPC_OREG3, 0x20100027
    .set SMPC_OREG8, 0x20100031
    .set SMPC_OREG9, 0x20100033
    .set SMPC_OREG12, 0x20100039
    .set SMPC_OREG31, 0x2010005F
    .set SMPC_SR, 0x20100061
    .set SMPC_SF, 0x20100063
    .set SMPC_PDR1, 0x20100075
    .set SMPC_PDR2, 0x20100077
    .set SMPC_DDR1, 0x20100079
    .set SMPC_DDR2, 0x2010007B
    .set SMPC_IOSEL, 0x2010007D
    .set SMPC_EXLE, 0x2010007F
/* ---- The CD drive ---- */
    .set CD_HIRQ, 0x25890008
    .set CD_HIRQ_MASK, 0x2589000C
    .set CD_CR1, 0x25890018
    .set CD_CR2, 0x2589001C
    .set CD_CR3, 0x25890020
    .set CD_CR4, 0x25890024
    .set CD_DATA, 0x25898000
/* ---- The SCU: DMA between the chips, their interrupts ---- */
    .set SCU_D0R, 0x25FE0000
    .set SCU_D0W, 0x25FE0004
    .set SCU_D0C, 0x25FE0008
    .set SCU_D0AD, 0x25FE000C
    .set SCU_D0EN, 0x25FE0010
    .set SCU_D0MD, 0x25FE0014
    .set SCU_DSTA, 0x25FE007C
    .set SCU_NO_CACHE_BIT, 0x05FE0000
/* ---- Each CPU's own registers ---- */
    .set SH2_TIER, 0xFFFFFE10
    .set SH2_FTCSR, 0xFFFFFE11
    .set SH2_FRC, 0xFFFFFE12
    .set SH2_TCR, 0xFFFFFE16
    .set SH2_IPRB, 0xFFFFFE60
    .set SH2_CCR, 0xFFFFFE92
    .set SH2_IPRA, 0xFFFFFEE2
    .set SH2_DVSR, 0xFFFFFF00
