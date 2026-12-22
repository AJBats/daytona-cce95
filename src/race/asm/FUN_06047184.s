/* FUN_06047184: CCE's 06047184-060471DB */
    .global FUN_06047184
FUN_06047184:
    sts.l pr, @-r15
    mov.w .L_wpool_060472C6, r10
    add r14, r10
    mov.w .L_wpool_060472C8, r11
    add r14, r11
    mov #0x0, r0
    mov.b r0, @(154, gbr)
.L_06047192:
    mov.b @(4, r10), r0
    mov #0xC, r1
    and r0, r1
    mov.b @(12, r10), r0
    and #0xC, r0
    shlr2 r0
    or r0, r1
    shll r1
    mova .L_pool_060471BC, r0
    mov.w @(r0, r1), r0
    bsrf r0
    nop
.L_base_060471BC:  /* the table below counts from here */
.L_060471AA:
    add #0x8, r10
    mov.b @(153, gbr), r0
    dt r0
    bf/s .L_06047192
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
    nop
    .balign 4
.L_pool_060471BC:
    .2byte FUN_060471DC - .L_base_060471BC
    .2byte FUN_060471F0 - .L_base_060471BC
    .2byte FUN_0604720C - .L_base_060471BC
    .2byte FUN_06047278 - .L_base_060471BC
    .2byte FUN_06047228 - .L_base_060471BC
    .2byte FUN_06047278 - .L_base_060471BC
    .2byte FUN_0604723A - .L_base_060471BC
    .2byte FUN_06047278 - .L_base_060471BC
    .2byte FUN_06047250 - .L_base_060471BC
    .2byte FUN_06047262 - .L_base_060471BC
    .2byte FUN_06047278 - .L_base_060471BC
    .2byte FUN_06047278 - .L_base_060471BC
    .2byte FUN_06047278 - .L_base_060471BC
    .2byte FUN_06047278 - .L_base_060471BC
    .2byte FUN_06047278 - .L_base_060471BC
    .2byte FUN_06047278 - .L_base_060471BC
