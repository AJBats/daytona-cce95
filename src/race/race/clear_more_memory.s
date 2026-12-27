/* clear_more_memory: CCE's 06029A60-06029A77
 * Clears all the race's variables. */
    .global clear_more_memory
clear_more_memory:
    mov.l .L_pool_06029A74, r1
    mov.l .L_pool_06029A70, r2
    mov #0x0, r0
.L_06029A66:
    dt r2
    bf/s .L_06029A66
    mov.b r0, @-r1
    bra clear_far_and_models
    nop
    .balign 4
.L_pool_06029A70:
    .4byte race_ram_end - race_ram
.L_pool_06029A74:
    .4byte race_ram_end
