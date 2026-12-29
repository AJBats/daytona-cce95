/* tween: ours, not in CCE
 * Even motion on a 50 Hz Saturn. A race takes 30 steps a second there and shows 25 pictures, so every fifth picture is two
 * steps from the last (src/main/main/pal_step.s). Each is drawn between the last two steps instead, all of them 1.2 steps
 * apart: main_tween says where.
 *
 * Before a step the camera's and the cars' places and angles are noted. While the view is drawn they stand between those
 * and the new ones, and then they get their own back, so nothing that drives, times or records sees the difference. The
 * sky goes with the camera, which keeps its place between until the commands are linked. A computer's car stands
 * there only as it is drawn, by the CPU that draws it. That is for one-player races, the replay and CCE's attract.
 * The computer's cars step after the view is drawn, and not at all while the game is paused. Then their notes stay the
 * ones before their last step, so a car that hasn't stepped since the last picture is drawn where it is (TWEEN_AI_NEW).
 *
 * With two players the views are drawn before the step, so the last step is the one before it, and its notes are
 * TWEEN_BEFORE. The cars drive as soon as both views are drawn, so there the cameras get their own places back too, and the
 * sky is moved with the ones they had.
 *
 * What moves TWEEN_FAR or more in a step, a cut to another camera or a car put somewhere else, is drawn where it is. */

    .set TWEEN_FAR, 0x80000  /* metres, 16.16 */
    .set TWEEN_TURN, 0x1000  /* the same for an angle: 22.5 degrees */
    .set TWEEN_RECORD, 0x14  /* a note: three longs of place, three words of angles */
    .set TWEEN_RECORDS, 0x4  /* the cameras and the players' cars: .L_tween_records */

    .balign 4
tween_note:  /* before each step: the cameras and the players' cars. Uses r0-r7 */
    mov.l .L_tween_ai_stepped, r1  /* the cars' steps since the step before this one */
    mov.b @r1, r0
    mov.b r0, @(1, r1)
    mov #0x0, r0
    mov.b r0, @r1
    mov.l .L_tween_at, r0
    mov.b @r0, r0
    tst r0, r0
    bt .L_tween_note_out
    mov.l .L_tween_seen, r6
    mov r6, r5
    mov.l .L_tween_before, r7
    mov #TWEEN_RECORDS * TWEEN_RECORD / 4, r4
.L_tween_note_keep:
    mov.l @r5+, r0
    mov.l r0, @r7
    dt r4
    bf/s .L_tween_note_keep
    add #0x4, r7
    mova .L_tween_records, r0
    mov r0, r7
    mov #TWEEN_RECORDS, r4
.L_tween_note_next:
    mov.l @r7+, r5
    mov.l @(0, r5), r0
    mov.l r0, @(0, r6)
    mov.l @(4, r5), r0
    mov.l r0, @(4, r6)
    mov.l @(8, r5), r0
    mov.l r0, @(8, r6)
    mov.l @(12, r5), r0
    mov.l r0, @(12, r6)
    mov.w @(16, r5), r0
    mov.w r0, @(16, r6)
    dt r4
    bf/s .L_tween_note_next
    add #TWEEN_RECORD, r6
.L_tween_note_out:
    rts
    nop

tween_ai_cars_step:  /* ai_cars_step, with the computer's cars noted before it */
    sts.l pr, @-r15
    bsr tween_ai_note
    nop
    mov.l .L_tween_ai_cars_step, r0
    jmp @r0
    lds.l @r15+, pr

tween_ai_cars_step_two_player:  /* the same for a linked race's */
    sts.l pr, @-r15
    bsr tween_ai_note
    nop
    mov.l .L_tween_ai_cars_step_two_player, r0
    jmp @r0
    lds.l @r15+, pr

