/* interrupt_5e: CCE's 060091CC-060091D1
 * The small routine for interrupt 5Eh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_5e
interrupt_5e:
    mov #0x5E, r0
    bra .L_06009598
    shll2 r0
