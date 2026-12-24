/* interrupt_ad: CCE's 060093A6-060093AB
 * The small routine for interrupt ADh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_ad
interrupt_ad:
    mov #-0x53, r0
    bra .L_06009598
    shll2 r0
