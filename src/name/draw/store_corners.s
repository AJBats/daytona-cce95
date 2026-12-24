/* store_corners: CCE's 06033D34-06033D93
 * Copies a polygon's screen corners into its VDP1 command, in the order its kind (quad, or a
 * triangle with a given corner doubled) needs. */
    .global store_corners
store_corners:
    and #0xE, r0
    mov r0, r1
    mova DAT_06033D88, r0
    mov.w @(r0, r1), r0
    braf r0
    mov.l @(0, r10), r0
.L_base_06033D40:
.L_06033D40:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l @(0, r13), r3
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r3, @(24, r7)
.L_06033D50:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r0, @(16, r7)
    mov.l r1, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_06033D5E:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r1, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_06033D6C:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_06033D7A:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r0, @(24, r7)
    .balign 4
DAT_06033D88:
    .2byte .L_06033D40 - .L_base_06033D40
    .2byte .L_06033D50 - .L_base_06033D40
    .2byte .L_06033D5E - .L_base_06033D40
    .2byte .L_06033D6C - .L_base_06033D40
    .2byte .L_06033D7A - .L_base_06033D40
    .2byte 0x0009
