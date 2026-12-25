/* set_defaults: CCE's 0602B550-0602B683
 * The game without a save: set_default_records and the default settings. */
    .global set_defaults
set_defaults:
    sts.l pr, @-r15
    mov.l .L_set_default_records_0602B63C, r3
    jsr @r3
    nop
    mov.l .L_DAT_06036F16_0602B640, r5
    mov #0xC, r7
    mov.l .L_option_values_0602B644, r4
    mov #0x0, r6
.L_0602B560:
    mov.b @r5, r2
    add #0x3, r6
    mov.b r2, @r4
    add #0x1, r5
    mov.b @r5, r3
    cmp/hs r7, r6
    add #0x1, r4
    add #0x1, r5
    mov.b r3, @r4
    add #0x1, r4
    mov.b @r5, r2
    add #0x1, r5
    mov.b r2, @r4
    bf/s .L_0602B560
    add #0x1, r4
    mov #0x1, r6
    mov.l .L_DAT_06036F0D_0602B648, r5
    mov #0xA, r7
    mov.l .L_sound_option_values_1_0602B64C, r4
.L_0602B586:
    add #0x3, r6
    mov.b @r5, r2
    cmp/hs r7, r6
    mov.b r2, @r4
    add #0x1, r5
    mov.b @r5, r3
    add #0x1, r4
    mov.b r3, @r4
    add #0x1, r5
    mov.b @r5, r2
    add #0x1, r4
    mov.b r2, @r4
    add #0x1, r5
    bf/s .L_0602B586
    add #0x1, r4
    mov.l .L_sound_option_values_0602B650, r2
    mov.l .L_pool_0602B654, r3
    mov.b @r3, r0
    and #0x1, r0
    mov.b r0, @r2
    bra .L_0602B5B2
    lds.l @r15+, pr
.L_0602B5B2:
    mov #0x1, r6
    mov.l .L_pool_0602B664, r7
    mov.l .L_pool_0602B658, r5
    mov.l .L_option_values_0602B644, r4
    mov.b @r4, r3
    mov.l .L_pool_0602B660, r2
    mov.b r3, @r5
    mov.b @(1, r4), r0
    mov.b r0, @(1, r5)
    mov.l .L_pool_0602B65C, r3
    mov.b @(2, r4), r0
    mov.b r0, @r3
    mov.b @(3, r4), r0
    mov.b r0, @r2
    mov.b @(4, r4), r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf/s .L_0602B5DC
    mov #0x0, r5
    bra .L_0602B5DE
    mov.b r5, @r7
.L_0602B5DC:
    mov.b r6, @r7
.L_0602B5DE:
    mov.l .L_pool_0602B668, r7
    mov.b @(5, r4), r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0602B5EC
    bra .L_0602B5EE
    mov.b r5, @r7
.L_0602B5EC:
    mov.b r6, @r7
.L_0602B5EE:
    mov.b @(6, r4), r0
    mov.l .L_pool_0602B66C, r3
    mov.b r0, @r3
    mov.l .L_pool_0602B670, r7
    mov.b @(7, r4), r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0602B602
    bra .L_0602B604
    mov.b r5, @r7
.L_0602B602:
    mov.b r6, @r7
.L_0602B604:
    mov.l .L_pool_0602B674, r7
    mov.b @(8, r4), r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0602B612
    bra .L_0602B614
    mov.b r5, @r7
.L_0602B612:
    mov.b r6, @r7
.L_0602B614:
    mov.l .L_sound_option_values_0602B650, r4
    mov.b @r4, r3
    mov.l .L_pool_0602B678, r2
    mov.b r3, @r2
    mov.b @(1, r4), r0
    mov.l .L_pool_0602B67C, r1
    mov.l .L_pool_0602B680, r5
    mov.b r0, @r1
    mov.b @(2, r4), r0
    mov.b r0, @r5
    mov.b @(3, r4), r0
    mov.b r0, @(1, r5)
    mov.b @(4, r4), r0
    mov.b r0, @(2, r5)
    mov.b @(5, r4), r0
    mov.b r0, @(3, r5)
    mov.b @(6, r4), r0
    rts
    mov.b r0, @(4, r5)
    .2byte 0xFFFF
    .balign 4
.L_set_default_records_0602B63C:
    .4byte set_default_records
.L_DAT_06036F16_0602B640:
    .4byte DAT_06036F16
.L_option_values_0602B644:
    .4byte option_values
.L_DAT_06036F0D_0602B648:
    .4byte DAT_06036F0D
.L_sound_option_values_1_0602B64C:
    .4byte sound_option_values_1
.L_sound_option_values_0602B650:
    .4byte sound_option_values
.L_pool_0602B654:
    .4byte main_console_sound_setting
.L_pool_0602B658:
    .4byte SHARED_HANDLING_1
.L_pool_0602B65C:
    .4byte SHARED_ARCADE_TYPE
.L_pool_0602B660:
    .4byte SHARED_SKILL
.L_pool_0602B664:
    .4byte SHARED_DIFFERENCES
.L_pool_0602B668:
    .4byte SHARED_SECTIONS_SHOWN
.L_pool_0602B66C:
    .4byte SHARED_GHOST_CAR
.L_pool_0602B670:
    .4byte SHARED_DIFFERENCES_ATTACK
.L_pool_0602B674:
    .4byte SHARED_SECTIONS_SHOWN_ATTACK
.L_pool_0602B678:
    .4byte SHARED_SOUND_OUTPUT
.L_pool_0602B67C:
    .4byte SHARED_MUSIC_VOLUME
.L_pool_0602B680:
    .4byte SHARED_SONGS
