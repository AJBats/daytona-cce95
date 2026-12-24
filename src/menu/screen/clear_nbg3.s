/* clear_nbg3: CCE's 06028F34-06028F8B
 * Fills NBG3's maps with the character at 25E10000. */
    .global clear_nbg3
clear_nbg3:
    sts.l pr, @-r15
    mov.l .L_pool_06028F80, r5
    mov.l .L_pool_06028F84, r4
    bsr fill_map_char
    mov #0x10, r6
    mov #0x10, r6
    mov.l .L_pool_06028F80, r5
    mov.l .L_pool_06028F88, r4
    bra fill_map_char
    lds.l @r15+, pr
.L_wpool_06028F48:
    .2byte 0x07FF
    .2byte 0xFFFF
    .balign 4
.L_pool_06028F4C:
    .4byte 0x25F80048
.L_pool_06028F50:
    .4byte 0x25F8004A
.L_pool_06028F54:
    .4byte 0x25F8004C
.L_pool_06028F58:
    .4byte 0x25F8004E
.L_pool_06028F5C:
    .4byte 0x25F80070
.L_pool_06028F60:
    .4byte 0x25F80074
.L_pool_06028F64:
    .4byte 0x25F80080
.L_pool_06028F68:
    .4byte 0x25F80090
.L_pool_06028F6C:
    .4byte 0x25F80092
.L_pool_06028F70:
    .4byte 0x25F80094
.L_pool_06028F74:
    .4byte 0x25F80096
.L_pool_06028F78:
    .4byte 0x25E60000
.L_pool_06028F7C:
    .4byte 0x25E62000
.L_pool_06028F80:
    .4byte 0x25E10000
.L_pool_06028F84:
    .4byte 0x25E68000
.L_pool_06028F88:
    .4byte 0x25E6A000
