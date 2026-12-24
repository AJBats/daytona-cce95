/* start_slave_loop: CCE's 06007498-060074FF
 * Sets slave_loop as the slave's start, starts the slave, and waits for its sign (SLAV). */
    .global start_slave_loop
start_slave_loop:
    mov.l .L_pool_060074D8, r0
    ldc r0, sr
    sts.l pr, @-r15
    mov.l .L_pool_060074DC, r1
    mov #0x0, r0
    mov.w r0, @r1
    mov.l .L_pool_060074E0, r1
    mov #0x0, r0
    mov.w r0, @r1
    mov.l .L_pool_060074E4, r1
    mov #0x1, r0
    mov.b r0, @r1
    mov.l .L_pool_060074E8, r1
    mov.l .L_slave_loop_060074EC, r0
    mov.l r0, @r1
    mov.l .L_pool_060074F0, r1
    mov #0x0, r0
    mov.l r0, @r1
    mov.l .L_slave_on_060074F4, r0
    jsr @r0
    nop
    mov.l .L_pool_060074F0, r1
    mov.l .L_pool_060074F8, r2
.L_060074C6:
    mov.l @r1, r0
    cmp/eq r0, r2
    bf .L_060074C6
    mov.l .L_pool_060074FC, r0
    mov.l r0, @r1
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_pool_060074D8:
    .4byte 0x000000F0
.L_pool_060074DC:
    .4byte 0xFFFFFEE2
.L_pool_060074E0:
    .4byte 0xFFFFFE60
.L_pool_060074E4:
    .4byte 0xFFFFFE10
.L_pool_060074E8:
    .4byte 0x06000250
.L_slave_loop_060074EC:
    .4byte slave_loop
.L_pool_060074F0:
    .4byte 0x26005100
.L_slave_on_060074F4:
    .4byte slave_on
.L_pool_060074F8:
    .4byte 0x534C4156
.L_pool_060074FC:
    .4byte 0x00000000
