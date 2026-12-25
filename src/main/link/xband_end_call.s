/* xband_end_call: CCE's 06007FE4-06007FED
 * Ends the modem's call, no error. */
    .global xband_end_call
xband_end_call:
    mov.l .L_pool_06008060, r0
    mov.l @r0, r1
    mov.l .L_xband_call_data_06008064, r4
    jmp @r1
    mov #0x0, r5
