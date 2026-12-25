/* set_song_names: CCE's 06031E8C-06032161
 * Points the sound page's rows at the names (table 002AD470) of the songs chosen. */

/* Ultimate, bgm_menu:
 * Options > Sound's BGM list with DUSA's '95 songs (docs/music.md).
 *
 * The page draws a course's BGM choice (rows 12-16) and the BGM test's
 * entry (row 17) from its name table (06031E8C, through the literal at
 * 06031F98), and the BGM test plays the entry's track from its track table
 * (06032E4A, through 06032F34). tools/options_sound.py puts both in OPT.DAT's
 * block, which the Options screens have at 0x250000: the 13 choices of
 * patches/bgm_tables.s first, then the sound test's 21 others. Left and
 * right wrap a row's value at its maximum (060411FC, rows 10-19, copied to
 * 06042562 when the page opens): the course rows take the 13 choices, the
 * BGM test 34 entries (options_sound.py steps both in its own order, the
 * BGM test past choices 9-11, which are 6-8 again).
 */

/* Ultimate, original_music:
 * DUSA's own music by default: a new save gets Daytona USA '95's The King of
 * Speed, Let's Go Away and Sky High on the three DUSA courses, not CCE's
 * remixes. National Park Speedway and Desert City keep theirs.
 *
 * BGM select (Options > Sound): one byte per course at 002FC3A2-002FC3A6,
 * an index into the BGM list (patches/bgm_tables.s, docs/music.md): 0-5
 * CCE's remixes, Noisy Roars, Pounding Pavement (remix) and the Medley,
 * 6-8 The King of Speed, Let's Go Away and Sky High in the version the disc
 * carries ('95's, or CCE's arcade originals: docs/options.md), 9-11 the
 * same again, 12 Pounding Pavement '95. Until 2026-11-08, 6-8 were CCE's
 * originals: a save from then keeps 6-8 and gets the disc's version.
 * The defaults are a settings block in each overlay that can reset them
 * (all load at 06028000): BKUP.BIN 0602B550 copies block + 1 (BGM volume,
 * BGM select) and block + 10 into the settings when the backup has no
 * save; NAME.BIN and SLCT.BIN carry the same block and routine. Default
 * BGM select 0 1 2 3 4 -> 6 7 8 3 4.
 */

    .global set_song_names
set_song_names:
    mov.l r14, @-r15
    mov #0xC, r5
    mov.w .L_wpool_06031F84, r7
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r7, r6
    mov.l .L_sound_rows_06031F9C, r4
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0xD, r11
    mov.l .L_sound_option_values_06031F90, r12
    mov.l r9, @-r15
    mov.l r8, @-r15
    add #-0x8, r15
    mov.l .L_DAT_0604182E_06031F94, r13
    mov.l .L_pool_06031F98, r14
    bra .L_060320C4
    add #-0x20, r6
.L_06031EB0:
    mov r5, r0
    add #-0xA, r0
    mov.b @(r0, r12), r9
    mov r5, r10
    add #-0xC, r10
    extu.b r9, r8
    mov.l r10, @r15
    shll2 r8
    shll r10
    add #0xF, r10
    mov r10, r3
    mov r10, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r4, r3
    shll r8
    mov.l r3, @(4, r15)
    extu.b r9, r9
    add r14, r8
    mov.l @r8, r2
    mov.l r2, @r3
    mov.l @(4, r15), r3
    mov.b @(5, r8), r0
    mov.b r0, @(10, r3)
    mov.l @r15, r3
    add r13, r3
    mov.b @r3, r2
    cmp/eq r9, r2
    bf .L_06031F00
    mov r10, r2
    mov r10, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r4, r2
    bra .L_06031F10
    mov r7, r0
.L_06031F00:
    mov r10, r2
    mov r10, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r4, r2
    mov r6, r0
.L_06031F10:
    mov.w r0, @(8, r2)
    mov r5, r0
    cmp/eq #0x11, r0
    bf/s .L_06031F2A
    add #0x1, r5
    mov r10, r3
    shll r10
    add r3, r10
    shll2 r10
    exts.w r10, r10
    add r4, r10
    mov r6, r0
    mov.w r0, @(8, r10)
.L_06031F2A:
    mov r5, r0
    add #-0xA, r0
    mov r5, r8
    mov.b @(r0, r12), r9
    add #-0xC, r8
    mov r8, r10
    shll r10
    add #0xF, r10
    mov r10, r3
    mov r10, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r4, r3
    mov.l r3, @r15
    extu.b r9, r2
    shll2 r2
    shll r2
    add r14, r2
    add r13, r8
    mov.l r2, @(4, r15)
    extu.b r9, r9
    mov.l @r2, r1
    mov.l r1, @r3
    mov.l @r15, r3
    mov.l @(4, r15), r0
    mov.b @(5, r0), r0
    mov.b r0, @(10, r3)
    mov.b @r8, r3
    cmp/eq r9, r3
    bf .L_06031FA0
    mov r10, r3
    mov r10, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r4, r3
    mov r7, r0
    mov.w r0, @(8, r3)
    bra .L_06031FB2
    nop
.L_wpool_06031F80:
    .2byte 0x00FF
.L_wpool_06031F82:
    .2byte 0x00FC
.L_wpool_06031F84:
    .2byte 0x00B0
    .2byte 0xFFFF
    .balign 4
.L_pool_06031F88:
    .4byte MAP_NBG2
.L_clear_box_06031F8C:
    .4byte clear_box
