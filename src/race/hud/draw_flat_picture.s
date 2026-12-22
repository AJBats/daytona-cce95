/* draw_flat_picture: CCE's 060324E8-0603252B
 * Adds a VDP1 command for a picture with four given corners. */
    .global draw_flat_picture
draw_flat_picture:
    mov.l .L_pool_06032660, r3
    mov #0x2, r2
    mov.l @r3, r1
    mov #0x0, r0
    mov.w r2, @r1
    mov.w r0, @(2, r1)
    mov.w .L_wpool_0603265E, r0
    mov.w r0, @(4, r1)
    mov r5, r0
    mov.w r0, @(6, r1)
    mov r4, r0
    mov.w r0, @(8, r1)
    mov r6, r0
    mov.w r0, @(10, r1)
    mov.w @r7, r0
    mov.w r0, @(12, r1)
    mov.w @(2, r7), r0
    mov.w r0, @(14, r1)
    mov.w @(4, r7), r0
    mov.w r0, @(16, r1)
    mov.w @(6, r7), r0
    mov.w r0, @(18, r1)
    mov.w @(8, r7), r0
    mov.w r0, @(20, r1)
    mov.w @(10, r7), r0
    mov.w r0, @(22, r1)
    mov.w @(12, r7), r0
    mov.w r0, @(24, r1)
    mov.w @(14, r7), r0
    mov.w r0, @(26, r1)
    add #0x20, r1
    mov r3, r2
    rts
    mov.l r1, @r2
