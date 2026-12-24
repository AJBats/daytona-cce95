/* unused_clear_nbg3: CCE's 0602BBEC-0602BC43
 * Fills NBG3's maps with the character at 25E10000. */
    .global unused_clear_nbg3
unused_clear_nbg3:
    sts.l pr, @-r15
    mov.l .L_pool_0602BC38, r5
    mov.l .L_pool_0602BC3C, r4
    bsr fill_map_char
    mov #0x10, r6
    mov #0x10, r6
    mov.l .L_pool_0602BC38, r5
    mov.l .L_pool_0602BC40, r4
    bra fill_map_char
    lds.l @r15+, pr
.L_wpool_0602BC00:
    .2byte 0x07FF
    .2byte 0xFFFF
    .balign 4
.L_pool_0602BC04:
    .4byte 0x25F80048
.L_pool_0602BC08:
    .4byte 0x25F8004A
.L_pool_0602BC0C:
    .4byte 0x25F8004C
.L_pool_0602BC10:
    .4byte 0x25F8004E
.L_pool_0602BC14:
    .4byte 0x25F80070
.L_pool_0602BC18:
    .4byte 0x25F80074
.L_pool_0602BC1C:
    .4byte 0x25F80080
.L_pool_0602BC20:
    .4byte 0x25F80090
.L_pool_0602BC24:
    .4byte 0x25F80092
.L_pool_0602BC28:
    .4byte 0x25F80094
.L_pool_0602BC2C:
    .4byte 0x25F80096
.L_pool_0602BC30:
    .4byte 0x25E60000
.L_pool_0602BC34:
    .4byte 0x25E62000
.L_pool_0602BC38:
    .4byte 0x25E10000
.L_pool_0602BC3C:
    .4byte 0x25E68000
.L_pool_0602BC40:
    .4byte 0x25E6A000
