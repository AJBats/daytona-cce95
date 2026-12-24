/* copy_advance: CCE's 0600DBF4-0600DC09
 * Moves on past the block that was copied. */
    .global copy_advance
copy_advance:
    mov.l @(56, r4), r0
    cmp/eq #0x4, r0
    bt/s .L_0600DC04
    mov r0, r6
    mov.l @(8, r5), r3
    mov.l @(8, r4), r2
    add r3, r2
    mov.l r2, @(8, r4)
.L_0600DC04:
    mov #0x0, r1
    rts
    mov.l r1, @(16, r5)
