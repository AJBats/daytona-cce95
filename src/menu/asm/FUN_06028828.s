/* FUN_06028828: CCE's 06028828-06028847 */
    .global FUN_06028828
FUN_06028828:
    sts.l pr, @-r15
    extu.w r4, r4
    mov.l .L_pool_06028A9C, r3
    extu.b r7, r1
    mov.l .L_divide_long_06028AA0, r2
    shll r4
    or r3, r4
    jsr @r2
    extu.b r5, r0
    shll r0
    lds.l @r15+, pr
    mov r0, r5
    add r6, r5
    mov.w @r5, r1
    rts
    mov.w r1, @r4
