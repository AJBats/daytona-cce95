/* interrupt_df: CCE's 060094D2-060094D7
 * The small routine for interrupt DFh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_df
interrupt_df:
    mov #-0x21, r0
    bra .L_06009598
    shll2 r0
