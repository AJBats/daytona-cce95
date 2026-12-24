/* load_attract_half: CCE's 0600A8B2-0600A95B
 * Ours, where the library's unused GFS_Load was: loads the half of DEMOTTL.BIN with the attract the
 * options chose. */

/* Ultimate, attract_load:
 * Options > Sound > ATTRACT: ORIGINAL (DUSA's attract, docs/attract.md) or
 * CCE (CCE's own, as it shipped). patches/attract_choice.s sends the attract's load
 * here.
 *
 * DEMOTTL.BIN holds both (tools/title_convert.py): CCE's original file in
 * its first 56 sectors, with blocks that put back what our attract changed
 * in RACE.BIN, then ours from sector 56, with blocks that put ours back.
 * Each is a block file as 06007D94 reads (a count, then (size, address)
 * pairs, then the blocks). The race start read the whole file through
 * 06007D94 (060058B4, then the copy); demo_load reads only the chosen half,
 * so each attract loads as long as it did on its own, and copies it out as
 * 06007D94 does, colour RAM in VBlank.
 *
 * The choice is 002FC3AB (0: ORIGINAL), a settings byte the boot clears and
 * nothing else uses; patches/attract_save_*.s keep it in the backup.
 *
 * Cave: GFS_Load (0600A8B2), the SBL library's, which the game never calls
 * (no calls, branches or pointers to it; never run in the attract, 1P or 2P
 * races). It reads a file from a sector offset (GFS_Open 0600A582, GFS_Seek
 * 0600A64A, GFS_Fread 0600A95C, GFS_Close 0600A62C), as demo_load does.
 * Its neighbour at 0600A8A4 keeps its literal at 0600A950.
 */

    .global load_attract_half
    /* == Ultimate: attract_load == */
load_attract_half:
    sts.l pr, @-r15
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r5, r13
    mov.l .L_not_loading_0600A930, r1
    mov #0x0, r0
    mov.b r0, @r1  /* loading, as 060058B4 */
    mov.l attract_file_name_at, r4
    bsr gfs_name_to_id  /* GFS_NameToId */
    nop
    bsr gfs_open  /* GFS_Open */
    mov r0, r4
    mov r0, r14  /* the file */
    mov.l .L_pool_0600A938, r0
    mov.b @r0, r0
    tst r0, r0
    bf/s .L_0600A8DE  /* CCE: its half, the file's first 56 sectors */
    mov #0x38, r5
    mov r14, r4  /* ORIGINAL: ours, from sector 56 to the end */
    bsr gfs_seek  /* GFS_Seek */
    mov #0x0, r6
    mov.w .L_wpool_0600A92C, r5
.L_0600A8DE:
    mov r14, r4
    mov r13, r6
    mov #0xE, r7
    bsr gfs_read  /* GFS_Fread */
    shll16 r7  /* at most 0xE0000 bytes, as 060058B4 */
    bsr gfs_close  /* GFS_Close */
    mov r14, r4
    mov.l .L_not_loading_0600A930, r1
    mov #0x1, r0
    mov.b r0, @r1
    mov.l @r13+, r1  /* the blocks */
    mov r1, r7
    shll2 r7
    shll r7
    add r13, r7  /* their data, after the (size, address) pairs */
.L_0600A8FC:
    mov.l @r13+, r6
    mov.l @r13+, r5
    mov r5, r0
    shlr16 r0
    mov.w .L_wpool_0600A92E, r2
    cmp/eq r2, r0
    bf/s .L_0600A912
    shlr2 r6
    mov.l .L_wait_vblank_in_0600A93C, r0  /* colour RAM in VBlank, as 06007D94 */
    jsr @r0
    nop
.L_0600A912:
    mov.l @r7+, r0
    dt r6
    mov.l r0, @r5
    bf/s .L_0600A912
    add #0x4, r5
    dt r1
    bf .L_0600A8FC
    mov.l @r15+, r13
    mov.l @r15+, r14
    lds.l @r15+, pr
    mov.l .L_pool_0600A940, r0  /* the race start, after its load */
    jmp @r0
    nop
.L_wpool_0600A92C:
    .2byte 0x01C0  /* sectors, as 060058B4 */
.L_wpool_0600A92E:
    .2byte 0x25F0
    .balign 4
.L_not_loading_0600A930:
    .4byte not_loading
    /* Where the race program has the name of the file, DEMOTTL.BIN. tools/race_syms.py puts it here. */
    .global attract_file_name_at
attract_file_name_at:
    .4byte 0x0604ECFC  /* "DEMOTTL.BIN" */
.L_pool_0600A938:
    .4byte 0x002FC3AB
.L_wait_vblank_in_0600A93C:
    .4byte wait_vblank_in
.L_pool_0600A940:
    .4byte 0x06029280
    .byte 0x00, 0xC0, 0x09, 0x14, 0x08, 0x00, 0xFF, 0xFF
    .balign 4
.L_gfs_get_fields_0600A94C:
    .4byte gfs_get_fields
.L_gfs_drive_amount_in_0600A950:
    .4byte gfs_drive_amount_in
    .4byte gfs_memory
    .4byte divide_hardware
