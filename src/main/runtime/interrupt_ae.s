/* interrupt_ae: CCE's 060093AC-060093B1
 * The small routine for interrupt AEh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_ae
interrupt_ae:
    mov #-0x52, r0
    bra .L_06009598
    shll2 r0
