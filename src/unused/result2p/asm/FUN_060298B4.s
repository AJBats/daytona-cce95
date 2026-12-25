/* FUN_060298B4: CCE's 060298B4-0602998F
 * Nothing in the program leads here. */
    .global FUN_060298B4
FUN_060298B4:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0xA, r11
    mov.l r9, @-r15
    mov #0x0, r10
    mov.l r8, @-r15
    mov r10, r12
    sts.l pr, @-r15
    mov #0x4, r8
    add #-0xC, r15
    mov r15, r13
    add #0x7, r13
    mov r13, r14
    mov.l r13, @r15
.L_060298D6:
    extu.w r4, r0
    mov.l .L_pool_06029A6C, r3
    jsr @r3
    mov r12, r1
    mov #0xF, r9
    and r0, r9
    extu.w r9, r2
    cmp/ge r11, r2
    bt/s .L_060298F0
    add #0x1, r10
    add #0x30, r9
    bra .L_060298F4
    mov.b r9, @r14
.L_060298F0:
    add #0x37, r9
    mov.b r9, @r13
.L_060298F4:
    mov.l .L_pool_06029A6C, r3
    add #-0x1, r13
    add #-0x1, r14
    add #0x4, r12
    extu.w r4, r0
    jsr @r3
    mov r12, r1
    mov #0xF, r9
    and r0, r9
    extu.w r9, r2
    cmp/ge r11, r2
    bt/s .L_06029914
    add #0x1, r10
    add #0x30, r9
    bra .L_06029918
    mov.b r9, @r14
.L_06029914:
    add #0x37, r9
    mov.b r9, @r13
.L_06029918:
    mov.l .L_pool_06029A6C, r3
    add #-0x1, r13
    add #-0x1, r14
    add #0x4, r12
    extu.w r4, r0
    jsr @r3
    mov r12, r1
    mov #0xF, r9
    and r0, r9
    extu.w r9, r2
    cmp/ge r11, r2
    bt/s .L_06029938
    add #0x1, r10
    add #0x30, r9
    bra .L_0602993C
    mov.b r9, @r14
.L_06029938:
    add #0x37, r9
    mov.b r9, @r13
.L_0602993C:
    mov.l .L_pool_06029A6C, r3
    add #-0x1, r13
    add #-0x1, r14
    add #0x4, r12
    extu.w r4, r0
    jsr @r3
    mov r12, r1
    mov #0xF, r9
    and r0, r9
    extu.w r9, r2
    cmp/ge r11, r2
    bt/s .L_0602995C
    add #0x1, r10
    add #0x30, r9
    bra .L_06029960
    mov.b r9, @r14
.L_0602995C:
    add #0x37, r9
    mov.b r9, @r13
.L_06029960:
    add #-0x1, r13
    add #-0x1, r14
    extu.w r10, r3
    cmp/ge r8, r3
    bf/s .L_060298D6
    add #0x4, r12
    mov #0x0, r0
    mov.b r0, @(8, r15)
    mov.l @(44, r15), r3
    mov.l r3, @-r15
    mov r15, r4
    add #0x8, r4
    bsr draw_text
    nop
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
