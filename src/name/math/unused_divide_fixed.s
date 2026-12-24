/* unused_divide_fixed: CCE's 060361C8-060361E3
 * r0 = r4 / r5, 16.16. */
    .global unused_divide_fixed
unused_divide_fixed:
    mov.w .L_wpool_060361DC, r2
    mov r4, r3
    mov.l r5, @(0, r2)
    shlr16 r3
    exts.w r3, r3
    mov.l r3, @(16, r2)
    shll16 r4
    mov.l r4, @(20, r2)
    rts
    mov.l @(28, r2), r0
.L_wpool_060361DC:
    .2byte 0xFF00
    .2byte 0x0009
    .balign 4
.L_pool_060361E0:
    .4byte 0xFFFFFF00
