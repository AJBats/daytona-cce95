/* FUN_0603978C: CCE's 0603978C-060397BF
 * Nothing in the program leads here. */
    .global FUN_0603978C
FUN_0603978C:
    lds.l @r15+, pr
    rts
    nop
    nop
.L_06039794:
    mov.b @(4, r7), r0
    and #0xF9, r0
    or #0x8, r0
    mov.b r0, @(4, r7)
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    mov.l @(0, r10), r0
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l @(0, r13), r3
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    lds.l @r15+, pr
    rts
    mov.l r3, @(24, r7)
.L_060397B4:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
.L_wpool_060397BC:
    .2byte 0x1005
.L_wpool_060397BE:
    .2byte 0x04C0