tween_ai_note:  /* the computer's cars. Uses r0-r3 */
    mov.l .L_tween_at, r0
    mov.b @r0, r0
    tst r0, r0
    bt .L_tween_ai_go
    mov.l .L_tween_ai_stepped, r1
    mov #0x1, r0
    mov.b r0, @r1
    mov.l .L_tween_ai_first, r1
    mov.l @r1, r1
    mov.l .L_tween_ai_count, r2
    mov.b @r2, r2
    bra .L_tween_ai_any
    extu.b r2, r2
.L_tween_ai_next:
    mov.w .L_tween_ai_place, r3
    add r1, r3
    mov.l @(0, r1), r0
    mov.l r0, @(0, r3)
    mov.l @(4, r1), r0
    mov.l r0, @(4, r3)
    mov.l @(8, r1), r0
    mov.l r0, @(8, r3)
    mov.l .L_tween_ai_cars, r3
    mov r1, r0
    sub r3, r0
    shlr2 r0
    shlr2 r0
    shlr r0
    mov.l .L_tween_ai_seen, r3
    add r0, r3
    mov.l @(12, r1), r0
    mov.l r0, @(0, r3)
    mov.w @(16, r1), r0
    mov.w r0, @(4, r3)
    mov.w .L_tween_ai_next_car, r0
    mov.l @(r0, r1), r1
    add #-0x1, r2
.L_tween_ai_any:
    tst r2, r2
    bf .L_tween_ai_next
.L_tween_ai_go:
    rts
    nop
.L_tween_ai_place:
    .2byte 0x00D4
.L_tween_ai_next_car:
    .2byte 0x0084

    .balign 4
tween_draw_ai_car:  /* draw_ai_car, r4 and r5 its own; r4 is as it leaves it */
    mov.l .L_tween_at, r0
    mov.b @r0, r0
    tst r0, r0
    bt .L_tween_draw_own
    mov.l .L_tween_ai_new, r0
    mov.b @r0, r0
    tst r0, r0
    bf .L_tween_draw
.L_tween_draw_own:
    mov.l .L_tween_draw_ai_car, r0
    jmp @r0
    nop
.L_tween_draw:
    sts.l pr, @-r15
    mov.l r5, @-r15
    mov.l r4, @-r15
    add #-TWEEN_RECORD, r15
    mov r5, r6
    add #0x6A, r6
    add #0x6A, r6
    mov.l .L_tween_ai_cars, r1
    mov r5, r7
    sub r1, r7
    shlr2 r7
    shlr2 r7
    shlr r7
    mov.l .L_tween_ai_seen, r1
    add r1, r7
    bsr tween_in
    mov r15, r4
    mov.l @(TWEEN_RECORD, r15), r4
    mov.l .L_tween_draw_ai_car, r0
    jsr @r0
    nop
    mov.l r4, @(TWEEN_RECORD, r15)
    mov.l @(TWEEN_RECORD + 4, r15), r5
    bsr tween_out
    mov r15, r4
    add #TWEEN_RECORD, r15
    mov.l @r15+, r4
    mov.l @r15+, r5
    lds.l @r15+, pr
    rts
    nop

tween_view:  /* draw_view with the camera and the players' cars between two steps */
    sts.l pr, @-r15
    bsr tween_all_in
    mov #0x0, r4
    mov.l .L_tween_draw_view, r0
    jsr @r0
    nop
    bsr tween_cars_out
    nop
    mov.l .L_tween_camera_away, r1
    mov #0x1, r0
    lds.l @r15+, pr
    rts
    mov.b r0, @r1

tween_view_two_player_start:  /* before the slave starts on its view; keeps r4 and r5 */
    sts.l pr, @-r15
    mov.l r4, @-r15
    mov.l r5, @-r15
    bsr tween_all_in
    mov #TWEEN_RECORDS * TWEEN_RECORD, r4
    mov.l @r15+, r5
    mov.l @r15+, r4
    lds.l @r15+, pr
    rts
    nop

