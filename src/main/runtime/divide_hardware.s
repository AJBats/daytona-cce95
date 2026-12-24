/* divide_hardware: CCE's 06008E60-06008E7B
 * r0 = r1 / r0, signed, by the CPU's divider. */
    .global divide_hardware
divide_hardware:
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.w .L_wpool_06008E7A, r3
    mov #0x0, r2
    mov.l r0, @r3
    add #0x8, r3
    mov.l r2, @r3
    mov.l r1, @-r3
    add #0x10, r3
    mov.l @r3, r0
    mov.l @r15+, r3
    rts
    mov.l @r15+, r2
.L_wpool_06008E7A:
    .2byte 0xFF00
