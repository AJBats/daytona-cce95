/* load_system_save: CCE's 06034D3A-06034D89
 * read_system_save until the sum is right, three tries. 0 if it worked. */
    .global load_system_save
load_system_save:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x0, r13
    mov.l r12, @-r15
    mov r13, r14
    mov.l r11, @-r15
    mov #0x1, r12
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_save_sum_right_06034DEC, r10
    mov.l .L_read_system_save_06034DF0, r11
.L_06034D50:
    jsr @r11
    nop
    mov r0, r4
    extu.b r4, r3
    tst r3, r3
    bf .L_06034D6C
    jsr @r10
    nop
    tst r0, r0
    bt/s .L_06034D6A
    add #0x1, r14
    bra .L_06034D6C
    mov r13, r4
.L_06034D6A:
    mov r12, r4
.L_06034D6C:
    extu.b r4, r2
    tst r2, r2
    bt .L_06034D7A
    extu.b r14, r3
    mov #0x3, r2
    cmp/ge r2, r3
    bf .L_06034D50
.L_06034D7A:
    mov r4, r0
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
