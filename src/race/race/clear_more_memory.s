/* clear_more_memory: CCE's 06029A60-06029A77
 * Clears 0x5450 bytes below 06056A58. */
    .global clear_more_memory
clear_more_memory:
    mov.l .L_pool_06029A74, r1
    mov.l .L_pool_06029A70, r2
    mov #0x0, r0
.L_06029A66:
    dt r2
    bf/s .L_06029A66
    mov.b r0, @-r1
    rts
    nop
    .balign 4
.L_pool_06029A70:
    .4byte 0x00005450
.L_pool_06029A74:
    .4byte 0x06056A58
