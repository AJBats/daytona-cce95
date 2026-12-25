/* slave_loop: CCE's 06007430-06007497
 * What the slave CPU runs: waits for a routine in 06005100, calls it, clears the place. */
    .global slave_loop
slave_loop:
    sts.l pr, @-r15
    mov.l .L_pool_0600747C, r0
    mov.l .L_pool_06007480, r1
    mov.l r0, @r1
.L_06007438:
    mov.l @r1, r0
    tst r0, r0
    bf .L_06007438
    lds.l @r15+, pr
    mov.l .L_pool_06007484, r1
    mov #0x0, r0
    mov.w r0, @r1
    mov.l .L_pool_06007488, r1
    mov #0x0, r0
    mov.w r0, @r1
    mov.l .L_pool_0600748C, r1
    mov #0x1, r0
    mov.b r0, @r1
.L_06007452:
    mov.l .L_pool_0600748C, r1
.L_06007454:
    mov.b @(1, r1), r0
    tst #0x80, r0
    bt .L_06007454
    mov #0x0, r0
    mov.b r0, @(1, r1)
    mov.l .L_pool_06007490, r1
    mov.l r0, @r1
    mov.l r0, @(4, r1)
    mov.l .L_pool_06007494, r1
    mov.l @(0, r1), r0
    sts.l pr, @-r15
    jsr @r0
    nop
    lds.l @r15+, pr
    mov.l .L_pool_06007480, r1
    mov #0x0, r0
    mov.l r0, @(0, r1)
    bra .L_06007452
    nop
    .2byte 0x0000
    .balign 4
.L_pool_0600747C:
    .4byte 0x534C4156
.L_pool_06007480:
    .4byte SLAVE_ROUTINE_THROUGH
.L_pool_06007484:
    .4byte SH2_IPRA
.L_pool_06007488:
    .4byte SH2_IPRB
.L_pool_0600748C:
    .4byte SH2_TIER
.L_pool_06007490:
    .4byte 0x46005100
.L_pool_06007494:
    .4byte SLAVE_ROUTINE
