/* speed_in_unit, speed_unit_sign: ours, not in CCE
 * Options > ULTIMATE SETTINGS > SPEED: the speedometer in km/h or mph. */

/* The speed to show, r0, of a speed in km/h, r4 (16 bits). Uses r2 and MACL. */
    .global speed_in_unit
speed_in_unit:
    mov.l .L_speed_unit, r2
    mov.b @r2, r2
    tst r2, r2
    bt/s .L_speed_unit_kmh
    extu.w r4, r0
    mov.l .L_speed_unit_mile, r2
    mul.l r2, r0
    mov.l .L_speed_unit_half, r2
    sts macl, r0
    add r2, r0
    shlr16 r0
.L_speed_unit_kmh:
    rts
    nop
/* r4, the km/h sign's cells, moved on to the mph sign's when that is the unit. Uses r2. */
    .global speed_unit_sign
speed_unit_sign:
    mov.l .L_speed_unit, r2
    mov.b @r2, r2
    tst r2, r2
    bt .L_speed_unit_sign_kmh
    add #(SIGN_MPH - SIGN_KMH), r4
.L_speed_unit_sign_kmh:
    rts
    nop
    .balign 4
.L_speed_unit:
    .4byte SHARED_SPEED_UNIT
.L_speed_unit_mile:
    .4byte 0x00009F13  /* 1 / 1.609344, 16 bits after the point */
.L_speed_unit_half:
    .4byte 0x00008000
