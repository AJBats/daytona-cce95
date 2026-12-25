/* link_is_starting: CCE's 0603468E-060346E7
 * r0 = 1 if the link's state is 2. */
    .global link_is_starting
link_is_starting:
    mov.l .L_pool_060346E0, r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bt/s .L_0603469C
    mov #0x1, r5
    bra .L_0603469E
    mov #0x0, r4
.L_0603469C:
    mov r5, r4
.L_0603469E:
    mov.l .L_pool_060346E4, r3
    mov.w r5, @r3
    rts
    mov r4, r0
.L_wpool_060346A6:
    .2byte 0x01C2
    .balign 4
.L_pool_060346A8:
    .4byte SHARED_LINK_PLAYER
.L_pool_060346AC:
    .4byte 0x0000FFFF
.L_pool_060346B0:
    .4byte main_xband_records + 0x10
.L_pool_060346B4:
    .4byte main_link_on
.L_pool_060346B8:
    .4byte LINK_MESSAGE_TICKS
.L_PADS_060346BC:
    .4byte PADS
.L_pool_060346C0:
    .4byte main_xband_leave
.L_pool_060346C4:
    .4byte main_pause_cd
.L_pool_060346C8:
    .4byte main_run_sound_commands
.L_stop_sounds_060346CC:
    .4byte stop_sounds
.L_pool_060346D0:
    .4byte main_tasks_init
.L_pool_060346D4:
    .4byte 0x20100063
.L_pool_060346D8:
    .4byte 0x2010001F
.L_pool_060346DC:
    .4byte main_soft_reset_on
.L_pool_060346E0:
    .4byte main_link_state + 0x20000000
.L_pool_060346E4:
    .4byte main_link_send_value
