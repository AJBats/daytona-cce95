/* set_window: CCE's 06029B2C-06029B4D
 * Sets window 0: left r4, top r5, right r6, bottom r7. */
    .global set_window
set_window:
    exts.w r4, r3
    cmp/pz r3
    bt/s .L_06029B36
    exts.w r5, r3
    mov #0x0, r4
.L_06029B36:
    cmp/pz r3
    bt .L_06029B3C
    mov #0x0, r5
.L_06029B3C:
    mov.l .L_pool_06029C34, r3
    mov.w r4, @r3
    mov.l .L_pool_06029C38, r2
    add #0x6, r3
    mov.l .L_pool_06029C3C, r1
    mov.w r5, @r2
    mov.w r6, @r1
    rts
    mov.w r7, @r3
