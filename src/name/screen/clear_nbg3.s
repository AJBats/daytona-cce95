/* clear_nbg3: CCE's 0602CD0C-0602CD63
 * Fills NBG3's maps with the character at 25E10000. */
    .global clear_nbg3
clear_nbg3:
    sts.l pr, @-r15
    mov.l .L_pool_0602CD58, r5
    mov.l .L_pool_0602CD5C, r4
    bsr fill_map_char
    mov #0x10, r6
    mov #0x10, r6
    mov.l .L_pool_0602CD58, r5
    mov.l .L_pool_0602CD60, r4
    bra fill_map_char
    lds.l @r15+, pr
.L_wpool_0602CD20:
    .2byte 0x07FF
    .2byte 0xFFFF
    .balign 4
.L_pool_0602CD24:
    .4byte 0x25F80048
.L_pool_0602CD28:
    .4byte 0x25F8004A
.L_pool_0602CD2C:
    .4byte 0x25F8004C
.L_pool_0602CD30:
    .4byte 0x25F8004E
.L_pool_0602CD34:
    .4byte 0x25F80070
.L_pool_0602CD38:
    .4byte 0x25F80074
.L_pool_0602CD3C:
    .4byte 0x25F80080
.L_pool_0602CD40:
    .4byte 0x25F80090
.L_pool_0602CD44:
    .4byte 0x25F80092
.L_pool_0602CD48:
    .4byte 0x25F80094
.L_pool_0602CD4C:
    .4byte 0x25F80096
.L_pool_0602CD50:
    .4byte 0x25E60000
.L_pool_0602CD54:
    .4byte 0x25E62000
.L_pool_0602CD58:
    .4byte 0x25E10000
.L_pool_0602CD5C:
    .4byte 0x25E68000
.L_pool_0602CD60:
    .4byte 0x25E6A000
