/* cycle_colours: CCE's 0602A17C-0602A257
 * VBlank routine: turns the 16 colours of what is lit, by colour_cycle_speed a call. */
    .global cycle_colours
cycle_colours:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l .L_colour_cycle_place_0602A248, r12
    mov.l .L_colour_cycle_speed_0602A24C, r1
    mov.l @r1, r3
    mov.b @r12, r2
    add r3, r2
    mov.b r2, @r12
    mov #0x1E, r3
    mov.b @r12, r0
    extu.b r0, r0
    cmp/gt r3, r0
    bf/s .L_0602A1A6
    mov #0x1, r11
    mov #0x0, r0
    mov.b r0, @r12
.L_0602A1A6:
    mov #0x41, r13
    mov.l .L_colour_cycles_1_0602A250, r14
    mov #0x10, r9
    mov.l .L_set_cycled_colour_0602A254, r10
.L_0602A1AE:
    mov r14, r6
    mov.b @r12, r7
    mov #0x1E, r5
    extu.b r7, r7
    jsr @r10
    mov r13, r4
    add #0x1, r13
    mov.b @r12, r7
    mov #0x1E, r5
    add #0x3C, r14
    extu.b r7, r7
    mov r14, r6
    jsr @r10
    mov r13, r4
    add #0x1, r13
    mov.b @r12, r7
    mov #0x1E, r5
    add #0x3C, r14
    extu.b r7, r7
    mov r14, r6
    jsr @r10
    mov r13, r4
    add #0x3, r11
    add #0x1, r13
    exts.b r11, r3
    cmp/ge r9, r3
    bf/s .L_0602A1AE
    add #0x3C, r14
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_pool_0602A1F8:
    .4byte main_play_cd_loop
.L_find_save_devices_0602A1FC:
    .4byte find_save_devices
.L_pool_0602A200:
    .4byte main_init_vdp2
.L_pool_0602A204:
    .4byte 0x0000FF01
.L_pool_0602A208:
    .4byte 0x25F80114
.L_pool_0602A20C:
    .4byte 0x25F80116
.L_pool_0602A210:
    .4byte 0x25F80118
.L_pool_0602A214:
    .4byte main_set_frame_rate
.L_commands_to_vdp1_0602A218:
    .4byte commands_to_vdp1
.L_pool_0602A21C:
    .4byte main_add_vblank_routine
.L_load_pictures_0602A220:
    .4byte load_pictures
.L_name_setup_done_0602A224:
    .4byte name_setup_done
.L_name_state_0602A228:
    .4byte name_state
.L_render_setup_one_player_call_0602A22C:
    .4byte render_setup_one_player_call
.L_render_start_both_0602A230:
    .4byte render_start_both
.L_link_commands_call_0602A234:
    .4byte link_commands_call
.L_clear_layers_0602A238:
    .4byte clear_layers
.L_ring_stops_0602A23C:
    .4byte ring_stops
.L_pool_0602A240:
    .4byte 0x00010000
.L_pool_0602A244:
    .4byte main_divide_long
.L_colour_cycle_place_0602A248:
    .4byte colour_cycle_place
.L_colour_cycle_speed_0602A24C:
    .4byte colour_cycle_speed
.L_colour_cycles_1_0602A250:
    .4byte colour_cycles_1
.L_set_cycled_colour_0602A254:
    .4byte set_cycled_colour
