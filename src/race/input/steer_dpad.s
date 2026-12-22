/* steer_dpad: CCE's 060370A0-060371FF
 * Steering by d-pad: ramps CAR_STEER_RAW toward full lock at the HANDLING option's rate, and to
 * the centre at once when let go. */

/* Ultimate, steering:
 * Digital-pad steering ramp (CCE 060370A0) converted from DUSA 0602FDA4.
 * DUSA, 20 Hz:  steer += (+-112 - steer) / 7
 * 30 Hz equivalent keeps (6/7)^(2/3) = 0.902 of the gap per tick -> divisor 10.
 * CCE picks the divisor from car field +0x1C9, the Options HANDLING setting
 * (SLOW / NORMAL / QUICK = 22 / 16 / 10). NORMAL is now DUSA's, and SLOW and
 * QUICK keep CCE's spacing around it (x 22/16 and x 10/16): 14 / 10 / 6.
 * The 3D pad's stick (CCE 06037364) is patches/stick.s's, with these divisors.
 */

    .global steer_dpad
steer_dpad:
    mov.l .L_KEYS_LEFT_060370FC, r2
    add r13, r2
    mov.w @r2, r2
    tst r1, r2
    bt .L_06037134
    mov #0x0, r7
    mov #0x1, r5
    mov.w .L_CAR_RIGHT_PRESSED_060370EA, r3
    mov.l r7, @(r0, r3)
    mov.w .L_CAR_LEFT_PRESSED_060370EC, r3
    mov.l r5, @(r0, r3)
    mov.w .L_CAR_STEER_RAW_060370EE, r3
    mov.l @(r0, r3), r8
    cmp/pl r8
    bf .L_060370C8
    mov #-0x32, r7
    shar r8
    cmp/gt r8, r7
    bt .L_06037126
    mov #0x0, r8
.L_060370C8:
    mov.l .L_pool_06037100, r7
    sub r8, r7
    mov.l r1, @-r15
    mov.l r3, @-r15
    sts.l pr, @-r15
    mov r7, r1
    mov.w .L_CAR_HANDLING_060370F0, r3
    add r0, r3
    mov.b @r3, r3
    tst r3, r3
    bt .L_06037108
    mov #0x1, r0
    cmp/eq r0, r3
    bt .L_06037114
    mov.l .L_pool_06037104, r0
    bra .L_06037116
    nop
.L_CAR_RIGHT_PRESSED_060370EA:
    .2byte CAR_RIGHT_PRESSED
.L_CAR_LEFT_PRESSED_060370EC:
    .2byte CAR_LEFT_PRESSED
.L_CAR_STEER_RAW_060370EE:
    .2byte CAR_STEER_RAW
.L_CAR_HANDLING_060370F0:
    .2byte CAR_HANDLING
.L_wpool_060370F2:
    .2byte 0x0000
    .balign 4
.L_pool_060370F4:
    .4byte 0x00000098
.L_pool_060370F8:
    .4byte 0x00000094
.L_KEYS_LEFT_060370FC:
    .4byte KEYS_LEFT
.L_pool_06037100:
    /* == Ultimate: steering == */
    .4byte 0xFFFFFF90  /* left target -134 -> -112 */
.L_pool_06037104:
    /* == Ultimate: steering == */
    .4byte 0x00000006  /* left divisor, QUICK */
.L_06037108:
    mov.l .L_pool_06037110, r0
    bra .L_06037116
    nop
.L_wpool_0603710E:
    .2byte 0x0000
    .balign 4
.L_pool_06037110:
    /* == Ultimate: steering == */
    .4byte 0x0000000E  /* left divisor, SLOW */
.L_06037114:
    mov.l .L_pool_0603712C, r0
.L_06037116:
    mov.l .L_divide_int_06037130, r3
    jsr @r3
    nop
    add r1, r8
    lds.l @r15+, pr
    mov.l @r15+, r3
    mov.l @r15+, r1
    mov r14, r0
.L_06037126:
    bra .L_060371FC
    mov.l r8, @(r0, r3)
.L_wpool_0603712A:
    .2byte 0x0000
    .balign 4
.L_pool_0603712C:
    /* == Ultimate: steering == */
    .4byte 0x0000000A  /* left divisor, NORMAL */
.L_divide_int_06037130:
    .4byte divide_int