tween_view_two_player:  /* the master's view, then the slave done: all have their own places back */
    sts.l pr, @-r15
    mov.l .L_tween_draw_view_two_player, r0
    jsr @r0
    nop
    mov.l .L_tween_wait_slave, r0
    jsr @r0
    nop
    bsr tween_cars_out
    nop
    bsr tween_cameras_swap
    nop
    lds.l @r15+, pr
    rts
    nop

tween_far_background:  /* far_background_step with two players: the sky with the views that were drawn */
    sts.l pr, @-r15
    bsr tween_cameras_swap
    nop
    mov.l .L_tween_far_background_step, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    bra tween_cameras_swap
    nop

tween_all_in:  /* all four in. r4 = the notes: 0 TWEEN_SEEN, TWEEN_RECORDS * TWEEN_RECORD TWEEN_BEFORE */
    sts.l pr, @-r15
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mova .L_tween_records, r0
    mov r0, r12
    mov.l .L_tween_seen, r13
    add r4, r13
    mov.l .L_tween_own, r11
    mov #TWEEN_RECORDS, r14
.L_tween_all_in_next:
    mov.l @r12+, r5
    mov r13, r6
    mov r13, r7
    add #0xC, r7
    bsr tween_in
    mov r11, r4
    add #TWEEN_RECORD, r11
    dt r14
    bf/s .L_tween_all_in_next
    add #TWEEN_RECORD, r13
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    nop

tween_cars_out:  /* the players' cars */
    sts.l pr, @-r15
    mov.l .L_tween_cars, r5
    mov.l .L_tween_own, r4
    bsr tween_out
    add #TWEEN_RECORD, r4
    mov.l .L_tween_car_2, r5
    mov.l .L_tween_own, r4
    bsr tween_out
    add #2 * TWEEN_RECORD, r4
    lds.l @r15+, pr
    rts
    nop

tween_cameras_swap:  /* both cameras: their places against the ones in TWEEN_OWN */
    sts.l pr, @-r15
    mov.l .L_tween_cameras, r5
    mov.l .L_tween_own, r4
    bsr tween_swap
    nop
    mov.l .L_tween_camera_2, r5
    mov.l .L_tween_own, r4
    lds.l @r15+, pr
    add #3 * TWEEN_RECORD, r4
tween_swap:  /* r5 = a record, r4 = where the other places are */
    mov #0x4, r3
.L_tween_swap_next:
    mov.l @r5, r0
    mov.l @r4, r1
    mov.l r1, @r5
    mov.l r0, @r4
    add #0x4, r5
    dt r3
    bf/s .L_tween_swap_next
    add #0x4, r4
    mov.w @r5, r0
    mov.w @r4, r1
    mov.w r1, @r5
    rts
    mov.w r0, @r4

tween_camera_back:  /* before the commands are linked, the slave done: the cameras' own places */
    mov.l .L_tween_camera_away, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_tween_camera_out
    mov #0x0, r0
    bra tween_cameras_swap
    mov.b r0, @r1
.L_tween_camera_out:
    rts
    nop

    .balign 4
.L_tween_at:
    .4byte main_tween
.L_tween_seen:
    .4byte TWEEN_SEEN
.L_tween_own:
    .4byte TWEEN_OWN
.L_tween_records:
.L_tween_cameras:
    .4byte CAMERAS
.L_tween_cars:
    .4byte CARS
.L_tween_car_2:
    .4byte CAR_2
.L_tween_camera_2:
    .4byte CAMERA_2
.L_tween_before:
    .4byte TWEEN_BEFORE
.L_tween_draw_view_two_player:
    .4byte draw_view_two_player
.L_tween_wait_slave:
    .4byte main_wait_slave
.L_tween_far_background_step:
    .4byte far_background_step
.L_tween_camera_away:
    .4byte TWEEN_CAMERA_AWAY
.L_tween_draw_view:
    .4byte draw_view
.L_tween_draw_ai_car:
    .4byte draw_ai_car
