/* interrupt_cb: CCE's 0600945A-0600945F
 * The small routine for interrupt CBh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_cb
interrupt_cb:
    mov #-0x35, r0
    bra .L_06009598
    shll2 r0
