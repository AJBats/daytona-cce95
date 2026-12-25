/* FUN_0602DD16: CCE's 0602DD16-0602DD7B
 * Nothing in the program leads here. */
    .global FUN_0602DD16
FUN_0602DD16:
    mov r5, r0
    sts.l pr, @-r15
    add #-0xC, r15
    mov.b r4, @r15
    mov.b r0, @(4, r15)
    mov r6, r0
    mov.b r0, @(8, r15)
    mov.b @r15, r4
    bsr letter_index
    nop
    extu.b r0, r0
    mov #0xA, r2
    cmp/ge r2, r0
    bt .L_0602DD74
    mov #0x7, r2
    mov.l .L_pool_0602DEC4, r1
    mov #0x18, r0
    mov.l .L_pool_0602DEC8, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov #0x4, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov #0x18, r0
    mov.l .L_pool_0602DECC, r2
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l r2, @-r15
    mov #0x1C, r0
    mov.b @(r0, r15), r4
    bsr letter_index
    nop
    extu.b r0, r0
    mov.l .L_pool_0602DED0, r4
    mov #0x0, r5
    mov r0, r3
    shll2 r0
    shll r0
    sub r3, r0
    mov r0, r6
    bsr put_box
    mov #0x4, r7
    add #0x1C, r15
.L_0602DD74:
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