.L_sound_option_values_06031F90:
    .4byte sound_option_values
    /* == Ultimate: original_music == */
    /* Options > Sound shows a course's BGM name in yellow when it is the default, */
    /* green otherwise. SLCT.BIN 06031E8C makes that call by comparing the BGM */
    /* index with byte [0603F610 + row], the course-select order map (00 01 02 03 */
    /* 04), which only matched the defaults because each course's default was its */
    /* own index. Point it at the default BGM select in the settings block instead */
    /* (the sixth row, the sound test, is always drawn green). */
.L_DAT_0604182E_06031F94:
    .4byte DAT_0604182E
    /* == Ultimate: bgm_menu == */
.L_pool_06031F98:
    .4byte OPT_OUR_SONG_NAMES  /* the name table, was 0603F860 */
.L_sound_rows_06031F9C:
    .4byte sound_rows
.L_06031FA0:
    mov r10, r2
    mov r10, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r4, r2
    mov r6, r0
    mov.w r0, @(8, r2)
.L_06031FB2:
    mov r5, r0
    cmp/eq #0x11, r0
    bf/s .L_06031FCA
    add #0x1, r5
    mov r10, r3
    shll r10
    add r3, r10
    shll2 r10
    exts.w r10, r10
    add r4, r10
    mov r6, r0
    mov.w r0, @(8, r10)
.L_06031FCA:
    mov r5, r0
    add #-0xA, r0
    mov r5, r10
    mov.b @(r0, r12), r9
    add #-0xC, r10
    mov.l r10, @(4, r15)
    extu.b r9, r8
    shll r10
    add #0xF, r10
    mov r10, r3
    mov r10, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r4, r3
    shll2 r8
    mov.l r3, @r15
    extu.b r9, r9
    shll r8
    add r14, r8
    mov.l @r8, r2
    mov.l r2, @r3
    mov.l @r15, r3
    mov.b @(5, r8), r0
    mov.b r0, @(10, r3)
    mov.l @(4, r15), r3
    add r13, r3
    mov.b @r3, r2
    cmp/eq r9, r2
    bf .L_0603201A
    mov r10, r2
    mov r10, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r4, r2
    bra .L_0603202A
    mov r7, r0
.L_0603201A:
    mov r10, r2
    mov r10, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r4, r2
    mov r6, r0
.L_0603202A:
    mov.w r0, @(8, r2)
    mov r5, r0
    cmp/eq #0x11, r0
    bf/s .L_06032044
    add #0x1, r5
    mov r10, r3
    shll r10
    add r3, r10
    shll2 r10
    exts.w r10, r10
    add r4, r10
    mov r6, r0
    mov.w r0, @(8, r10)
.L_06032044:
    mov r5, r0
    add #-0xA, r0
    mov.b @(r0, r12), r9
    mov r5, r8
    add #-0xC, r8
    mov r8, r10
    shll r10
    add #0xF, r10
    mov r10, r3
    mov r10, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r4, r3
    extu.b r9, r2
    mov.l r3, @r15
    add r13, r8
    shll2 r2
    shll r2
    add r14, r2
    extu.b r9, r9
    mov.l r2, @(4, r15)
    mov.l @r2, r1
    mov.l r1, @r3
    mov.l @r15, r3
    mov.l @(4, r15), r0
    mov.b @(5, r0), r0
    mov.b r0, @(10, r3)
    mov.b @r8, r3
    cmp/eq r9, r3
    bf .L_0603209A
    mov r10, r3
    mov r10, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r4, r3
    mov r7, r0
    mov.w r0, @(8, r3)
    bra .L_060320AC
    nop
.L_0603209A:
    mov r10, r2
    mov r10, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r4, r2
    mov r6, r0
    mov.w r0, @(8, r2)
.L_060320AC:
    mov r5, r0
    cmp/eq #0x11, r0
    bf/s .L_060320C4
    add #0x1, r5
    mov r10, r3
    shll r10
    add r3, r10
    shll2 r10
    exts.w r10, r10
    add r4, r10
    mov r6, r0
    mov.w r0, @(8, r10)
.L_060320C4:
    cmp/gt r11, r5
    bt .L_060320CC
    bra .L_06031EB0
    nop
.L_060320CC:
    mov #0x11, r9
    cmp/gt r9, r5
    bt .L_06032150
.L_060320D2:
    mov r5, r0
    add #-0xA, r0
    mov r5, r11
    mov.b @(r0, r12), r10
    add #-0xC, r11
    mov.l r11, @(4, r15)
    extu.b r10, r2
    shll r11
    add #0xF, r11
    mov r11, r8
    mov r11, r3
    shll r8
    add r3, r8
    shll2 r8
    exts.w r8, r8
    add r4, r8
    shll2 r2
    shll r2
    add r14, r2
    mov.l r2, @r15
    extu.b r10, r10
    mov.l @r2, r3
    mov.l r3, @r8
    mov.l @r15, r0
    mov.b @(5, r0), r0
    mov.b r0, @(10, r8)
    mov.l @(4, r15), r3
    add r13, r3
    mov.b @r3, r2
    cmp/eq r10, r2
    bf .L_06032122
    mov r11, r2
    mov r11, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r4, r2
    bra .L_06032132
    mov r7, r0
.L_06032122:
    mov r11, r2
    mov r11, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r4, r2
    mov r6, r0
.L_06032132:
    mov.w r0, @(8, r2)
    mov r5, r0
    cmp/eq #0x11, r0
    bf/s .L_0603214C
    add #0x1, r5
    mov r11, r3
    shll r11
    add r3, r11
    shll2 r11
    exts.w r11, r11
    add r4, r11
    mov r6, r0
    mov.w r0, @(8, r11)
.L_0603214C:
    cmp/gt r9, r5
    bf .L_060320D2
.L_06032150:
    add #0x8, r15
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
