/* FUN_0602AAE4: CCE's 0602AAE4-0602AAE7
 * Nothing in the program leads here. */
    .global FUN_0602AAE4
FUN_0602AAE4:
    mov r4, r0
    mov.l r0, @(0, gbr)
/* unused_set_lens_ratio: CCE's 0602AAE8-0602AB07
 * Divides the context's lens by its height, with the CPU's divider, for the test of what the camera
 * sees. What it is for is a guess. */
    .global unused_set_lens_ratio
unused_set_lens_ratio:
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
.L_DAT_06057800_0602AB00:
    .4byte DAT_06057800
.L_DAT_06057C00_0602AB04:
    .4byte DAT_06057C00
