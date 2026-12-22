/* FUN_06029E90  0x06029E90-0x06029F73  (generated naked asm shim) */

/* Ultimate, sector_fallback (from DaytonaDecompV2 patches/sector_fallback.s):
 * The course drawing's sector for a camera off the road. Assembled into
 * patches/sector_fallback.patch by tools/mkpatch.py.
 *
 * CCE draws the course by the sector under the camera's eye (CSn_BLK.BIN):
 * the view build looks it up (0602A6EC, from 06029DA2: the quads of the
 * course's sector map, around the road) and keeps its record at +0x60 of
 * the camera struct; the course drawing (06029D8C) then draws a run of
 * course blocks from the sector's own, as many as the record's count for
 * the way the camera looks, and the blocks its record lists (0602A118). A
 * camera over no sector left +0x60 at 0, and the drawing read the count and
 * the list through a null record: random blocks from the BIOS's bytes, and
 * too many of them. CCE's race cameras
 * stay over the road; DUSA's attract cranes don't (Seaside Galaxy's
 * opening hangs over the sea beside the bridge: no bridge, cars flickering,
 * a few frames a second). Now, when no sector lies under the eye, the view
 * build takes the sector nearest the eye (by the centre of its quad: the
 * lookup is run again on that centre), and failing that the sector of the
 * car the camera follows (*06052098).
 *
 * Cave: 0603C6A0-0603C733, in the function at 0603C6A0 (to 0603C795),
 * which nothing calls, branches to, points at or loads from in any of the
 * game's files (tools/cave_check.py); its literals at 0603C7E0 stay.
 */

int FUN_06029E90(void) asm {
        mov.l r3, @-r15
        mov.l r4, @-r15
        mov.l r5, @-r15
        mov.l r7, @-r15
        mov.l r0, @-r15
        mov.l .L_pool_06029F34, r3
        mov.w @r3, r3
        mov #0x0, r5
        mov.l .L_pool_06029F48, r8
        mov.b @r8, r8
    .L_06029EA4:
        and r3, r0
        mov r0, r4
        shll2 r4
        mov.l .L_pool_06029F64, r2
        mov.l @r2, r2
        add r4, r2
        mov.l @r2, r2
        tst r2, r2
        bt/s .L_06029EBC
        nop
        mov.w @r2, r2
        add r2, r5
    .L_06029EBC:
        dt r7
        bf/s .L_06029EA4
        add r8, r0
        mov r5, r0
        shll2 r0
        shll r0
        sub r5, r0
        shlr2 r0
        shlr2 r0
        sub r0, r5
        mov.l @r15+, r0
        mov.l r0, @-r15
        mov #0x0, r1
        mov #0x0, r7
    .L_06029ED8:
        and r3, r0
        mov r0, r4
        shll2 r4
        mov.l .L_pool_06029F64, r2
        mov.l @r2, r2
        add r4, r2
        mov.l @r2, r2
        tst r2, r2
        bt/s .L_06029EF0
        nop
        mov.w @r2, r2
        add r2, r7
    .L_06029EF0:
        mov #0x1, r2
        add r2, r1
        cmp/ge r5, r7
        bf/s .L_06029ED8
        add r8, r0
        mov.l @r15+, r0
        mov.l @r15+, r7
        mov.l @r15+, r5
        mov.l @r15+, r4
        mov.l @r15+, r3
        mov r7, r2
        sub r1, r2
        rts
        mov r1, r7
    .L_pool_06029F0C:
        .4byte 0x0605173C
    .L_pool_06029F10:
        .4byte FUN_0602AA84
    .L_pool_06029F14:
        .4byte 0x06052094
    .L_pool_06029F18:
        /* == Ultimate: sector_fallback == */
        .4byte sector_fallback_sector_lookup  /* the view build's sector lookup, was 0602A6EC */
    .L_pool_06029F1C:
        .4byte FUN_0602A958
    .L_pool_06029F20:
        .4byte 0x00014000
    .L_pool_06029F24:
        .4byte FUN_060456C8
    .L_pool_06029F28:
        .4byte 0x00000052
    .L_pool_06029F2C:
        .4byte 0x060520C6
    .L_pool_06029F30:
        .4byte 0x0605161C
    .L_pool_06029F34:
        .4byte 0x06054930
    .L_pool_06029F38:
        .4byte 0x0000006F
    .L_pool_06029F3C:
        .4byte 0x06051614
    .L_pool_06029F40:
        .4byte 0x06051610
    .L_pool_06029F44:
        .4byte 0x00000068
    .L_pool_06029F48:
        .4byte 0x06051BA0
    .L_pool_06029F4C:
        .4byte 0x0600751C
    .L_pool_06029F50:
        .4byte 0x06005100
    .L_pool_06029F54:
        .4byte 0x0605450C
    .L_pool_06029F58:
        .4byte FUN_0602A048
    .L_pool_06029F5C:
        .4byte 0x06007500
    .L_pool_06029F60:
        .4byte 0x00008000
    .L_pool_06029F64:
        .4byte 0x06051738
    .L_wpool_06029F68:
    DAT_06029F68:
        .2byte 0x0000
    .L_wpool_06029F6A:
        .2byte 0x0000
    .L_wpool_06029F6C:
        .byte 0x00
    DAT_06029F6D:
        .byte 0x02
    .L_wpool_06029F6E:
        .2byte 0x0101
    .L_wpool_06029F70:
        .2byte 0x0001
    .L_wpool_06029F72:
        .2byte 0x0009
}
