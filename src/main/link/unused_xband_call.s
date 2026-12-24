/* unused_xband_call: CCE's 06008026-0600802D
 * Calls the modem library's 06002FF4. */
    .global unused_xband_call
unused_xband_call:
    mov.l .L_pool_0600807C, r2
    mov.l @r2, r3
    jmp @r3
    nop
