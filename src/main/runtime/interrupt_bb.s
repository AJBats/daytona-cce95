/* interrupt_bb: CCE's 060093FA-060093FF
 * The small routine for interrupt BBh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_bb
interrupt_bb:
    mov #-0x45, r0
    bra .L_06009598
    shll2 r0
