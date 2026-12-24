/* FUN_060101B4: CCE's 060101B4-060101D3 */
    .global FUN_060101B4
FUN_060101B4:
    mov.l .L_DAT_060136F4_060101E0, r0
    add #-0x8, r15
    mov.l .L_pool_060101E4, r2
    mov r4, r3
    mov.l .L_DAT_06011B84_060101E8, r1
    shll2 r3
    mov.l r4, @r15
    mov.l r3, @(4, r15)
    mov.l r5, @(r0, r3)
    mov.l @r2, r3
    mov.l @(4, r15), r5
    add r1, r5
    mov.l @r5, r5
    mov.l @r15, r4
    jmp @r3
    add #0x8, r15
