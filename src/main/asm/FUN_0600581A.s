/* FUN_0600581A: CCE's 0600581A-0600584B */
    .global FUN_0600581A
FUN_0600581A:
    mov #0x1, r7
    mov.l .L_DAT_06011FA8_060058A8, r5
    mov.l r13, @-r15
    add #-0x4, r15
    mov r5, r6
    mov.l r5, @r15
    mov r5, r1
    add #0x10, r1
    cmp/hs r1, r5
    bt/s .L_06005844
    mov #0x0, r13
.L_06005830:
    mov.l @r5, r0
    tst r0, r0
    bf .L_0600583C
    mov.l r4, @r6
    bra .L_06005844
    mov r13, r7
.L_0600583C:
    add #0x4, r5
    cmp/hs r1, r5
    bf/s .L_06005830
    add #0x4, r6
.L_06005844:
    mov r7, r0
    add #0x4, r15
    rts
    mov.l @r15+, r13
