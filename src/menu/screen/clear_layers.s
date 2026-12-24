/* clear_layers: CCE's 06029494-060294CB
 * Clears the maps of all four layers. */
    .global clear_layers
clear_layers:
    mov.l r13, @-r15
    mov.w .L_wpool_060295BA, r4
    mov.l .L_pool_060295BC, r6
    mov.l .L_pool_060295C0, r13
    mov.l .L_pool_060295C4, r7
    mov.l .L_pool_060295C8, r1
    mov.w .L_wpool_060295BA, r5
.L_060294A2:
    add #-0x2, r5
    mov.w r4, @r6
    tst r5, r5
    mov.w r4, @r13
    add #0x2, r6
    mov.w r4, @r7
    add #0x2, r13
    mov.w r4, @r1
    add #0x2, r7
    mov.w r4, @r6
    add #0x2, r1
    mov.w r4, @r13
    add #0x2, r6
    mov.w r4, @r7
    add #0x2, r13
    mov.w r4, @r1
    add #0x2, r7
    bf/s .L_060294A2
    add #0x2, r1
    rts
    mov.l @r15+, r13
