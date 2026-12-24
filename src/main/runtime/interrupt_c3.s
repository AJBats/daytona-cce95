/* interrupt_c3: CCE's 0600942A-0600942F
 * The small routine for interrupt C3h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_c3
interrupt_c3:
    mov #-0x3D, r0
    bra .L_06009598
    shll2 r0
