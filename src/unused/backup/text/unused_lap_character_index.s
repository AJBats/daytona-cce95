/* unused_lap_character_index: CCE's 0602CAA6-0602CAEF
 * The place of character r4 in the picture draw_lap_character uses. */
    .global unused_lap_character_index
unused_lap_character_index:
    mov #0x30, r3
    mov.l r14, @-r15
    extu.b r4, r14
    cmp/ge r3, r14
    bf .L_0602CABE
    mov #0x39, r1
    cmp/gt r1, r14
    bt .L_0602CABE
    mov.w .L_wpool_0602CADA, r0
    add r4, r0
    rts
    mov.l @r15+, r14
.L_0602CABE:
    mov r14, r0
    cmp/eq #0x22, r0
    bt .L_0602CAD2
    cmp/eq #0x27, r0
    bt .L_0602CACC
    bra .L_0602CAD4
    nop
.L_0602CACC:
    mov #0xA, r0
    rts
    mov.l @r15+, r14
.L_0602CAD2:
    mov #0xB, r0
.L_0602CAD4:
    rts
    mov.l @r15+, r14
.L_wpool_0602CAD8:
    .2byte 0x1770
.L_wpool_0602CADA:
    .2byte 0x00D0
    .balign 4
.L_pool_0602CADC:
    .4byte main_divide_unsigned
.L_pool_0602CAE0:
    .4byte COLOUR_RAM
.L_pool_0602CAE4:
    .4byte CHARS_TEXT
.L_pool_0602CAE8:
    .4byte 0x00000000
.L_pool_0602CAEC:
    .4byte main_modulo_unsigned
