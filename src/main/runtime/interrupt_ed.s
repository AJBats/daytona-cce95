/* interrupt_ed: CCE's 06009526-0600952B
 * The small routine for interrupt EDh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_ed
interrupt_ed:
    mov #-0x13, r0
    bra .L_06009598
    shll2 r0
