/* change_clock_320: CCE's 060097B0-060097B7
 * BIOS call: the clock for 320 dots. */
    .global change_clock_320
change_clock_320:
    mov.l .L_pool_0600982C, r2
    mov.l @r2, r3
    jmp @r3
    mov #0x0, r4
