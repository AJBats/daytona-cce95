/* matrix_rotate_y: CCE's 06033176-060331CD
 * Turns the matrix at r4 about y by r5, 65536 to the turn. */
    .global matrix_rotate_y
matrix_rotate_y:
    mov r0, r5
FUN_06033178:
    mov.l .L_pool_060331DC, r0
    add #0x8, r5
    and r0, r5
    tst r5, r5
    bt .L_06033154
    mov.l .L_sine_table_060331E0, r0
    shlr2 r5
    add r5, r0
    mov.w @r0+, r5
    mov.w @r0+, r6
    shll2 r5
    shll2 r6
.L_06033190:
    neg r5, r0
    mov.l r6, @-r15
    mov.l r0, @-r15
    mov.l r5, @-r15
    mov.l r6, @-r15
    mov #0x3, r3
.L_0603319C:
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
    bf/s .L_0603319C
    add #0x10, r4
    add #0x10, r15
    rts
    add #-0x30, r4
    .balign 4
.L_pool_060331DC:
    .4byte 0x0000FFF0
.L_sine_table_060331E0:
    .4byte sine_table
