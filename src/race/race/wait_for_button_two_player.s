/* wait_for_button_two_player: CCE's 060348AE-06034903
 * wait_for_button for the two-player frame. */
    .global wait_for_button_two_player
wait_for_button_two_player:
    mov #0x3C, r2
    mov.l .L_SCENE_TICKS_060348F4, r6
    mov.w @r6, r3
    add #0x1, r3
    mov.w r3, @r6
    mov.w @r6, r4
    cmp/gt r2, r4
    bf/s .L_060348D4
    mov #0x0, r5
    mov.l .L_PADS_06034900, r1
    mov.w @(2, r1), r0
    mov.w .L_wpool_060348DA, r3
    extu.w r0, r0
    tst r3, r0
    bf .L_060348D2
    mov.w .L_wpool_060348DC, r2
    cmp/gt r2, r4
    bf .L_060348D4
.L_060348D2:
    mov #0x1, r5
.L_060348D4:
    rts
    mov r5, r0
.L_wpool_060348D8:
    .2byte 0x01D8
.L_wpool_060348DA:
    .2byte 0x0700
.L_wpool_060348DC:
    .2byte 0x012C
.L_wpool_060348DE:
    .2byte 0xFFFF
    .balign 4
.L_pool_060348E0:
    .4byte PLAYER_CONFIG_CAR
.L_pool_060348E4:
    .4byte CARS_MANUAL_LOW
.L_COURSE_060348E8:
    .4byte COURSE
.L_pool_060348EC:
    .4byte PLAYER_RECORDS_TOTAL
.L_pool_060348F0:
    .4byte main_xband_end_call
.L_SCENE_TICKS_060348F4:
    .4byte SCENE_TICKS
.L_pool_060348F8:
    .4byte main_xband_call_data
.L_pool_060348FC:
    .4byte SHARED_LINK_PLAYER
.L_PADS_06034900:
    .4byte PADS
