/* interrupt_ce: CCE's 0600946C-06009471
 * The small routine for interrupt CEh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_ce
interrupt_ce:
    mov #-0x32, r0
    bra .L_06009598
    shll2 r0
