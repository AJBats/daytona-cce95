/* interrupt_aa: CCE's 06009394-06009399
 * The small routine for interrupt AAh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_aa
interrupt_aa:
    mov #-0x56, r0
    bra .L_06009598
    shll2 r0
