/* unused_matrix_rotate_y: CCE's 0602A49A-0602A4F1
 * Turns the matrix at r4 about y by r5, 65536 to the turn. */
    .global unused_matrix_rotate_y
unused_matrix_rotate_y:
    mov r0, r5
.L_0602A49C:
    mov.l .L_pool_0602A500, r0
    add #0x8, r5
    and r0, r5
    tst r5, r5
    bt .L_0602A478
    mov.l .L_sine_table_0602A504, r0
    shlr2 r5
    add r5, r0
    mov.w @r0+, r5
    mov.w @r0+, r6
    shll2 r5
    shll2 r6
.L_0602A4B4:
    neg r5, r0
    mov.l r6, @-r15
    mov.l r0, @-r15
    mov.l r5, @-r15
    mov.l r6, @-r15
    mov #0x3, r3
.L_0602A4C0:
    clrmac
    mov r4, r5
    mov r15, r6
    mac.l @r6+, @r5+
    add #0x4, r5
    mac.l @r6+, @r5+
    add #-0xC, r5
    sts mach, r0
    sts macl, r1
    clrmac
    mac.l @r6+, @r5+
    xtrct r0, r1
    mov.l r1, @(0, r4)
    add #0x4, r5
    mac.l @r6+, @r5+
    sts mach, r0
    sts macl, r2
    xtrct r0, r2
    mov.l r2, @(8, r4)
    dt r3
    bf/s .L_0602A4C0
    add #0x10, r4
    add #0x10, r15
    rts
    add #-0x30, r4
