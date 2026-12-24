/* stray_interrupt: CCE's 1FDE-1FE5
 * Notes an interrupt that shouldn't be there. */
    .global stray_interrupt
stray_interrupt:
    bset #0x1, 0x417.w
    rts
