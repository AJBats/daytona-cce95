/* store_corners: CCE's 06045C3C-06045C9B
 * Copies a polygon's screen corners into its VDP1 command, in the order its kind (quad, or a
 * triangle with a given corner doubled) needs. */
    .global store_corners
store_corners:
    and #0xE, r0
    mov r0, r1
    mova .L_pool_06045C90, r0
    mov.w @(r0, r1), r0
    braf r0
    mov.l @(0, r10), r0
.L_base_06045C90:  /* the table below counts from here */
.L_06045C48:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l @(0, r13), r3
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r3, @(24, r7)
.L_06045C58:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r0, @(16, r7)
    mov.l r1, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_06045C66:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r1, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_06045C74:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_06045C82:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r0, @(24, r7)
    .balign 4
.L_pool_06045C90:
    .2byte .L_06045C48 - .L_base_06045C90
    .2byte .L_06045C58 - .L_base_06045C90
    .2byte .L_06045C66 - .L_base_06045C90
    .2byte .L_06045C74 - .L_base_06045C90
    .2byte .L_06045C82 - .L_base_06045C90
    nop
