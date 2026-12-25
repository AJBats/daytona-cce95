/* FUN_0603A8E4: CCE's 0603A8E4-0603A947
 * Nothing in the program leads here. */
    .global FUN_0603A8E4
FUN_0603A8E4:
    mov.w .L_wpool_0603A928, r7
    mov #0x7, r6
    mov.l .L_pool_0603A92C, r2
    mov.l .L_pool_0603A930, r3
    mov.l .L_pool_0603A934, r4
    mov.w @r4, r4
    shll2 r4
    shll r4
    mov.l .L_pool_0603A938, r1
    mov.l r2, @(0, r1)
    mov.l r3, @(4, r1)
    mov.l r4, @(8, r1)
    mov.l r7, @(12, r1)
    mov.l r6, @(20, r1)
    mov.l r7, @(16, r1)
    mov.l .L_pool_0603A93C, r2
    mov.l .L_pool_0603A940, r3
    mov.l .L_pool_0603A944, r4
    mov.w @r4, r4
    mov.w .L_wpool_0603A92A, r0
    sub r0, r4
    tst r4, r4
    bt/s .L_0603A924
    shll2 r4
    shll r4
    mov.l .L_pool_0603A938, r1
    mov.l r2, @(0, r1)
    mov.l r3, @(4, r1)
    mov.l r4, @(8, r1)
    mov.l r7, @(12, r1)
    mov.l r6, @(20, r1)
    mov.l r7, @(16, r1)
.L_0603A924:
    rts
    nop
.L_wpool_0603A928:
    .2byte 0x0101
.L_wpool_0603A92A:
    .2byte 0x0C00
    .balign 4
.L_pool_0603A92C:
    .4byte COMMANDS
.L_pool_0603A930:
    .4byte VDP1_VRAM
.L_pool_0603A934:
    .4byte DAT_06057888 + 0x20000000
.L_pool_0603A938:
    .4byte SCU_D0R
.L_pool_0603A93C:
    .4byte COMMANDS_SLAVE
.L_pool_0603A940:
    .4byte VDP1_COMMANDS_SLAVE
.L_pool_0603A944:
    .4byte .L_06057C88 + 0x20000000
