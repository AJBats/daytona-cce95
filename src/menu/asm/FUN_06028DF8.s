/* FUN_06028DF8: CCE's 06028DF8-06028E2D */
    .global FUN_06028DF8
FUN_06028DF8:
    mov.l .L_pool_06028E6C, r3
    mov #0x1, r1
    mov.l .L_pool_06028E70, r2
    mov #0x3F, r6
    mov r4, r7
    shlr8 r7
    shlr2 r7
    shlr2 r7
    shlr r7
    and r6, r7
    shlr8 r5
    shlr2 r5
    shlr2 r5
    shlr r5
    and r6, r5
    shll8 r5
    mov r5, r6
    or r7, r6
    mov.w r6, @r3
    shlr16 r4
    mov.w r6, @r2
    add #-0x4, r3
    shlr2 r4
    shlr r4
    and r1, r4
    rts
    mov.w r4, @r3
