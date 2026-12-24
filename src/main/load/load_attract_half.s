/* load_attract_half: CCE's 0600A8A4-0600A95B
 * Ours, where the library's unused GFS_Load was: loads the half of DEMOTTL.BIN with the attract the
 * options chose. Nothing in the program leads here. */

/* Ultimate, attract_load:
 * Options > Sound > ATTRACT: ORIGINAL (DUSA's attract, docs/attract.md) or
 * CCE (CCE's own, as it shipped). Assembled into patches/attract_load.patch
 * by tools/mkpatch.py; patches/attract_choice.s sends the attract's load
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
load_attract_half:
    tst r4, r4
    bf .L_0600A8AC
    bra gfs_set_error
    mov #-0xB, r4
.L_0600A8AC:
    mov.l .L_gfs_drive_amount_in_0600A950, r2
    jmp @r2
    nop
    /* == Ultimate: attract_load == */
    .byte 0x4F, 0x22, 0x2F, 0xE6, 0x2F, 0xD6, 0x6D, 0x53, 0xD1, 0x1D, 0xE0, 0x00
    .byte 0x21, 0x00, 0xD4, 0x1C  /* loading, as 060058B4 */
    .byte 0xBD, 0x8F, 0x00, 0x09  /* GFS_NameToId */
    .byte 0xBE, 0x5C, 0x64, 0x03  /* GFS_Open */
    .byte 0x6E, 0x03, 0xD0, 0x1A, 0x60, 0x00, 0x20, 0x08  /* the file */
    .byte 0x8F, 0x04, 0xE5, 0x38  /* CCE: its half, the file's first 56 sectors */
    .2byte 0x64E3  /* ORIGINAL: ours, from sector 56 to the end */
    bsr unused_gfs_seek  /* GFS_Seek */
    .byte 0xE6, 0x00, 0x95, 0x26, 0x64, 0xE3, 0x66, 0xD3, 0xE7, 0x0E
    .2byte 0xB03A  /* GFS_Fread */
    .2byte 0x4728  /* at most 0xE0000 bytes, as 060058B4 */
    .byte 0xBE, 0xA0, 0x64, 0xE3, 0xD1, 0x10, 0xE0, 0x01, 0x21, 0x00  /* GFS_Close */
    .byte 0x61, 0xD6, 0x67, 0x13, 0x47, 0x08, 0x47, 0x00  /* the blocks */
    .byte 0x37, 0xDC, 0x66, 0xD6, 0x65, 0xD6, 0x60, 0x53, 0x40, 0x29, 0x92, 0x13, 0x30, 0x20, 0x8F, 0x03  /* their data, after the (size, address) pairs */
    .byte 0x46, 0x09
    .byte 0xD0, 0x0B, 0x40, 0x0B, 0x00, 0x09, 0x60, 0x76, 0x46, 0x10, 0x25, 0x02, 0x8F, 0xFB, 0x75, 0x04  /* colour RAM in VBlank, as 06007D94 */
    .byte 0x41, 0x10, 0x8B, 0xED, 0x6D, 0xF6, 0x6E, 0xF6, 0x4F, 0x26
    .byte 0xD0, 0x06, 0x40, 0x2B, 0x00, 0x09  /* the race start, after its load */
    .byte 0x01, 0xC0, 0x25, 0xF0  /* sectors, as 060058B4 */
    .balign 4
    .4byte not_loading
    .byte 0x06, 0x04, 0xEC, 0xFC, 0x00, 0x2F, 0xC3, 0xAB  /* "DEMOTTL.BIN" */
    .balign 4
    .4byte wait_vblank_in
    .byte 0x06, 0x02, 0x92, 0x80, 0x00, 0xC0, 0x09, 0x14, 0x08, 0x00, 0xFF, 0xFF
    .balign 4
.L_gfs_get_fields_0600A94C:
    .4byte gfs_get_fields
.L_gfs_drive_amount_in_0600A950:
    .4byte gfs_drive_amount_in
    .4byte gfs_memory
    .4byte divide_hardware