.L_tween_ai_cars_step:
    .4byte ai_cars_step
.L_tween_ai_cars_step_two_player:
    .4byte ai_cars_step_two_player
.L_tween_ai_first:
    .4byte AI_CARS_FIRST
.L_tween_ai_count:
    .4byte AI_CAR_COUNT
.L_tween_ai_cars:
    .4byte AI_CARS
.L_tween_ai_stepped:
    .4byte TWEEN_AI_STEPPED
.L_tween_ai_new:
    .4byte THROUGH + TWEEN_AI_NEW
.L_tween_ai_seen:
    .4byte TWEEN_AI_SEEN

/* Puts a record between a note and itself. r5 = the record (a camera or a car), r6 = the note's place, r7 = its angles,
 * r4 = where the record's own go. Keeps r8-r14. */
tween_in:
    mov.l @(0, r5), r0
    mov.l r0, @(0, r4)
    mov.l @(4, r5), r0
    mov.l r0, @(4, r4)
    mov.l @(8, r5), r0
    mov.l r0, @(8, r4)
    mov.l @(12, r5), r0
    mov.l r0, @(12, r4)
    mov.w @(16, r5), r0
    mov.w r0, @(16, r4)
    mov.l r8, @-r15
    mov.l r9, @-r15
    mov.l r10, @-r15
    mov.l .L_tween_in_at, r0
    mov.b @r0, r0
    add #-0x1, r0
    mov.l .L_tween_in_fifth, r1
    mul.l r1, r0
    sts macl, r10  /* how far to go, 0 to 4 fifths of 65536 */
    mov.l .L_tween_in_far, r9
    mov r5, r2
    mov r6, r3
    mov #0x3, r1
.L_tween_in_far_next:
    mov.l @r2+, r0
    mov.l @r3+, r8
    sub r8, r0
    add r9, r0
    mov r9, r8
    shll r8
    cmp/hs r8, r0
    bt .L_tween_in_out
    dt r1
    bf .L_tween_in_far_next
    mov r5, r2
    mov #0x3, r1
.L_tween_in_place:
    mov.l @r6+, r8
    mov.l @r2, r0
    sub r8, r0
    dmuls.l r10, r0
    sts mach, r3
    sts macl, r0
    xtrct r3, r0
    add r8, r0
    mov.l r0, @r2
    dt r1
    bf/s .L_tween_in_place
    add #0x4, r2
    mov.w .L_tween_in_turn, r9
    mov #0x3, r1
.L_tween_in_angle:
    mov.w @r7+, r8
    mov.w @r2, r0
    sub r8, r0
    exts.w r0, r0
    mov r0, r3
    add r9, r3
    shlr r3
    cmp/hs r9, r3
    bt .L_tween_in_keep
    mul.l r10, r0
    sts macl, r0
    shlr16 r0
    add r8, r0
    mov.w r0, @r2
.L_tween_in_keep:
    dt r1
    bf/s .L_tween_in_angle
    add #0x2, r2
.L_tween_in_out:
    mov.l @r15+, r10
    mov.l @r15+, r9
    rts
    mov.l @r15+, r8
.L_tween_in_turn:
    .2byte TWEEN_TURN
    .balign 4
.L_tween_in_at:
    .4byte main_tween
.L_tween_in_fifth:
    .4byte 0x3333
.L_tween_in_far:
    .4byte TWEEN_FAR

tween_out:  /* gives a record its own back: r5 = the record, r4 = where they are */
    mov.l @(0, r4), r0
    mov.l r0, @(0, r5)
    mov.l @(4, r4), r0
    mov.l r0, @(4, r5)
    mov.l @(8, r4), r0
    mov.l r0, @(8, r5)
    mov.l @(12, r4), r0
    mov.l r0, @(12, r5)
    mov.w @(16, r4), r0
    rts
    mov.w r0, @(16, r5)
    .balign 4
