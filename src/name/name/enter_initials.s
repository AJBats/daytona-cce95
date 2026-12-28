/* enter_initials: CCE's 060283C0-060288B7
 * Entering the three initials, by entry_state: a letter flies in at the start, left and right turn
 * the ring (8, 9), a button takes the letter in front (0A) or takes the last one back, and at three
 * the ring turns to the end sign (0B, 0C). No initial entered stands as a full stop, and S, E, X
 * becomes M, A, X. Each letter taken is spoken (say_letter). Returns 1 when done. */
    .global enter_initials
enter_initials:
    mov.l r14, @-r15
    tst r4, r4
    mov.l .L_pool_060284B0, r3
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov #0x0, r8
    mov.l .L_pool_060284B4, r11
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0x10, r15
    mov.l .L_ring_angle_060284B8, r12
    mov.l r8, @(12, r15)
    mov.w @r3, r2
    extu.w r2, r2
    mov.l r2, @r15
    mov.l .L_entry_state_060284BC, r13
    mov.l .L_initials_count_060284C0, r14
    bt .L_06028400
    mov.b r8, @r13
    mov #0x4, r6
    mov.l .L_front_letter_060284C4, r1
    mov #0x1, r5
    mov.b r8, @r14
    mov.b @r14, r2
    mov.b r2, @r1
    mov.w r8, @r12
    jsr @r11
    mov #0x0, r4
.L_06028400:
    mov.w .L_wpool_060284AC, r6
    mov.l .L_pool_060284C8, r5
    mov.l .L_render_start_both_060284CC, r9
    mov.l @r15, r0
    mov.l .L_front_letter_060284C4, r3
    and r6, r0
    mov.l r0, @(8, r15)
    mov.b @r3, r4
    mov.l @r15, r0
    and r5, r0
    mov.l r0, @(4, r15)
    mov.b @r13, r0
    cmp/eq #0x0, r0
    bt/s .L_0602845A
    mov #0x7, r10
    cmp/eq #0x1, r0
    bt .L_0602847C
    cmp/eq #0x5, r0
    bt .L_060284EC
    cmp/eq #0x7, r0
    bf .L_0602842E
    bra .L_060285A8
    nop
.L_0602842E:
    cmp/eq #0x8, r0
    bf .L_06028436
    bra .L_060286E6
    nop
.L_06028436:
    cmp/eq #0x9, r0
    bf .L_0602843E
    bra .L_0602875E
    nop
.L_0602843E:
    cmp/eq #0xA, r0
    bf .L_06028446
    bra .L_060287B6
    nop
.L_06028446:
    cmp/eq #0xB, r0
    bf .L_0602844E
    bra .L_060287EC
    nop
.L_0602844E:
    cmp/eq #0xC, r0
    bf .L_06028456
    bra .L_0602882E
    nop
.L_06028456:
    bra .L_0602887E
    nop
.L_0602845A:
    mov #0x1, r1
    mov.l .L_light_angle_060284D4, r14
    mov.l .L_entry_ticks_060284D0, r2
    mov.w r8, @r2
    mov.b r1, @r13
    mov.l r5, @r14
    mov.l .L_set_light_straight_060284D8, r1
    jsr @r1
    mov r5, r4
    mov.l .L_set_light_060284DC, r3
    mov #0x0, r7
    mov r7, r6
    mov r7, r5
    jsr @r3
    mov.l @r14, r4
    bra .L_0602887E
    nop
.L_0602847C:
    mov.l .L_entry_ticks_060284D0, r1
    mov.w @r1, r2
    add #0x1, r2
    jsr @r9
    mov.w r2, @r1
    mov.l .L_draw_initials_060284E0, r3
    jsr @r3
    nop
    mov.l .L_draw_ring_060284E4, r1
    jsr @r1
    nop
    mov.l .L_link_commands_call_060284E8, r3
    jsr @r3
    nop
    mov.l .L_entry_ticks_060284D0, r3
    mov #0x55, r2
    mov.w @r3, r1
    extu.w r1, r1
    cmp/ge r2, r1
    bt .L_060284A8
    bra .L_0602887E
    nop
