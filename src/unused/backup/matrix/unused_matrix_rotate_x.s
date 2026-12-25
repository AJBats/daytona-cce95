/* unused_matrix_rotate_x: CCE's 0602D366-0602D3BF
 * Turns the matrix at r4 about x by r5, 65536 to the turn. */
    .global unused_matrix_rotate_x
unused_matrix_rotate_x:
    mov r0, r5
.L_0602D368:
    mov.l .L_pool_0602D3D0, r0
    add #0x8, r5
    and r0, r5
    tst r5, r5
    bt .L_0602D3BC
    mov.l .L_sine_table_0602D3D4, r0
    shlr2 r5
    add r5, r0
    mov.w @r0+, r5
    mov.w @r0+, r6
    shll2 r5
    shll2 r6
.L_0602D380:
    neg r5, r0
    mov.l r6, @-r15
    mov.l r5, @-r15
    mov.l r0, @-r15
    mov.l r6, @-r15
    mov #0x3, r3
.L_0602D38C:
    clrmac
    mov r4, r5
    mov r15, r6
    add #0x4, r5
    mac.l @r6+, @r5+
    mac.l @r6+, @r5+
    add #-0x8, r5
    sts mach, r0
    sts macl, r1
    clrmac
    mac.l @r6+, @r5+
    xtrct r0, r1
    mov.l r1, @(4, r4)
    mac.l @r6+, @r5+
    dt r3
    sts mach, r0
    sts macl, r2
    xtrct r0, r2
    mov.l r2, @(8, r4)
    bf/s .L_0602D38C
    add #0x10, r4
    add #0x10, r15
    rts
    add #-0x30, r4
.L_0602D3BC:
    rts
    nop