.L_06037134:
    mov.l .L_KEYS_RIGHT_06037188, r2
    add r13, r2
    mov.w @r2, r2
    extu.w r2, r2
    tst r1, r2
    bt .L_060371C0
    mov #0x0, r7
    mov #0x1, r5
    mov.w .L_CAR_LEFT_PRESSED_06037180, r3
    mov.l r7, @(r0, r3)
    mov.w .L_CAR_RIGHT_PRESSED_06037182, r3
    mov.l r5, @(r0, r3)
    mov.w .L_CAR_STEER_RAW_06037184, r3
    mov.l @(r0, r3), r8
    cmp/pz r8
    bt .L_0603715E
    mov #0x32, r7
    shar r8
    cmp/gt r7, r8
    bt .L_060371B2
    mov #0x0, r8
.L_0603715E:
    mov.l .L_pool_0603718C, r7
    sub r8, r7
    mov.l r1, @-r15
    mov.l r3, @-r15
    sts.l pr, @-r15
    mov r7, r1
    mov.w .L_CAR_HANDLING_06037186, r3
    add r0, r3
    mov.b @r3, r3
    tst r3, r3
    bt .L_06037194
    mov #0x1, r0
    cmp/eq r0, r3
    bt .L_060371A0
    mov.l .L_pool_06037190, r0
    bra .L_060371A2
    nop
.L_CAR_LEFT_PRESSED_06037180:
    .2byte CAR_LEFT_PRESSED
.L_CAR_RIGHT_PRESSED_06037182:
    .2byte CAR_RIGHT_PRESSED
.L_CAR_STEER_RAW_06037184:
    .2byte CAR_STEER_RAW
.L_CAR_HANDLING_06037186:
    .2byte CAR_HANDLING
    .balign 4
.L_KEYS_RIGHT_06037188:
    .4byte KEYS_RIGHT
.L_pool_0603718C:
    /* == Ultimate: steering == */
    .4byte 0x00000070  /* right target 134 -> 112 */
.L_pool_06037190:
    /* == Ultimate: steering == */
    .4byte 0x00000006  /* right divisor, QUICK */
.L_06037194:
xref_06037194:
    mov.l .L_pool_0603719C, r0
    bra .L_060371A2
    nop
.L_wpool_0603719A:
    .2byte 0x0000
    .balign 4
.L_pool_0603719C:
    /* == Ultimate: steering == */
    .4byte 0x0000000E  /* right divisor, SLOW */
.L_060371A0:
    mov.l .L_pool_060371B8, r0
.L_060371A2:
    mov.l .L_divide_int_060371BC, r3
    jsr @r3
    nop
    add r1, r8
    lds.l @r15+, pr
    mov.l @r15+, r3
    mov.l @r15+, r1
    mov r14, r0
.L_060371B2:
    bra .L_060371FC
    mov.l r8, @(r0, r3)
.L_wpool_060371B6:
    .2byte 0x0000
    .balign 4
.L_pool_060371B8:
    /* == Ultimate: steering == */
    .4byte 0x0000000A  /* right divisor, NORMAL */
.L_divide_int_060371BC:
    .4byte divide_int
.L_060371C0:
    mov.w .L_CAR_STEER_RAW_060371DC, r3
    mov.l @(r0, r3), r4
    tst r4, r4
    bt .L_060371FC
    cmp/pl r4
    bt/s .L_060371DE
    mov r4, r6
    mov #-0x68, r8
    mov #-0x7, r7
    cmp/ge r8, r6
    bt .L_060371D6
.L_060371D6:
    sub r6, r4
    bra .L_060371E8
    nop
.L_CAR_STEER_RAW_060371DC:
    .2byte CAR_STEER_RAW
.L_060371DE:
    mov #0x68, r8
    mov #0x7, r7
    cmp/ge r6, r8
    bt .L_060371E6
.L_060371E6:
    sub r6, r4
.L_060371E8:
    mov.l r4, @(r0, r3)
    mov.w .L_CAR_LEFT_PRESSED_060371F8, r3
    mov #0x0, r7
    mov.l r7, @(r0, r3)
    mov.w .L_CAR_RIGHT_PRESSED_060371FA, r3
    mov.l r7, @(r0, r3)
    bra .L_060371FC
    nop
.L_CAR_LEFT_PRESSED_060371F8:
    .2byte CAR_LEFT_PRESSED
.L_CAR_RIGHT_PRESSED_060371FA:
    .2byte CAR_RIGHT_PRESSED
.L_060371FC:
    rts
    nop
