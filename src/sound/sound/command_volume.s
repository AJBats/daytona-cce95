/* command_volume: CCE's 2334-2343
 * Command 82: the chip's master volume. */
    .global command_volume
command_volume:
    move.b (a0)+, d0
    andi.w #0xf, d0
    move.b d0, 0x401(a5)
    move.w d0, 0x7f6.w
    rts
