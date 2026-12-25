/* link_step: CCE's 0603735C-060373ED
 * Once a tick in the select screens: takes in the other console's pads and sets link_state 3 when
 * it is gone. */
    .global link_step
link_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_060374DC, r11
    mov.l .L_pool_060374E0, r12
    mov.l .L_pool_060374D4, r3
    mov.b @r3, r0
    tst r0, r0
    bt/s .L_060373BE
    mov #0x0, r13
    mov.l .L_pool_060374E4, r14
    mov.w @r11, r2
    tst r2, r2
    bf .L_060373A0
    bsr link_pads
    nop
    mov.l .L_pool_060374D8, r3
    mov.b @r3, r0
    mov.l .L_pool_060374E8, r1
    xor #0x1, r0
    mov r0, r2
    shll2 r0
    add r2, r0
    shll2 r0
    exts.b r0, r0
    mov.l @(r0, r1), r1
    cmp/eq r14, r1
    bf .L_060373A4
    mov #0x3, r0
    mov.w r0, @r11
    bra .L_060373A4
    mov.b r13, @r12
.L_060373A0:
    mov.l .L_pool_060374EC, r2
    mov.w r14, @r2
.L_060373A4:
    mov.l .L_pool_060374D8, r1
    mov.b @r1, r3
    mov.l .L_pool_060374E8, r0
    mov r3, r2
    shll2 r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    mov.l @(r0, r3), r2
    cmp/eq r14, r2
    bf .L_060373E2
    bra .L_060373E2
    mov.b r13, @r12
.L_060373BE:
    mov.l .L_pool_060374F0, r1
    mov.b @r1, r2
    tst r2, r2
    bt .L_060373D4
    mov.l .L_link_checks_on_060374CC, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_060373D4
    bsr link_pads
    nop
.L_060373D4:
    mov.l .L_pool_060374F0, r0
    mov.b @(1, r0), r0
    cmp/eq #0x5, r0
    bf .L_060373E2
    mov #0x3, r2
    mov.w r2, @r11
    mov.b r13, @r12
.L_060373E2:
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
