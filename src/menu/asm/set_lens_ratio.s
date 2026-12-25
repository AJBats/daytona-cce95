/* FUN_06038468: CCE's 06038468-0603846B
 * The same code as the name program's set_lens_ratio.
 * Nothing in the program leads here. */
    .global FUN_06038468
FUN_06038468:
    mov r4, r0
    mov.l r0, @(0, gbr)
/* set_lens_ratio: CCE's 0603846C-0603848B
 * Nothing in the program leads here. */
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
.L_DAT_06057800_06038484:
    .4byte DAT_06057800
.L_FUN_06057C00_06038488:
    .4byte FUN_06057C00