.L_060284A8:
    bra .L_0602887E
    mov.b r10, @r13
.L_wpool_060284AC:
    .2byte 0x4000
    .2byte 0xFFFF
    .balign 4
.L_pool_060284B0:
    .4byte main_pads
.L_pool_060284B4:
    .4byte main_play_sound
.L_ring_angle_060284B8:
    .4byte ring_angle
.L_entry_state_060284BC:
    .4byte entry_state
.L_initials_count_060284C0:
    .4byte initials_count
.L_front_letter_060284C4:
    .4byte front_letter
.L_pool_060284C8:
    .4byte 0x00008000
.L_render_start_both_060284CC:
    .4byte render_start_both
.L_entry_ticks_060284D0:
    .4byte entry_ticks
.L_light_angle_060284D4:
    .4byte light_angle
.L_set_light_straight_060284D8:
    .4byte set_light_straight
.L_set_light_060284DC:
    .4byte set_light
.L_draw_initials_060284E0:
    .4byte draw_initials
.L_draw_ring_060284E4:
    .4byte draw_ring
.L_link_commands_call_060284E8:
    .4byte link_commands_call
.L_060284EC:
    mov.l .L_pool_0602861C, r1
    mov.b @r1, r2
    tst r2, r2
    bf .L_060284FE
    jsr @r9
    nop
    mov.l .L_link_commands_call_06028620, r3
    jsr @r3
    nop
.L_060284FE:
    mov r8, r4
    mov.l .L_pool_06028624, r6
    mov #0x2E, r7
    mov.l .L_pool_06028628, r5
.L_06028506:
    mov r5, r2
    add r4, r2
    mov r6, r3
    add r4, r3
    add #0x1, r4
    mov.b r7, @r3
    mov r6, r3
    mov.b r7, @r2
    add r4, r3
    mov.b r7, @r3
    mov r5, r2
    add r4, r2
    add #0x1, r4
    mov.b r7, @r2
    mov r6, r3
    mov r5, r2
    add r4, r2
    add r4, r3
    add #0x1, r4
    mov.b r7, @r3
    mov.b r7, @r2
    mov #0x3, r2
    cmp/ge r2, r4
    bf .L_06028506
    mov r8, r0
    mov.b r0, @(3, r6)
    mov.b r0, @(3, r5)
    mov.b @r14, r3
    cmp/pl r3
    bf .L_060285A0
    bra .L_06028574
    mov r8, r4
.L_06028546:
    mov.l .L_initials_0602862C, r13
    add r4, r13
    mov.b @r13, r0
    extu.b r0, r0
    cmp/eq #0x1A, r0
    bf .L_06028562
    mov r5, r2
    add r4, r2
    mov r6, r3
    add r4, r3
    mov.b r7, @r3
    mov.b r7, @r2
    bra .L_06028572
    nop
.L_06028562:
    mov r5, r3
    mov.b @r13, r1
    mov r6, r2
    add r4, r3
    add r4, r2
    add #0x41, r1
    mov.b r1, @r2
    mov.b r1, @r3
.L_06028572:
    add #0x1, r4
.L_06028574:
    mov.b @r14, r3
    cmp/ge r3, r4
    bf .L_06028546
    mov r5, r4
    mov.b @r4, r0
    extu.b r0, r0
    cmp/eq #0x53, r0
    bf .L_060285A0
    mov.b @(1, r4), r0
    extu.b r0, r0
    cmp/eq #0x45, r0
    bf .L_060285A0
    mov.b @(2, r4), r0
    extu.b r0, r0
    cmp/eq #0x58, r0
    bf .L_060285A0
    mov #0x4D, r2
    mov #0x41, r0
    mov.b r2, @r6
    mov.b r2, @r5
    mov.b r0, @(1, r6)
    mov.b r0, @(1, r5)
