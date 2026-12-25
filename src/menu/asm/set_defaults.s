/* set_defaults: CCE's 06035644-060356A5
 * The same code as the backup program's set_defaults.
 * Nothing in the program leads here. */
    .global set_defaults
set_defaults:
    sts.l pr, @-r15
    mov.l .L_set_default_records_06035730, r3
    jsr @r3
    nop
    mov.l .L_DAT_06041836_06035734, r5
    mov #0xC, r7
    mov.l .L_option_values_06035738, r4
    mov #0x0, r6
.L_06035654:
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
    bf/s .L_06035654
    add #0x1, r4
    mov #0x1, r6
    mov.l .L_DAT_0604182D_0603573C, r5
    mov #0xA, r7
    mov.l .L_sound_option_values_1_06035740, r4
.L_0603567A:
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
    bf/s .L_0603567A
    add #0x1, r4
    mov.l .L_sound_option_values_06035744, r2
    mov.l .L_pool_06035748, r3
    mov.b @r3, r0
    and #0x1, r0
    mov.b r0, @r2
    bra rows_to_settings
    lds.l @r15+, pr
