/* interrupt_af: CCE's 060093B2-060093B7
 * The small routine for interrupt AFh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_af
interrupt_af:
    mov #-0x51, r0
    bra .L_06009598
    shll2 r0