.L_060285A0:
    mov #0x1, r3
    mov.l r3, @(12, r15)
    bra .L_0602887E
    nop
.L_060285A8:
    mov.l @(8, r15), r1
    tst r1, r1
    bt .L_060285E6
    mov.b @r14, r0
    cmp/eq #0x3, r0
    bf .L_060285CC
    mov r4, r0
    cmp/eq #0x1C, r0
    bt .L_060285BE
    bra .L_060286CC
    nop
.L_060285BE:
    mov #0x1, r6
    mov r6, r5
    jsr @r11
    mov #0x0, r4
    mov #0x9, r3
    bra .L_060286CC
    mov.b r3, @r13
.L_060285CC:
    mov.b @r14, r1
    mov #0x3, r2
    cmp/ge r2, r1
    bf .L_060285D8
    bra .L_060286CC
    nop
.L_060285D8:
    mov #0x1, r6
    mov r6, r5
    jsr @r11
    mov #0x0, r4
    mov #0x9, r3
    bra .L_060286CC
    mov.b r3, @r13
.L_060285E6:
    mov.l @(4, r15), r0
    tst r0, r0
    bt .L_06028630
    mov.b @r14, r0
    cmp/eq #0x3, r0
    bf .L_06028606
    mov r4, r0
    cmp/eq #0x1B, r0
    bf .L_060286CC
    mov #0x1, r6
    mov r6, r5
    jsr @r11
    mov #0x0, r4
    mov #0x8, r3
    bra .L_060286CC
    mov.b r3, @r13
.L_06028606:
    mov #0x3, r2
    mov.b @r14, r1
    cmp/ge r2, r1
    bt .L_060286CC
    mov #0x1, r6
    mov r6, r5
    jsr @r11
    mov #0x0, r4
    mov #0x8, r3
    bra .L_060286CC
    mov.b r3, @r13
    .balign 4
.L_pool_0602861C:
    .4byte main_race_was_left
.L_link_commands_call_06028620:
    .4byte link_commands_call
.L_pool_06028624:
    .4byte SHARED_NEW_LAP
.L_pool_06028628:
    .4byte SHARED_NEW_RECORD
.L_initials_0602862C:
    .4byte initials
.L_06028630:
    mov.l .L_pool_06028718, r5
    mov.w @(2, r5), r0
    mov.w .L_wpool_06028712, r2
    extu.w r0, r5
    tst r5, r2
    bf .L_06028642
    mov.w .L_wpool_06028714, r1
    tst r5, r1
    bt .L_060286A6
.L_06028642:
    mov r4, r0
    cmp/eq #0x1C, r0
    bf .L_06028656
    mov #0x3, r6
    mov #0x1, r5
    jsr @r11
    mov #0x0, r4
    mov #0x5, r2
    bra .L_0602887E
    mov.b r2, @r13
.L_06028656:
    mov r4, r0
    cmp/eq #0x1B, r0
    bf .L_06028676
    mov.b @r14, r3
    cmp/pl r3
    bt .L_06028666
    bra .L_0602887E
    nop
.L_06028666:
    mov #0x0, r6
    mov #0x1, r5
    jsr @r11
    mov r6, r4
    mov.b @r14, r3
    add #-0x1, r3
    bra .L_0602887E
    mov.b r3, @r14
.L_06028676:
    mov #0x3, r3
    mov.b @r14, r1
    cmp/ge r3, r1
    bf .L_06028682
    bra .L_0602887E
    nop
.L_06028682:
    mov r3, r6
    mov #0x1, r5
    jsr @r11
    mov #0x0, r4
    mov.b @r14, r3
    mov.l .L_initials_0602871C, r0
    mov.l .L_front_letter_06028720, r1
    mov.b @r1, r2
    mov #0xA, r1
    mov.b r2, @(r0, r3)
    mov #0x1, r2
    mov.b @r14, r3
    add #0x1, r3
    mov.b r3, @r14
    mov.l .L_letter_taken_06028724, r3
    mov.l r2, @r3
    bsr say_letter
    mov.b r1, @r13
    bra .L_0602887E
    nop
