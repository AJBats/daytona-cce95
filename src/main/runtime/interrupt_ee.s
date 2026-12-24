/* interrupt_ee: CCE's 0600952C-06009531
 * The small routine for interrupt EEh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_ee
interrupt_ee:
    mov #-0x12, r0
    bra .L_06009598
    shll2 r0
