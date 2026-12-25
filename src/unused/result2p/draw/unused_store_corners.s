/* unused_store_corners: CCE's 0602B058-0602B0B7
 * Copies a polygon's screen corners into its VDP1 command, in the order its kind (quad, or a
 * triangle with a given corner doubled) needs. */
    .global unused_store_corners
unused_store_corners:
    and #0xE, r0
    mov r0, r1
    mova DAT_0602B0AC, r0
    mov.w @(r0, r1), r0
    braf r0
    mov.l @(0, r10), r0
.L_base_0602B064:
.L_0602B064:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l @(0, r13), r3
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r3, @(24, r7)
.L_0602B074:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r0, @(16, r7)
    mov.l r1, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_0602B082:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r1, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_0602B090:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_0602B09E:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r0, @(24, r7)
    .balign 4
DAT_0602B0AC:
    .2byte .L_0602B064 - .L_base_0602B064
    .2byte .L_0602B074 - .L_base_0602B064
    .2byte .L_0602B082 - .L_base_0602B064
    .2byte .L_0602B090 - .L_base_0602B064
    .2byte .L_0602B09E - .L_base_0602B064
    .2byte 0x0009
