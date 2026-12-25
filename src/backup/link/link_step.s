/* link_step: CCE's 06034F88-06035019
 * Once a tick in the select screens: takes in the other console's pads and sets link_state 3 when
 * it is gone. */
    .global link_step
link_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06035108, r11
    mov.l .L_pool_0603510C, r12
    mov.l .L_pool_06035100, r3
    mov.b @r3, r0
    tst r0, r0
    bt/s .L_06034FEA
    mov #0x0, r13
    mov.l .L_pool_06035110, r14
    mov.w @r11, r2
    tst r2, r2
    bf .L_06034FCC
    bsr link_pads
    nop
    mov.l .L_pool_06035104, r3
    mov.b @r3, r0
    mov.l .L_pool_06035114, r1
    xor #0x1, r0
    mov r0, r2
    shll2 r0
    add r2, r0
    shll2 r0
    exts.b r0, r0
    mov.l @(r0, r1), r1
    cmp/eq r14, r1
    bf .L_06034FD0
    mov #0x3, r0
    mov.w r0, @r11
    bra .L_06034FD0
    mov.b r13, @r12
.L_06034FCC:
    mov.l .L_pool_06035118, r2
    mov.w r14, @r2
.L_06034FD0:
    mov.l .L_pool_06035104, r1
    mov.b @r1, r3
    mov.l .L_pool_06035114, r0
    mov r3, r2
    shll2 r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    mov.l @(r0, r3), r2
    cmp/eq r14, r2
    bf .L_0603500E
    bra .L_0603500E
    mov.b r13, @r12
.L_06034FEA:
    mov.l .L_pool_0603511C, r1
    mov.b @r1, r2
    tst r2, r2
    bt .L_06035000
    mov.l .L_link_checks_on_060350F8, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_06035000
    bsr link_pads
    nop
.L_06035000:
    mov.l .L_pool_0603511C, r0
    mov.b @(1, r0), r0
    cmp/eq #0x5, r0
    bf .L_0603500E
    mov #0x3, r2
    mov.w r2, @r11
    mov.b r13, @r12
.L_0603500E:
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
