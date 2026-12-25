/* offroad_drag: CCE's 0604DC40-0604DD03
 * Drag from wheels on grass: r0 = the car; returns r4. */

/* Ultimate, slipstream:
 * The slipstream, DUSA's. Patch 31.
 *
 * A car in another's slipstream gets less drag (CCE 0604DB10, DUSA
 * 0602F5B6) while its tow timer runs; the timer starts when a car is
 * within 30 units ahead inside a window either side of straight ahead
 * (CCE 0604DE2C, DUSA 0602F4B4; the distance and the timer, 20 -> 30
 * ticks, are already converted). CCE retuned both: the air drag x0.30
 * for DUSA's x0.45 (0x4CCC and 0x7333 / 65536, measured in the running
 * game; earlier notes read them as x0.60 and x0.90), and the window
 * +-5 degrees (0x38E) for DUSA's +-10 (0x71C), so CCE's tow pulled harder
 * and was half as easy to catch. Both are DUSA's now (driving_model.md
 * rows 10 and 30).
 */

    .global offroad_drag
offroad_drag:
    /* == Ultimate: surfaces == */
    /* Off-road drag: r0 = car; returns r4; uses r1-r3, r7, r12 as CCE's did. */
    /* Its own space around the literal pool CCE placed inside it (0604DC92- */
    /* 0604DCD3, loaded by the code before it). */
    mov #0, r7
    mov #4, r3
    mov r0, r1
    add #CAR_SURFACE_1, r1  /* corners +0x4C..+0x58 */
    mov.l @r1, r2
    tst r3, r2
    mov r2, r12
    bt surfaces_d_c1
    add #1, r7
surfaces_d_c1:
    mov.l @(4, r1), r2
    tst r3, r2
    or r2, r12
    bt surfaces_d_c2
    add #1, r7
surfaces_d_c2:
    mov.l @(8, r1), r2
    tst r3, r2
    or r2, r12
    bt surfaces_d_c3
    add #1, r7
surfaces_d_c3:
    mov.l @(12, r1), r2
    tst r3, r2
    or r2, r12
    bt surfaces_d_c4
    add #1, r7
surfaces_d_c4:
    tst r7, r7  /* r7 = wheels on grass */
    bt surfaces_d_none
    mov.w .L_wpool_surfaces_d_hairpin, r1
    tst r1, r12
    bf surfaces_d_none  /* a wheel on DUSA's 10 ground */
    mov.l .L_pool_surfaces_d_mode, r1
    mov.b @r1, r1
    tst r1, r1
    bf surfaces_d_none
    mov.l @(CAR_KMH, r0), r2  /* km/h */
    mov.l .L_pool_surfaces_d_heavy, r1
    shll2 r2
    add r2, r1
    mov.l @r1, r4
    mov.w .L_wpool_surfaces_d_car, r1
    bra surfaces_d_by_car
    mov.b @(r0, r1), r2
.L_CAR_GEAR_0604DC92:
    .2byte CAR_GEAR
.L_CAR_TORQUE_CURVE_0604DC94:
    .2byte CAR_TORQUE_CURVE
.L_CAR_RPM_OVER_0604DC96:
    .2byte CAR_RPM_OVER
.L_CAR_DRIVE_FORCE_0604DC98:
    .2byte CAR_DRIVE_FORCE
.L_CAR_BRAKE_0604DC9A:
    .2byte CAR_BRAKE
.L_CAR_FRONT_BRAKE_0604DC9C:
    .2byte CAR_FRONT_BRAKE
.L_CAR_REAR_BRAKE_0604DC9E:
    .2byte CAR_REAR_BRAKE
.L_CAR_PITCH_0604DCA0:
    .2byte CAR_PITCH
.L_CAR_SLOPE_FORCE_0604DCA2:
    .2byte CAR_SLOPE_FORCE
.L_CAR_TOW_TIMER_0604DCA4:
    .2byte CAR_TOW_TIMER
.L_wpool_0604DCA6:
    /* == Ultimate: slipstream == */
    .2byte 0x7333  /* drag in the tow, 0.45 in 16.16; was 0x4CCC, 0.30 */
.L_CAR_DRAG_0604DCA8:
    .2byte CAR_DRAG
.L_wpool_0604DCAA:
    /* == Ultimate: surfaces == */
.L_wpool_surfaces_d_hairpin:
    .2byte 0x0100  /* was 0x0004, the old code's grass bit */
    .2byte 0x004C
.L_wpool_surfaces_d_car:
    .2byte CAR_GRASS_KIND
    .balign 4
.L_tuning_gear_ratios_0604DCB0:
    .4byte tuning_gear_ratios
.L_pool_0604DCB4:
    .4byte 0x00019999
.L_divide_fixed_0604DCB8:
    .4byte divide_fixed
.L_pool_0604DCBC:
    .4byte 0x00000101
.L_pool_0604DCC0:
    .4byte 0x0B400000
.L_pool_0604DCC4:
    .4byte 0x07800000
.L_pool_0604DCC8:
    .4byte 0x06400000
.L_sine_0604DCCC:
    .4byte sine
.L_tuning_air_drag_0604DCD0:
    .4byte tuning_air_drag
.L_pool_0604DCD4:
    /* == Ultimate: surfaces == */
.L_pool_surfaces_d_mode:
    .4byte SHARED_HELD_BUTTONS_CODE
.L_pool_surfaces_d_heavy:
    .4byte tuning_grass_drag_heavy
    /* == Ultimate: surfaces == */
surfaces_d_by_car:
    tst r2, r2
    bt surfaces_d_wheels
    mov #1, r1
    cmp/eq r1, r2
    bf surfaces_d_none  /* 2: no off-road drag */
    rts
    shll r4  /* 1: heavy x 2 */
surfaces_d_wheels:
    mov #2, r1
    cmp/gt r1, r7
    bt surfaces_d_three
    shar r4  /* 1-2 wheels: heavy / 4 */
surfaces_d_three:
    rts
    shar r4  /* 3-4 wheels: heavy / 2 */
surfaces_d_none:
    rts
    mov #0, r4
    add r2, r3
    mov.l @r3, r4
    rts
    shll r4
.L_wpool_0604DD02:
    .2byte 0xFFFF
