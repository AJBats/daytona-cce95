/* FUN_06036666: CCE's 06036666-0603668B
 * Nothing in the program leads here. */
    .global FUN_06036666
FUN_06036666:
    mov #0x1, r4
    mov.l .L_pool_0603678C, r5
.L_0603666A:
    mov.b @r5, r2
    extu.b r2, r2
    and r4, r2
    cmp/eq r4, r2
    bt .L_0603666A
    mov.b r4, @r5
    mov #0x1A, r2
    mov.l .L_pool_06036790, r3
    mov.b r2, @r3
.L_0603667C:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_0603667C
    mov.l .L_DAT_06041880_06036794, r5
    mov.l .L_FUN_06057BA2_06036798, r3
    jmp @r3
    mov #0x0, r4
