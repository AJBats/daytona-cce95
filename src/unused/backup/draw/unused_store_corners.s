/* unused_store_corners: CCE's 0602DF9C-0602DFFB
 * Copies a polygon's screen corners into its VDP1 command, in the order its kind (quad, or a
 * triangle with a given corner doubled) needs. */
    .global unused_store_corners
unused_store_corners:
    and #0xE, r0
    mov r0, r1
    mova DAT_0602DFF0, r0
    mov.w @(r0, r1), r0
    braf r0
    mov.l @(0, r10), r0
.L_base_0602DFA8:
.L_0602DFA8:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l @(0, r13), r3
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r3, @(24, r7)
.L_0602DFB8:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r0, @(16, r7)
    mov.l r1, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_0602DFC6:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r1, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_0602DFD4:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r2, @(24, r7)
.L_0602DFE2:
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    rts
    mov.l r0, @(24, r7)
    .balign 4
DAT_0602DFF0:
    .2byte .L_0602DFA8 - .L_base_0602DFA8
    .2byte .L_0602DFB8 - .L_base_0602DFA8
    .2byte .L_0602DFC6 - .L_base_0602DFA8
    .2byte .L_0602DFD4 - .L_base_0602DFA8
    .2byte .L_0602DFE2 - .L_base_0602DFA8
    .2byte 0x0009
