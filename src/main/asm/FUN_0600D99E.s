/* FUN_0600D99E: CCE's 0600D99E-0600D9DB */
    .global FUN_0600D99E
FUN_0600D99E:
    tst r4, r4
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r6, r13
    bt/s .L_0600D9D6
    mov r4, r14
    mov #0x0, r4
    mov.l @(8, r15), r6
    shll2 r5
    shlr2 r6
    cmp/pl r6
    bf/s .L_0600D9C6
    shll2 r7
.L_0600D9B8:
    mov.l @r13, r2
    add #0x1, r4
    mov.l r2, @r14
    cmp/ge r6, r4
    add r5, r14
    bf/s .L_0600D9B8
    add r7, r13
.L_0600D9C6:
    mov r13, r6
    mov.l @(8, r15), r0
    mov r14, r5
    mov.l @r15+, r13
    and #0x3, r0
    mov r0, r4
    bra FUN_0600DB70
    mov.l @r15+, r14
.L_0600D9D6:
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
