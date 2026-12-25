/* FUN_060337C0: CCE's 060337C0-060337C3
 * Nothing in the program leads here. */
    .global FUN_060337C0
FUN_060337C0:
    mov r4, r0
    mov.l r0, @(0, gbr)
/* set_lens_ratio: CCE's 060337C4-060337E3
 * Divides the context's lens by its height, with the CPU's divider, for the test of what the camera
 * sees. What it is for is a guess. */
    .global set_lens_ratio
set_lens_ratio:
    mov #-0x1, r1
    shll8 r1
    mov.l @(0, gbr), r0
    mov.l r0, @(0, r1)
    mov.w @(140, gbr), r0
    mov.l r0, @(16, r1)
    mov #0x0, r0
    mov.l r0, @(20, r1)
    mov.l @(28, r1), r0
    rts
    mov.l r0, @(12, gbr)
    .2byte 0x0000
    .balign 4
.L_pool_060337DC:
    .4byte RENDER_MASTER
.L_pool_060337E0:
    .4byte RENDER_SLAVE
