/* name_setup: CCE's 0602A0F4-0602A17B
 * Sets everything up when the program starts: music track 15h, the save's place, VDP2, pictures,
 * models and the table of the ring's stops. */
    .global name_setup
name_setup:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602A1F8, r3
    jsr @r3
    mov #0x15, r4
    mov.l .L_find_save_devices_0602A1FC, r2
    jsr @r2
    nop
    mov.l .L_pool_0602A200, r3
    jsr @r3
    nop
    mov.l .L_pool_0602A204, r4
    mov.l .L_pool_0602A208, r2
    mov.w r4, @r2
    mov.l .L_pool_0602A20C, r3
    mov.w r4, @r3
    mov.l .L_pool_0602A210, r1
    mov.w r4, @r1
    mov.l .L_pool_0602A214, r2
    jsr @r2
    mov #0x0, r4
    mov.l .L_commands_to_vdp1_0602A218, r4
    mov.l .L_pool_0602A21C, r3
    jsr @r3
    nop
    mov.l .L_load_pictures_0602A220, r2
    jsr @r2
    nop
    mov.l .L_name_setup_done_0602A224, r2
    mov #0x0, r1
    mov.l .L_name_state_0602A228, r0
    mov #0x1, r3
    mov.w r3, @r2
    mov.l .L_render_setup_one_player_call_0602A22C, r3
    jsr @r3
    mov.b r1, @r0
    mov.l .L_render_start_both_0602A230, r2
    jsr @r2
    nop
    mov.l .L_link_commands_call_0602A234, r3
    jsr @r3
    nop
    mov.l .L_clear_layers_0602A238, r2
    jsr @r2
    nop
    bsr list_letter_models
    nop
    mov #0x0, r5
    mov.l .L_ring_stops_0602A23C, r7
    mov r7, r4
    mov r7, r6
    add #0x3A, r6
    mov.l .L_pool_0602A240, r7
    cmp/hs r6, r4
    bt/s .L_0602A176
    mov #0x1D, r14
.L_0602A164:
    mov.l .L_pool_0602A244, r3
    mov r5, r1
    jsr @r3
    mov r14, r0
    mov.w r0, @r4
    add #0x2, r4
    cmp/hs r6, r4
    bf/s .L_0602A164
    add r7, r5
.L_0602A176:
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