.L_060286A6:
    mov.l .L_pool_06028718, r3
    mov.w .L_wpool_06028716, r2
    mov.w @(2, r3), r0
    extu.w r0, r0
    tst r2, r0
    bt .L_060286CC
    mov.b @r14, r1
    cmp/pl r1
    bt .L_060286BC
    bra .L_0602887E
    nop
.L_060286BC:
    mov #0x0, r6
    mov #0x1, r5
    jsr @r11
    mov r6, r4
    mov.b @r14, r3
    add #-0x1, r3
    bra .L_0602887E
    mov.b r3, @r14
.L_060286CC:
    jsr @r9
    nop
    mov.l .L_draw_initials_06028728, r1
    jsr @r1
    nop
    mov.l .L_draw_ring_0602872C, r2
    jsr @r2
    nop
    mov.l .L_link_commands_call_06028730, r1
    jsr @r1
    nop
    bra .L_0602887E
    nop
.L_060286E6:
    mov.l .L_pool_06028718, r1
    mov.w @(4, r1), r0
    extu.w r0, r0
    tst r5, r0
    bt .L_060286F8
    mov #0x1, r6
    mov r6, r5
    jsr @r11
    mov #0x0, r4
.L_060286F8:
    mov.l .L_ring_speed_06028734, r1
    mov.w @r1, r3
    mov.w @r12, r2
    sub r3, r2
    bsr letter_in_front
    mov.w r2, @r12
    tst r0, r0
    bt .L_0602874A
    mov.b @r14, r0
    cmp/eq #0x3, r0
    bf .L_06028738
    bra .L_0602874A
    mov.b r10, @r13
.L_wpool_06028712:
    .2byte 0x0400
.L_wpool_06028714:
    .2byte 0x0200
.L_wpool_06028716:
    .2byte 0x0100
    .balign 4
.L_pool_06028718:
    .4byte main_pads
.L_initials_0602871C:
    .4byte initials
.L_front_letter_06028720:
    .4byte front_letter
.L_letter_taken_06028724:
    .4byte letter_taken
.L_draw_initials_06028728:
    .4byte draw_initials
.L_draw_ring_0602872C:
    .4byte draw_ring
.L_link_commands_call_06028730:
    .4byte link_commands_call
.L_ring_speed_06028734:
    .4byte ring_speed
.L_06028738:
    mov.l @(4, r15), r0
    tst r0, r0
    bf .L_0602874A
    mov.l .L_ring_speed_06028898, r1
    mov.w @r12, r2
    mov.w @r1, r3
    add r3, r2
    mov.w r2, @r12
    mov.b r10, @r13
.L_0602874A:
    jsr @r9
    nop
    mov.l .L_draw_initials_0602889C, r3
    jsr @r3
    nop
    mov.l .L_draw_ring_060288A0, r2
    jsr @r2
    nop
    bra .L_060287AC
    nop
.L_0602875E:
    mov.l .L_pool_060288A4, r1
    mov.w @(4, r1), r0
    extu.w r0, r0
    tst r6, r0
    bt .L_06028770
    mov #0x1, r6
    mov r6, r5
    jsr @r11
    mov #0x0, r4
.L_06028770:
    mov.l .L_ring_speed_06028898, r1
    mov.w @r1, r3
    mov.w @r12, r2
    add r3, r2
    bsr letter_in_front
    mov.w r2, @r12
    tst r0, r0
    bt .L_0602879C
    mov.b @r14, r0
    cmp/eq #0x3, r0
    bf .L_0602878A
    bra .L_0602879C
    mov.b r10, @r13
.L_0602878A:
    mov.l @(8, r15), r0
    tst r0, r0
    bf .L_0602879C
    mov.l .L_ring_speed_06028898, r1
    mov.w @r1, r3
    mov.w @r12, r2
    sub r3, r2
    mov.w r2, @r12
    mov.b r10, @r13
