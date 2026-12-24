/* interrupt_3d: CCE's 06009106-0600910B
 * The small routine for interrupt 3Dh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_3d
interrupt_3d:
    mov #0x3D, r0
    bra .L_06009598
    shll2 r0
