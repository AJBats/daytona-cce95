/* interrupt_35: CCE's 060090D6-060090DB
 * The small routine for interrupt 35h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_35
interrupt_35:
    mov #0x35, r0
    bra .L_06009598
    shll2 r0
