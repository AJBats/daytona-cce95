/* load_start_picture: CCE's 0602D1A8-0602D3ED
 * Loads the course's STARTn.BIN, shows it, and makes the menu return "race" (menu_result 1). */
    .global load_start_picture
load_start_picture:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x1, r12
    mov.l .L_menu_ticks_0602D2AC, r14
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602D2A4, r5
    mov.l .L_menu_result_0602D2A8, r4
    mov.l .L_select_substep_0602D298, r9
    mov.b @r9, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_0602D1E6
    mov #0x0, r13
    cmp/eq #0x1, r0
    bf .L_0602D1D2
    bra .L_0602D37A
    nop
.L_0602D1D2:
    cmp/eq #0x2, r0
    bf .L_0602D1DA
    bra .L_0602D390
    nop
.L_0602D1DA:
    cmp/eq #0x3, r0
    bf .L_0602D1E2
    bra .L_0602D3B0
    nop
.L_0602D1E2:
    bra .L_0602D3DE
    nop
.L_0602D1E6:
    mov #0x0, r6
    mov.l .L_pool_0602D2B0, r3
    mov r6, r5
    jsr @r3
    mov r6, r4
    mov.l .L_pool_0602D2B4, r2
    mov #0x2, r6
    mov #0x1, r5
    jsr @r2
    mov #0x0, r4
    mov.l .L_pool_0602D2B8, r10
    mov.l .L_pool_0602D2BC, r11
    mov.l .L_pool_0602D2C0, r3
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_0602D21A
    cmp/eq #0x1, r0
    bt .L_0602D220
    cmp/eq #0x2, r0
    bt .L_0602D226
    cmp/eq #0x3, r0
    bt .L_0602D22C
    cmp/eq #0x4, r0
    bt .L_0602D232
    bra .L_0602D23A
    nop
.L_0602D21A:
    mov.l .L_start0_bin_name_0602D2C4, r4
    bra .L_0602D236
    mov r10, r5
.L_0602D220:
    mov.l .L_start1_bin_name_0602D2C8, r4
    bra .L_0602D236
    mov r10, r5
.L_0602D226:
    mov.l .L_start2_bin_name_0602D2CC, r4
    bra .L_0602D236
    mov r10, r5
.L_0602D22C:
    mov.l .L_start3_bin_name_0602D2D0, r4
    bra .L_0602D236
    mov r10, r5
.L_0602D232:
    mov r10, r5
    mov.l .L_start4_bin_name_0602D2D4, r4
.L_0602D236:
    jsr @r11
    nop
.L_0602D23A:
    mov.l .L_pool_0602D2D8, r3
    mov.l .L_pool_0602D2DC, r2
    mov.w r3, @r2
    mov.l .L_pool_0602D2E0, r1
    mov.w r12, @r1
    mov.l .L_pool_0602D2C0, r3
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_0602D260
    cmp/eq #0x1, r0
    bt .L_0602D26C
    cmp/eq #0x2, r0
    bt .L_0602D278
    cmp/eq #0x3, r0
    bt .L_0602D284
    cmp/eq #0x4, r0
    bt .L_0602D324
    bra .L_0602D32E
    nop
.L_0602D260:
    mov.l .L_pool_0602D2E4, r4
    mov.l .L_pool_0602D2E8, r11
    mov.l .L_pool_0602D2EC, r2
    mov.l .L_pool_0602D2F0, r10
    bra .L_0602D32E
    mov.l @r2, r6
.L_0602D26C:
    mov.l .L_pool_0602D2F4, r4
    mov.l .L_pool_0602D2F8, r11
    mov.l .L_pool_0602D2FC, r2
    mov.l .L_pool_0602D300, r10
    bra .L_0602D32E
    mov.l @r2, r6
.L_0602D278:
    mov.l .L_pool_0602D304, r4
    mov.l .L_pool_0602D308, r11
    mov.l .L_pool_0602D30C, r2
    mov.l .L_pool_0602D310, r10
    bra .L_0602D32E
    mov.l @r2, r6
.L_0602D284:
    mov.l .L_pool_0602D314, r4
    mov.l .L_pool_0602D318, r11
    mov.l .L_pool_0602D31C, r2
    mov.l .L_pool_0602D320, r10
    bra .L_0602D32E
    mov.l @r2, r6
    .balign 4
.L_pool_0602D290:
    .4byte SHARED_LEAD_SECONDS
.L_start_fade_out_0602D294:
    .4byte start_fade_out
.L_select_substep_0602D298:
    .4byte select_substep
.L_rival_cycle_speed_0602D29C:
    .4byte rival_cycle_speed
