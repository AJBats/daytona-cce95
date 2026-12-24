/* FUN_0602D30C: CCE's 0602D30C-0602D377
 * Nothing in the program leads here. */
    .global FUN_0602D30C
FUN_0602D30C:
    mov.l @(0, r4), r0
    mov.l @(0, r5), r1
    sub r1, r0
    dmuls.l r0, r0
    mov.l @(4, r4), r0
    mov.l @(4, r5), r1
    sub r1, r0
    mov.l r0, @-r15
    mov.l r0, @-r15
    mac.l @r15+, @r15+
    mov.l @(8, r4), r0
    mov.l @(8, r5), r1
    sub r1, r0
    mov.l r0, @-r15
    mov.l r0, @-r15
    mac.l @r15+, @r15+
    sts mach, r0
    sts macl, r4
    bra .L_0602D334
    xtrct r0, r4
.L_0602D334:
    mov #0x1, r0
    shll16 r0
    cmp/pz r4
    bf .L_0602D36E
    tst r4, r4
    bt .L_0602D372
    mov #-0x1, r3
    shll8 r3
    cmp/gt r0, r4
    bt .L_0602D34C
    bra .L_0602D34E
    mov r0, r5
.L_0602D34C:
    mov r4, r5
.L_0602D34E:
    mov r5, r6
    mov.l r5, @(0, r3)
    mov r4, r0
    swap.w r0, r1
    exts.w r1, r1
    mov.l r1, @(16, r3)
    shll16 r0
    mov.l r0, @(20, r3)
    nop
    mov.l @(28, r3), r0
    add r0, r5
    shlr r5
    cmp/gt r5, r6
    bt .L_0602D34E
    rts
    mov r6, r0
.L_0602D36E:
    rts
    neg r0, r0
.L_0602D372:
    rts
    mov #0x0, r0
    nop