.L_0602879C:
    jsr @r9
    nop
    mov.l .L_draw_initials_0602889C, r3
    jsr @r3
    nop
    mov.l .L_draw_ring_060288A0, r2
    jsr @r2
    nop
.L_060287AC:
    mov.l .L_link_commands_call_060288A8, r3
    jsr @r3
    nop
    bra .L_0602887E
    nop
.L_060287B6:
    mov.b @r14, r5
    mov.l .L_letter_taken_060288AC, r1
    add #-0x1, r5
    mov.l .L_letter_to_place_060288B0, r2
    jsr @r2
    mov.l @r1, r4
    tst r0, r0
    bt .L_060287E6
    mov #0x3, r3
    mov.b @r14, r2
    cmp/ge r3, r2
    bt .L_060287D2
    bra .L_060287E6
    mov.b r10, @r13
.L_060287D2:
    mov #0xE, r0
    mov.l .L_front_letter_060288B4, r1
    mov.b @r1, r2
    cmp/gt r0, r2
    bf .L_060287E2
    mov #0xB, r2
    bra .L_060287E6
    mov.b r2, @r13
.L_060287E2:
    mov #0xC, r3
    mov.b r3, @r13
.L_060287E6:
    mov.l .L_letter_taken_060288AC, r2
    bra .L_0602887E
    mov.l r8, @r2
.L_060287EC:
    mov.w @r12, r3
    mov #0x1C, r1
    sub r4, r1
    mov #0x0, r2
    cmp/gt r1, r2
    addc r2, r1
    mov.l .L_ring_speed_06028898, r2
    shar r1
    mov.w @r2, r0
    add #0x1, r1
    muls.w r0, r1
    sts macl, r1
    sub r1, r3
    jsr @r9
    mov.w r3, @r12
    mov.l .L_draw_initials_0602889C, r2
    jsr @r2
    nop
    bsr draw_ring
    nop
    mov.l .L_link_commands_call_060288A8, r2
    jsr @r2
    nop
    bsr letter_in_front
    nop
    tst r0, r0
    bt .L_0602887E
    mov.l .L_front_letter_060288B4, r2
    mov.b @r2, r0
    cmp/eq #0x1C, r0
    bf .L_0602887E
    bra .L_0602887E
    mov.b r10, @r13
.L_0602882E:
    mov r4, r0
    cmp/eq #0x1C, r0
    bf .L_06028840
    mov.l .L_ring_speed_06028898, r0
    mov.w @r0, r2
    mov.w @r12, r1
    add r2, r1
    bra .L_06028858
    mov.w r1, @r12
.L_06028840:
    mov.w @r12, r3
    mov #0x0, r2
    cmp/gt r4, r2
    addc r2, r4
    mov.l .L_ring_speed_06028898, r2
    shar r4
    mov.w @r2, r1
    add #0x1, r4
    muls.w r1, r4
    sts macl, r4
    add r4, r3
    mov.w r3, @r12
.L_06028858:
    jsr @r9
    nop
    mov.l .L_draw_initials_0602889C, r2
    jsr @r2
    nop
    bsr draw_ring
    nop
    mov.l .L_link_commands_call_060288A8, r2
    jsr @r2
    nop
    bsr letter_in_front
    nop
    tst r0, r0
    bt .L_0602887E
    mov.l .L_front_letter_060288B4, r2
    mov.b @r2, r0
    cmp/eq #0x1C, r0
    bf .L_0602887E
    mov.b r10, @r13
.L_0602887E:
    mov.l @(12, r15), r0
    add #0x10, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_ring_speed_06028898:
    .4byte ring_speed
.L_draw_initials_0602889C:
    .4byte draw_initials
.L_draw_ring_060288A0:
    .4byte draw_ring
.L_pool_060288A4:
    .4byte main_pads
.L_link_commands_call_060288A8:
    .4byte link_commands_call
.L_letter_taken_060288AC:
    .4byte letter_taken
.L_letter_to_place_060288B0:
    .4byte letter_to_place
.L_front_letter_060288B4:
    .4byte front_letter