.L_lit_cycle_speed_0602D2A0:
    .4byte lit_cycle_speed
.L_pool_0602D2A4:
    .4byte SHARED_CHOSEN
.L_menu_result_0602D2A8:
    .4byte menu_result
.L_menu_ticks_0602D2AC:
    .4byte menu_ticks
.L_pool_0602D2B0:
    .4byte main_stop_sound
.L_pool_0602D2B4:
    .4byte main_play_sound
.L_pool_0602D2B8:
    .4byte START_PICTURE
.L_pool_0602D2BC:
    .4byte main_load_file
.L_pool_0602D2C0:
    .4byte SHARED_COURSE
.L_start0_bin_name_0602D2C4:
    .4byte start0_bin_name
.L_start1_bin_name_0602D2C8:
    .4byte start1_bin_name
.L_start2_bin_name_0602D2CC:
    .4byte start2_bin_name
.L_start3_bin_name_0602D2D0:
    .4byte start3_bin_name
.L_start4_bin_name_0602D2D4:
    .4byte start4_bin_name
.L_pool_0602D2D8:
    .4byte 0x00008001
.L_pool_0602D2DC:
    .4byte VDP2_TVMD
.L_pool_0602D2E0:
    .4byte VDP2_BGON
.L_pool_0602D2E4:
    .4byte START_PICTURE
.L_pool_0602D2E8:
    .4byte START0_MAP
.L_pool_0602D2EC:
    .4byte START0_SIZE
.L_pool_0602D2F0:
    .4byte START0_COLOURS
.L_pool_0602D2F4:
    .4byte START_PICTURE
.L_pool_0602D2F8:
    .4byte START1_MAP
.L_pool_0602D2FC:
    .4byte START1_SIZE
.L_pool_0602D300:
    .4byte START1_COLOURS
.L_pool_0602D304:
    .4byte START_PICTURE
.L_pool_0602D308:
    .4byte START2_MAP
.L_pool_0602D30C:
    .4byte START2_SIZE
.L_pool_0602D310:
    .4byte START2_COLOURS
.L_pool_0602D314:
    .4byte START_PICTURE
.L_pool_0602D318:
    .4byte START3_MAP
.L_pool_0602D31C:
    .4byte START3_SIZE
.L_pool_0602D320:
    .4byte START3_COLOURS
.L_0602D324:
    mov.l .L_pool_0602D468, r4
    mov.l .L_pool_0602D46C, r11
    mov.l .L_pool_0602D470, r2
    mov.l @r2, r6
    mov.l .L_pool_0602D474, r10
.L_0602D32E:
    mov.l .L_pool_0602D478, r5
    mov.l .L_copy_bytes_0602D47C, r3
    jsr @r3
    mov.w r13, @r14
    mov #0x1C, r1
    mov.w .L_wpool_0602D462, r2
    mov r13, r6
    mov.l .L_pool_0602D478, r3
    mov r13, r5
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov #0x2C, r3
    mov.l .L_pool_0602D480, r2
    mov r3, r7
    mov.l r3, @-r15
    mov.l r13, @-r15
    mov.l r13, @-r15
    mov.l r2, @-r15
    mov.l .L_put_map_box_256_0602D484, r3
    jsr @r3
    mov r11, r4
    add #0x1C, r15
    mov.w .L_wpool_0602D464, r6
    mov.w .L_wpool_0602D462, r5
    mov.l .L_load_colours_0602D488, r2
    jsr @r2
    mov r10, r4
    mov.b r12, @r9
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l .L_start_fade_in_0602D48C, r3
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_0602D37A:
    mov.w @r14, r3
    add #0x1, r3
    mov.w r3, @r14
    mov.w @r14, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bf .L_0602D3DE
    mov #0x2, r2
    mov.b r2, @r9
    bra .L_0602D3DE
    mov.w r13, @r14
.L_0602D390:
    mov.l r12, @r4
    mov.l .L_pool_0602D490, r2
    jsr @r2
    mov.b r12, @r5
    mov.l .L_load_records_0602D494, r3
    jsr @r3
    nop
    lds.l @r15+, pr
    mov.l .L_set_race_layouts_0602D498, r2
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602D3B0:
    mov.w @r14, r2
    add #0x1, r2
    mov.w r2, @r14
    mov.w @r14, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bf .L_0602D3DE
    mov.l r12, @r4
    mov.l .L_rows_to_settings_0602D49C, r2
    jsr @r2
    mov.b r12, @r5
    mov.l .L_pool_0602D490, r3
    jsr @r3
    nop
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l .L_load_records_0602D494, r2
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602D3DE:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
