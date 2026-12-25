/* init_options: CCE's 06031AA0-06031AE7
 * Sets the highest value of each options row, then settings_to_rows. */
    .global init_options
init_options:
    mov.l .L_DAT_06041206_06031B3C, r5
    mov #0xC, r7
    mov.l .L_option_ends_06031B40, r4
    mov #0x0, r6
.L_06031AA8:
    mov.b @r5, r3
    add #0x3, r6
    mov.b r3, @r4
    add #0x1, r5
    mov.b @r5, r2
    cmp/hs r7, r6
    add #0x1, r4
    add #0x1, r5
    mov.b r2, @r4
    add #0x1, r4
    mov.b @r5, r3
    add #0x1, r5
    mov.b r3, @r4
    bf/s .L_06031AA8
    add #0x1, r4
    mov #0x0, r6
    mov.l .L_DAT_060411FC_06031B44, r4
    mov #0xA, r7
    mov.l .L_sound_option_ends_06031B48, r5
.L_06031ACE:
    add #0x2, r6
    mov.b @r4, r3
    cmp/hs r7, r6
    mov.b r3, @r5
    add #0x1, r4
    mov.b @r4, r2
    add #0x1, r5
    mov.b r2, @r5
    add #0x1, r4
    bf/s .L_06031ACE
    add #0x1, r5
    bra settings_to_rows
    nop
