/* interrupt_ac: CCE's 060093A0-060093A5
 * The small routine for interrupt ACh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_ac
interrupt_ac:
    mov #-0x54, r0
    bra .L_06009598
    shll2 r0
