/* set_pad_repeat: CCE's 060067BC-060067E3
 * Sets how long a held button waits before it repeats, and how fast it does. */
    .global set_pad_repeat
set_pad_repeat:
    extu.b r4, r3
    tst r3, r3
    bf .L_060067C4
    mov #0xA, r4
.L_060067C4:
    mov.l .L_pad_repeat_delays_060067D4, r5
    mov r4, r0
    mov.b r4, @r5
    rts
    mov.b r0, @(1, r5)
    .2byte 0xFFFF
    .balign 4
.L_pool_060067D0:
    .4byte 0x0000FFFF
.L_pad_repeat_delays_060067D4:
    .4byte pad_repeat_delays
.L_pad_repeat_counters_060067D8:
    .4byte pad_repeat_counters
.L_pad_port_ports_060067DC:
    .4byte pad_port_ports
.L_repeat_buttons_060067E0:
    .4byte repeat_buttons
