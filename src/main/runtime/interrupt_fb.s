/* interrupt_fb: CCE's 0600957A-0600957F
 * The small routine for interrupt FBh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_fb
interrupt_fb:
    mov #-0x5, r0
    bra .L_06009598
    shll2 r0
