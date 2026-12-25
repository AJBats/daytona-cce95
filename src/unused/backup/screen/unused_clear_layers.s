/* unused_clear_layers: CCE's 0602C3EC-0602C423
 * Clears the maps of all four layers. */
    .global unused_clear_layers
unused_clear_layers:
    mov.l r13, @-r15
    mov.w .L_wpool_0602C512, r4
    mov.l .L_pool_0602C514, r6
    mov.l .L_pool_0602C518, r13
    mov.l .L_pool_0602C51C, r7
    mov.l .L_pool_0602C520, r1
    mov.w .L_wpool_0602C512, r5
.L_0602C3FA:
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
    bf/s .L_0602C3FA
    add #0x2, r1
    rts
    mov.l @r15+, r13
