/* unused_lap_character_index: CCE's 0602DBC6-0602DC0F
 * The place of character r4 in the picture draw_lap_character uses. */
    .global unused_lap_character_index
unused_lap_character_index:
    mov #0x30, r3
    mov.l r14, @-r15
    extu.b r4, r14
    cmp/ge r3, r14
    bf .L_0602DBDE
    mov #0x39, r1
    cmp/gt r1, r14
    bt .L_0602DBDE
    mov.w .L_wpool_0602DBFA, r0
    add r4, r0
    rts
    mov.l @r15+, r14
.L_0602DBDE:
    mov r14, r0
    cmp/eq #0x22, r0
    bt .L_0602DBF2
    cmp/eq #0x27, r0
    bt .L_0602DBEC
    bra .L_0602DBF4
    nop
.L_0602DBEC:
    mov #0xA, r0
    rts
    mov.l @r15+, r14
.L_0602DBF2:
    mov #0xB, r0
.L_0602DBF4:
    rts
    mov.l @r15+, r14
.L_wpool_0602DBF8:
    .2byte 0x1770
.L_wpool_0602DBFA:
    .2byte 0x00D0
    .balign 4
.L_pool_0602DBFC:
    .4byte main_divide_unsigned
.L_pool_0602DC00:
    .4byte 0x25F00000
.L_pool_0602DC04:
    .4byte 0x25E00000
.L_pool_0602DC08:
    .4byte 0x00000000
.L_pool_0602DC0C:
    .4byte main_modulo_unsigned
