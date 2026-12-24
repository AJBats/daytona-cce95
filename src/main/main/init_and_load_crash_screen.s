/* init_and_load_crash_screen: CCE's 06005950-06005A61
 * init_all, then loads our crash screen (CRASH.BIN) and starts it, if the file is there. */

/* Ultimate, save_ext:
 * The records file's extension: 64 bytes of our own settings in the save, kept in RAM at 002FE7C0
 * (docs/backup.md).
 *
 * The records file (DAYULT_B2_0 since tools/save_name.py, CCE's DAYTONA96_0)
 * is 4029 bytes of records and settings and a 4-byte sum. CCE packs 3871 of
 * them, in BKUP.BIN, NAME.BIN and SLCT.BIN alike: the records, the settings
 * bytes, three bytes from 002FC087-002FC08A (a helper of its own in each
 * program), then the ghost and lap tables. Each program's helper now jumps
 * here with its stream pointer in r4 (patches/save_ext_bkup.s, _name.s,
 * _slct.s): the three bytes as CCE packed them, then the extension byte for
 * byte, so everything after moves 64 bytes on and the file ends at 3935. The
 * file's name is our own, so no CCE save is ever read with this layout.
 *
 * The extension (002FE7C0-002FE7FF) is the end of the stretch CCE's boot
 * clears (002FC000-002FE7FF, 06005368), which nothing else reads or writes;
 * it reads as zeros without a save. Zero is every setting's default.
 * +0  steering, player 1: 0 AUTO, 1 WHEEL, 2 STICK (patches/steering_choice.s)
 * +1  steering, player 2
 * +2  EDIT layouts, 5 bytes each (patches/edit_keys.s), to +31
 * the rest: not used yet
 *
 * Cave: after the crash screen's boot load (patches/crash.s), in the file
 * load nothing calls (06005950-06005A62).
 */

    .global init_and_load_crash_screen
    /* == Ultimate: crash == */
init_and_load_crash_screen:
    sts.l pr, @-r15
    bsr init_all  /* CCE's init */
    nop
    mova DAT_060059C8, r0
    mov r0, r4
    mov.l .L_pool_060059B0, r5
    mov.l .L_load_file_060059B8, r0
    jsr @r0
    nop
    mov.l .L_pool_060059B4, r1
    mov.l @r1, r2
    mov.l .L_pool_060059BC, r3
    cmp/eq r3, r2
    bf .L_060059A2
    mov.l .L_DAT_06018A00_060059C0, r2
    mov.w .L_wpool_060059A8, r3
.L_06005970:
    mov.l @r1, r0
    mov #0x0, r4
    mov.l r4, @r1  /* the scratch zero again behind the copy */
    add #0x4, r1
    mov.l r0, @r2
    dt r3
    bf/s .L_06005970
    add #0x4, r2
    mov.w .L_wpool_060059AA, r3  /* the rest of the sector the load may have written */
.L_06005982:
    mov.l r4, @r1
    dt r3
    bf/s .L_06005982
    add #0x4, r1
    mov.l .L_DAT_06018A00_060059C0, r2
    mov.l .L_pool_060059C4, r1
    or r1, r2
    mov.w .L_wpool_060059AC, r3
.L_06005992:
    mov.l r4, @r2  /* associative purge of the blob's lines */
    dt r3
    bf/s .L_06005992
    add #0x10, r2
    mov.l .L_DAT_06018A00_060059C0, r1
    mov.l @(4, r1), r0  /* crash_init, from the blob's header */
    jsr @r0
    nop
.L_060059A2:
    lds.l @r15+, pr
    rts
    nop
.L_wpool_060059A8:
    .2byte 0x01EA  /* CRASH_AT to 060191A8 */
.L_wpool_060059AA:
    .2byte 0x0016  /* to the end of the sector at 00200800 */
.L_wpool_060059AC:
    .2byte 0x007B  /* 16-byte lines, CRASH_AT to 060191A8 and beyond */
    .2byte 0x0009
    .balign 4
.L_pool_060059B0:
    .4byte 0x00200000
.L_pool_060059B4:
    .4byte 0x20200000
.L_load_file_060059B8:
    .4byte load_file
.L_pool_060059BC:
    .4byte 0x43525348  /* 'CRSH' */
.L_DAT_06018A00_060059C0:
    .4byte DAT_06018A00
.L_pool_060059C4:
    .4byte 0x40000000
    .balign 4
DAT_060059C8:
    .asciz "CRASH.BIN"  /* CRASH.BIN */
    extu.w r0, r0
    /* == Ultimate: save_ext == */
    .byte 0x66, 0x42, 0xD5, 0x1F
    .byte 0x84, 0x51, 0x61, 0x0C, 0x41, 0x09  /* 002FC088 */
    .byte 0x62, 0x50, 0x42, 0x08, 0x42, 0x00, 0x22, 0x1B  /* 002FC087 */
    .byte 0x26, 0x20, 0xC9, 0x03, 0x40, 0x08, 0x40, 0x08, 0x40, 0x00, 0x62, 0x03  /* 087 << 3 | 088 >> 2 */
    .byte 0x84, 0x52, 0x20, 0x2B  /* 002FC089 */
    .byte 0x80, 0x61, 0x84, 0x53  /* (088 & 3) << 5 | 089 */
    .byte 0x80, 0x62, 0x76, 0x03, 0xD5, 0x16, 0xE2, 0x40, 0x60, 0x54, 0x26, 0x00, 0x42, 0x10, 0x8F, 0xFB  /* 002FC08A */
    .byte 0x76, 0x01, 0x00, 0x0B, 0x24, 0x62, 0x66, 0x42, 0xD5, 0x10, 0x60, 0x60, 0x60, 0x0C, 0x61, 0x03
    .byte 0x41, 0x09, 0x41, 0x01
    .byte 0x25, 0x10, 0xC9, 0x07, 0x40, 0x08, 0x61, 0x03, 0x84, 0x61, 0x60, 0x0C, 0x62, 0x03, 0x42, 0x09  /* 002FC087: byte 0 >> 3 */
    .byte 0x42, 0x09, 0x42, 0x01, 0x21, 0x2B, 0xC9, 0x1F
    .byte 0x80, 0x52, 0x60, 0x13  /* 002FC089: byte 1 & 31 */
    .byte 0x80, 0x51, 0x84, 0x62  /* 002FC088: (byte 0 & 7) << 2 | byte 1 >> 5 */
    .byte 0x80, 0x53, 0x76, 0x03, 0xD5, 0x05, 0xE2, 0x40, 0x60, 0x64, 0x25, 0x00, 0x42, 0x10, 0x8F, 0xFB  /* 002FC08A: byte 2 */
    .byte 0x75, 0x01, 0x00, 0x0B, 0x24, 0x62, 0x00, 0x2F, 0xC0, 0x87, 0x00, 0x2F, 0xE7, 0xC0
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
