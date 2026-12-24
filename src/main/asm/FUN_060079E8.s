/* FUN_060079E8: CCE's 060079E8-06007A07 */
    .global FUN_060079E8
FUN_060079E8:
    mov.l r14, @-r15
    extu.b r5, r0
    mov.l .L_DAT_06010AB8_06007AD8, r1
    mov #0x6, r2
    shll2 r0
    extu.b r6, r14
    mov.l @(r0, r1), r3
    add r3, r14
    mov.b @r14, r14
    extu.b r14, r3
    cmp/ge r2, r3
    bt .L_06007A02
    add r4, r14
.L_06007A02:
    mov r14, r4
    bra FUN_06007926
    mov.l @r15+, r14
