/* unused_store_corners: CCE's 060389DC-06038A3B
 * Copies a polygon's screen corners into its VDP1 command, in the order its kind (quad, or a
 * triangle with a given corner doubled) needs. */
    .global unused_store_corners
unused_store_corners:
    and #0xE, r0
    mov r0, r1
    mova DAT_06038A30, r0
    mov.w @(r0, r1), r0
    braf r0
    mov.l @(0, r10), r0
.L_base_060389E8:
.L_060389E8:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l @(0, r13), r3
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r3, @(24, r7)
.L_060389F8:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r0, @(16, r7)
    mov.l r1, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_06038A06:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r1, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_06038A14:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_06038A22:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r0, @(24, r7)
    .balign 4
DAT_06038A30:
    .2byte .L_060389E8 - .L_base_060389E8
    .2byte .L_060389F8 - .L_base_060389E8
    .2byte .L_06038A06 - .L_base_060389E8
    .2byte .L_06038A14 - .L_base_060389E8
    .2byte .L_06038A22 - .L_base_060389E8
    .2byte 0x0009
