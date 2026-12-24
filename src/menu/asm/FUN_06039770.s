/* FUN_06039770: CCE's 06039770-0603978B
 * Nothing in the program leads here. */
    .global FUN_06039770
FUN_06039770:
    mov #-0x1, r0
    mov.w r0, @(6, r7)
    mov.w .L_wpool_060397BC, r0
    mov.w r0, @(0, r7)
    mov.w .L_wpool_060397BE, r0
    mov.w r0, @(4, r7)
.L_0603977C:
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    mov.l @(0, r10), r1
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    mov.l @(0, r13), r4
    bra .L_0603A328
    lds.l @r15+, pr
