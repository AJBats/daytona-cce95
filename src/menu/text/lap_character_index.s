/* lap_character_index: CCE's 06029B4E-06029B97
 * The place of character r4 in the picture draw_lap_character uses. */
    .global lap_character_index
lap_character_index:
    mov #0x30, r3
    mov.l r14, @-r15
    extu.b r4, r14
    cmp/ge r3, r14
    bf .L_06029B66
    mov #0x39, r1
    cmp/gt r1, r14
    bt .L_06029B66
    mov.w .L_wpool_06029B82, r0
    add r4, r0
    rts
    mov.l @r15+, r14
.L_06029B66:
    mov r14, r0
    cmp/eq #0x22, r0
    bt .L_06029B7A
    cmp/eq #0x27, r0
    bt .L_06029B74
    bra .L_06029B7C
    nop
.L_06029B74:
    mov #0xA, r0
    rts
    mov.l @r15+, r14
.L_06029B7A:
    mov #0xB, r0
.L_06029B7C:
    rts
    mov.l @r15+, r14
.L_wpool_06029B80:
    .2byte 0x1770
.L_wpool_06029B82:
    .2byte 0x00D0
    .balign 4
.L_pool_06029B84:
    .4byte main_divide_unsigned
.L_pool_06029B88:
    .4byte COLOUR_RAM
.L_pool_06029B8C:
    .4byte CHARS_TEXT
.L_pool_06029B90:
    .4byte REC_DIGITS_MAP
.L_pool_06029B94:
    .4byte main_modulo_unsigned
