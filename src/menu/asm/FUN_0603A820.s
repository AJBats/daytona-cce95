/* FUN_0603A820: CCE's 0603A820-0603A833
 * Nothing in the program leads here. */
    .global FUN_0603A820
FUN_0603A820:
    mov.w .L_wpool_0603A82C, r0
    mov.w r0, @(0, r4)
    mov.l .L_pool_0603A830, r0
    mov.l r0, @(20, r4)
    rts
    add #0x20, r4
.L_wpool_0603A82C:
    .2byte 0x0009
    .2byte 0x0000
    .balign 4
.L_pool_0603A830:
    .4byte 0x015F00FF
