/* settings_to_rows: CCE's 0603249E-0603256B
 * Copies the settings (002FC398 on) to the options' and the sound page's rows. */
    .global settings_to_rows
settings_to_rows:
    mov #0x1, r6
    mov.l .L_pool_06032504, r2
    mov.l .L_pool_060324F4, r5
    mov.l .L_option_values_060324F8, r4
    mov.b @r5, r3
    mov.b r3, @r4
    mov r4, r7
    mov.b @(1, r5), r0
    mov #0x0, r5
    mov.b r0, @(1, r4)
    mov.l .L_pool_060324FC, r0
    mov.l .L_pool_06032500, r3
    mov.b @r0, r0
    mov.b r0, @(2, r4)
    mov.b @r3, r0
    mov.b r0, @(3, r4)
    mov.b @r2, r1
    tst r1, r1
    bf/s .L_06032508
    add #0x4, r7
    bra .L_0603250A
    mov.b r6, @r7
.L_wpool_060324CA:
    .2byte 0x0090
.L_wpool_060324CC:
    .2byte 0x0080
.L_wpool_060324CE:
    .2byte 0x00A1
    .balign 4
.L_DAT_0603FC7C_060324D0:
    .4byte DAT_0603FC7C
.L_pool_060324D4:
    .4byte main_pad_types
.L_pool_060324D8:
    .4byte SHARED_LAYOUTS_BY_PAD
.L_pool_060324DC:
    .4byte CHARS_OPTIONS
.L_pool_060324E0:
    .4byte MAP_NBG2
.L_draw_picture_060324E4:
    .4byte draw_picture
.L_menu_ticks_060324E8:
    .4byte menu_ticks
.L_option_cycles_1_060324EC:
    .4byte option_cycles_1
.L_set_cycled_colour_060324F0:
    .4byte set_cycled_colour
.L_pool_060324F4:
    .4byte SHARED_HANDLING_1
.L_option_values_060324F8:
    .4byte option_values
.L_pool_060324FC:
    .4byte SHARED_ARCADE_TYPE
.L_pool_06032500:
    .4byte SHARED_SKILL
.L_pool_06032504:
    .4byte SHARED_DIFFERENCES
.L_06032508:
    mov.b r5, @r7
.L_0603250A:
    mov r4, r7
    mov.l .L_pool_060325F8, r3
    mov.b @r3, r2
    tst r2, r2
    bf/s .L_0603251A
    add #0x5, r7
    bra .L_0603251C
    mov.b r6, @r7
.L_0603251A:
    mov.b r5, @r7
.L_0603251C:
    mov.l .L_pool_060325FC, r3
    mov r4, r7
    mov.l .L_pool_06032600, r2
    mov.b @r3, r0
    mov.b r0, @(6, r4)
    mov.b @r2, r1
    tst r1, r1
    bf/s .L_06032532
    add #0x7, r7
    bra .L_06032534
    mov.b r6, @r7
.L_06032532:
    mov.b r5, @r7
.L_06032534:
    mov.l .L_pool_06032604, r3
    mov r4, r7
    mov.b @r3, r2
    tst r2, r2
    bf/s .L_06032544
    add #0x8, r7
    bra .L_06032546
    mov.b r6, @r7
.L_06032544:
    mov.b r5, @r7
.L_06032546:
    mov.l .L_sound_option_values_06032608, r4
    mov.l .L_pool_0603260C, r2
    mov.b @r2, r3
    mov.l .L_pool_06032610, r1
    mov.b r3, @r4
    mov.b @r1, r0
    mov.b r0, @(1, r4)
    mov.l .L_pool_06032614, r5
    mov.b @r5, r0
    mov.b r0, @(2, r4)
    mov.b @(1, r5), r0
    mov.b r0, @(3, r4)
    mov.b @(2, r5), r0
    mov.b r0, @(4, r4)
    mov.b @(3, r5), r0
    mov.b r0, @(5, r4)
    mov.b @(4, r5), r0
    rts
    mov.b r0, @(6, r4)
