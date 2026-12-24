/* link_step: CCE's 06029E70-06029F01
 * Once a tick in the select screens: takes in the other console's pads and sets link_state 3 when
 * it is gone. */
    .global link_step
link_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06029FF0, r11
    mov.l .L_pool_06029FF4, r12
    mov.l .L_pool_06029FE8, r3
    mov.b @r3, r0
    tst r0, r0
    bt/s .L_06029ED2
    mov #0x0, r13
    mov.l .L_pool_06029FF8, r14
    mov.w @r11, r2
    tst r2, r2
    bf .L_06029EB4
    bsr link_pads
    nop
    mov.l .L_pool_06029FEC, r3
    mov.b @r3, r0
    mov.l .L_pool_06029FFC, r1
    xor #0x1, r0
    mov r0, r2
    shll2 r0
    add r2, r0
    shll2 r0
    exts.b r0, r0
    mov.l @(r0, r1), r1
    cmp/eq r14, r1
    bf .L_06029EB8
    mov #0x3, r0
    mov.w r0, @r11
    bra .L_06029EB8
    mov.b r13, @r12
.L_06029EB4:
    mov.l .L_pool_0602A000, r2
    mov.w r14, @r2
.L_06029EB8:
    mov.l .L_pool_06029FEC, r1
    mov.b @r1, r3
    mov.l .L_pool_06029FFC, r0
    mov r3, r2
    shll2 r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    mov.l @(r0, r3), r2
    cmp/eq r14, r2
    bf .L_06029EF6
    bra .L_06029EF6
    mov.b r13, @r12
.L_06029ED2:
    mov.l .L_pool_0602A004, r1
    mov.b @r1, r2
    tst r2, r2
    bt .L_06029EE8
    mov.l .L_pool_06029FE0, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_06029EE8
    bsr link_pads
    nop
.L_06029EE8:
    mov.l .L_pool_0602A004, r0
    mov.b @(1, r0), r0
    cmp/eq #0x5, r0
    bf .L_06029EF6
    mov #0x3, r2
    mov.w r2, @r11
    mov.b r13, @r12
.L_06029EF6:
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
