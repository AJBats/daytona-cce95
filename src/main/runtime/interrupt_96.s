/* interrupt_96: CCE's 0600931C-06009321
 * The small routine for interrupt 96h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_96
interrupt_96:
    mov #-0x6A, r0
    bra .L_06009598
    shll2 r0
