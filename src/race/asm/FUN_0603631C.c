/* FUN_0603631C  0x0603631C-0x060366EB  (generated naked asm shim) */

/* Ultimate, edit_keys (from DaytonaDecompV2 patches/edit_keys.s):
 * EDIT, the fifth type on Options > KEY CONFIG (tools/options_keys.py): TYPE
 * E's layout with the player's own jobs for some buttons. Assembled into
 * patches/edit_keys.patch by tools/mkpatch.py.
 *
 * A layout is kept per player and device (as the page counts them: 0 pad,
 * 1 Arcade Racer or Mission Stick, 2 3D pad) at 002FE7C2 + 5 x (3 x player +
 * device), in the save (patches/save_ext.s, docs/backup.md): a job code each
 * for A, B, C, X, Y, Z, L, R, up and down (the Arcade Racer's paddles), 4
 * bits, high nibble first, 0 for TYPE E's job. The codes: 1 NOT USED, 2
 * ACCEL, 3 BRAKE, 4 SHIFT UP, 5 SHIFT DOWN, 6-9 GEAR 1-4, 10 UP VIEW, 11 DOWN
 * VIEW, 12-15 VIEW 1-4.
 *
 * The race starts from TYPE E's tables, as for any type, then each button
 * with a job of its own leaves the job it had and joins the new one:
 * - the driving masks, which car setup's key fill (06034D90) copies into the
 *   key config (+0x14 shift up, +0x16 shift down, +0x18 gas, +0x1A brake,
 *   +0x1C-0x22 gears 1-4). For an analog pad the steering masks are cleared,
 *   so EDIT steers with the stick (TYPE E alone steered the 3D pad with its
 *   d-pad), and the pedal triggers follow the jobs: gas on R unless only L
 *   has it, brake on L unless only R has it (the fill knows only CCE's own
 *   two arrangements);
 * - the camera keys, which 0602FB94 copies for the player (06051FAC + 116 x
 *   player + 74: views 1-4, or 0, 0, up view, down view). Views 1-4 win if
 *   any button has one; then view 1's word is never 0, as the camera takes
 *   0 there for up and down.
 *
 * Cave: CCE's analog core step (patches/wheel.s), after the steering choice.
 */

/* Ultimate, steering_choice (from DaytonaDecompV2 patches/steering_choice.s):
 * STEERING : AUTO / WHEEL / STICK, per player (Options > KEY CONFIG): which
 * analog steering a car gets, whatever device it comes in on. Assembled
 * into patches/steering_choice.patch by tools/mkpatch.py.
 *
 * Car setup (0603514C) gives each car its device in +0x16A from the port's
 * SMPC ID: 0 pad, 1 Arcade Racer wheel, 2 the 3D pad and other analog pads.
 * The device decides the inputs: the key table (06034D90), the input step
 * (06036D06: the wheel's buttons, or the 3D pad's analog triggers), the
 * grid's pedals (0603749E) and rpm chase (06039952). All of that stays.
 * Four readers decide the steering, DUSA's analog model (patches/wheel.s)
 * for 1 against the stick's (patches/stick.s) for 2:
 * - the steering itself, which the wheel's input step (06036D7C) and the
 *   stick's (06036DA6) each call last;
 * - the rotation gains, at car init (060353EA);
 * - the high-speed grip loss (wheel.s hs_select);
 * - the front term's slope (patches/rotation_atan.s).
 * They now ask steer_model: the device's own steering, or the player's
 * choice (002FE7C0 + player, patches/save_ext.s, kept in the save) when it
 * isn't AUTO. So a USB wheel on a 3D pad adapter, its pedals the triggers,
 * can steer as the Arcade Racer does with WHEEL, and the Arcade Racer can
 * take the stick's steering with STICK. A pad has no analog steering: the
 * choice doesn't apply.
 *
 * Cave: CCE's analog core step (patches/wheel.s), after the grip loss.
 * steer_model stays at 06036400: wheel.s and rotation_atan.s call it there.
 */

int FUN_0603631C(void) asm {
        /* == Ultimate: wheel == */
        /* DUSA's analog gains in CCE's units, x 8/27 (patch 7): the Hornet front */
        /* 0x10C0 -> 0x4F7, rear 0xF80 -> 0x498. DUSA has no counterparts for CCE's */
        /* other cars, so each keeps its CCE ratio to the Hornet, as for the pad's */
        /* (tools/car_rescale.py): CCE value x 0x4F7 / 0x3A0 (front), x 0x498 / */
        /* 0x3A0 (rear). Per car: front, rear. */
    .L_wpool_wheel_wheel_gains:
        .2byte 0x04F7  /* 0 Hornet */
        .2byte 0x0498
        .2byte 0x054F  /* 1 */
        .2byte 0x04E9
        .2byte 0x05FE  /* 2 */
        .2byte 0x058B
        .2byte 0x04F7  /* 3 */
        .2byte 0x0498
        .2byte 0x0565  /* 4 */
        .2byte 0x046F
        .2byte 0x057A  /* 5 */
        .2byte 0x0512
        .2byte 0x03F0  /* 6 */
        .2byte 0x03A5
        .2byte 0x05FE  /* 7 */
        .2byte 0x0656
        .2byte 0x0838  /* 8 */
        .2byte 0x08DF
        .2byte 0x057A  /* 9 */
        .2byte 0x0512
        .2byte 0x0996  /* 10 */
        .2byte 0x08DF
        .2byte 0x057A  /* 11 */
        .2byte 0x0512
        .2byte 0x050D  /* 12 */
        .2byte 0x0526
        .2byte 0x050D  /* 13 */
        .2byte 0x0526
        /* From the core step's start (r0 = r14 = car, r7 = the grip-loss timer */
        /* +0x176, r10 = slip rate +0x44, r11 = 0x18E, the countdown's field). */
        /* DUSA's analog grip loss (0602D08A), 20 Hz: if the timer is out, km/h >= */
        /* 260, |slip angle| <= 0x300 and |slip rate| > 0x2E0: n = clamp(excess, 4, */
        /* 15). Then while n > 0: n -= 1 (3 while +0x11C < 0), grip *= (15 - n)/15. */
        /* The pad's: km/h >= 240, +0x40 set, grip <= 0x6800, |slip rate| > 0x2F8, */
        /* n up to 10, -3 while +0x11C = 0, divisor 10. At 30 Hz as the pad's is */
        /* (patches/high_speed_grip_loss.s): slip rate x 2/3 (0x1EB), counts and */
        /* divisor x 3/2 (6 to 22, 22.5). Neither DUSA core floors n at 0, so a */
        /* countdown that ends below 0 gives a last tick over 1 (16/15 or 17/15, */
        /* 23.5/22.5 or 24.5/22.5 here). The flag in +0x30 is CCE's, as in the pad's. */
    wheel_hs_select:
        bsr steering_choice_steer_model  /* steer_model (patches/steering_choice.s): T for the wheel's */
        nop
        bt/s wheel_hs_wheel
        mov r14, r0  /* the car again */
        cmp/pl r7
        bf wheel_hs_pad_onset
        bra .L_06035FD0  /* the pad's countdown */
        nop
    wheel_hs_pad_onset:
        bra DAT_06035F5A  /* the pad's onset */
        nop
    wheel_hs_wheel:
        cmp/pl r7
        bt wheel_hs_count
        mov.l @(52, r0), r7  /* km/h */
        mov.w .L_wpool_wheel_hs_kmh, r8
        cmp/gt r7, r8
        bt wheel_hs_count
        mov.w .L_wpool_wheel_slip_angle, r2
        mov.l @(r0, r2), r9
        mov.w .L_wpool_wheel_hs_angle, r5
        neg r5, r6
        cmp/gt r5, r9
        bt wheel_hs_count
        cmp/gt r9, r6
        bt wheel_hs_count
        mov.w .L_wpool_wheel_hs_rate, r3
        neg r3, r4
        mov r10, r8
        cmp/gt r3, r10
        bt wheel_hs_over
        cmp/ge r4, r10
        bt wheel_hs_count
        neg r8, r8
    wheel_hs_over:
        sub r3, r8  /* the excess */
        mov #6, r1
        cmp/gt r1, r8
        bt wheel_hs_cap
        bra wheel_hs_onset
        mov r1, r8
    wheel_hs_cap:
        mov #22, r2
        cmp/gt r8, r2
        bt wheel_hs_onset
        mov r2, r8
    wheel_hs_onset:
        mov.l @(48, r0), r1
        mov #2, r3
        or r3, r1
        mov.l r1, @(48, r0)
        mov.w r8, @(r0, r11)
    wheel_hs_count:
        mov.w @(r0, r11), r3
        cmp/pl r3
        bf wheel_hs_none
        mov.w .L_wpool_wheel_rear_field, r1  /* +0xC4, DUSA's +0x11C */
        mov.l @(r0, r1), r4
        cmp/pz r4
        bt wheel_hs_one
        add #-2, r3
    wheel_hs_one:
        add #-1, r3
        mov.l @(48, r0), r2
        mov #2, r4
        or r4, r2
        mov.l r2, @(48, r0)
        mov.w r3, @(r0, r11)
        mov.l .L_pool_wheel_hs_divisor, r4
        bra DAT_06035FF4  /* the pad's grip scaling, with this divisor */
        nop
    wheel_hs_none:
        bra .L_06036026
        nop
    .L_wpool_wheel_hs_kmh:
        .2byte 0x0104
    .L_wpool_wheel_slip_angle:
        .2byte 0x0068
    .L_wpool_wheel_hs_angle:
        .2byte 0x0300
    .L_wpool_wheel_hs_rate:
        .2byte 0x01EB  /* 0x2E0 x 2/3 */
    .L_wpool_wheel_rear_field:
        .2byte 0x00C4
        nop  /* align */
    .L_pool_wheel_hs_divisor:
        .4byte 0x00168000  /* 22.5 */
        /* == Ultimate: steering_choice == */
    steering_choice_gains_hook:
        mov.l r0, @-r15
        sts.l pr, @-r15
        bsr steering_choice_steer_model
        nop
        lds.l @r15+, pr
        mov r0, r4
        mov.l @r15+, r0
        mov.l .L_pool_steering_choice_gh_back, r1
        jmp @r1
        nop
    .L_pool_steering_choice_gh_back:
        .4byte DAT_060353EE
        /* == Ultimate: steering_choice == */
        /* GBR = car. r0: 1 the wheel's steering, 2 the stick's, 0 none (a pad); */
        /* T set for the wheel's. Everything else kept. */
    steering_choice_steer_model:
        mov.w @(362, gbr), r0  /* +0x16A, the device */
        tst r0, r0
        bt steering_choice_sm_out  /* a pad */
        mov.l r1, @-r15
        mov.l r0, @-r15  /* the device */
        mov.b @(18, gbr), r0  /* the player */
        mov.l .L_pool_steering_choice_sm_choice, r1
        mov.b @(r0, r1), r1  /* 0 AUTO, 1 WHEEL, 2 STICK */
        mov r1, r0
        add #-1, r0
        shlr r0
        tst r0, r0  /* a choice: 1 or 2 */
        mov.l @r15+, r0  /* the device, for AUTO */
        bf steering_choice_sm_pop
        mov r1, r0  /* the choice */
    steering_choice_sm_pop:
        mov.l @r15+, r1
    steering_choice_sm_out:
        rts
        cmp/eq #1, r0
        /* The wheel's and the stick's input steps call here for their steering */
        /* (r0 = r14 = car, r13 = the key config), and go on to the chosen one. */
    steering_choice_steer_dispatch:
        sts.l pr, @-r15
        bsr steering_choice_steer_model
        nop
        lds.l @r15+, pr
        bt/s steering_choice_sd_wheel
        mov r14, r0
        mov.l .L_pool_steering_choice_sd_stick, r12
        jmp @r12
        nop
    steering_choice_sd_wheel:
        mov.l .L_pool_steering_choice_sd_wheel_at, r12
        jmp @r12
        nop
    .L_pool_steering_choice_sm_choice:
        .4byte 0x002FE7C0
    .L_pool_steering_choice_sd_stick:
        .4byte FUN_06037364
    .L_pool_steering_choice_sd_wheel_at:
        .4byte wheel_wheel_steer
        mov.l r3, @-r15
    .L_wpool_0603644A:
        .2byte 0x00C4
    .L_wpool_0603644C:
        .2byte 0x0070
    .L_wpool_0603644E:
        .2byte 0xFF00
    .L_wpool_06036450:
        /* == Ultimate: edit_keys == */
        /* Car setup, after the key fill (r4 = car): on to 06038A82 as before. */
    edit_keys_edit_fill:
        sts.l pr, @-r15  /* setup's return, for 06038A82 */
        mov.l r8, @-r15
        mov.l r9, @-r15
        mov.l r10, @-r15
        mov.l r11, @-r15
        mov #18, r0
        mov.b @(r0, r4), r8  /* the player */
        mov r8, r0
        shll r0
        add r8, r0
        shll r0
        mov.l .L_pool_edit_keys_ef_cfg, r1  /* the player config (060540B5 + 6 x player) */
        add r0, r1
        mov.b @r1, r0  /* the type */
        cmp/eq #4, r0
        bf edit_keys_ef_done
        mov.b @(5, r1), r0  /* the port's SMPC ID */
        bsr edit_keys_layout_of
        extu.b r0, r0
        mov.w .L_wpool_edit_keys_ef_keys, r0
        mov.l @(r0, r4), r10  /* the key config */
        mov #0, r11
    edit_keys_ef_slot:
        bsr edit_keys_code_of
        nop
        tst r0, r0
        bt edit_keys_ef_next
        mov r0, r3
        mov.l .L_pool_edit_keys_ef_masks, r1
        mov r11, r0
        shll r0
        mov.w @(r0, r1), r2  /* the button's bit */
        not r2, r5
        mov r10, r1
        add #20, r1  /* off every job's mask */
        mov #8, r6
    edit_keys_ef_clear:
        mov.w @r1, r0
        and r5, r0
        mov.w r0, @r1
        dt r6
        bf/s edit_keys_ef_clear
        add #2, r1
        mov.l .L_pool_edit_keys_ef_offsets, r1  /* onto the new job's, if it's a driving job */
        mov r3, r0
        mov.b @(r0, r1), r0
        tst r0, r0
        bt edit_keys_ef_next
        mov.w @(r0, r10), r1
        or r2, r1
        mov.w r1, @(r0, r10)
    edit_keys_ef_next:
        add #1, r11
        mov r11, r0
        cmp/eq #10, r0
        bf edit_keys_ef_slot
        mov.w .L_wpool_edit_keys_ef_type, r0  /* an analog pad */
        mov.w @(r0, r4), r0
        cmp/eq #2, r0
        bf edit_keys_ef_done
        mov #0, r0
        mov.l r0, @(36, r10)  /* +0x24, +0x26: no d-pad steering */
        mov #12, r1
        mulu.w r1, r8
        sts macl, r1
        mov.l .L_pool_edit_keys_ef_triggers, r0  /* 060540F4 + 12 x player + 10: R, then L */
        add r0, r1
        mov r1, r2
        add #1, r2
        mov.w @(24, r10), r0  /* gas */
        mov r1, r3
        tst #0x80, r0
        bf edit_keys_ef_gas
        tst #0x08, r0
        bt edit_keys_ef_gas
        mov r2, r3
    edit_keys_ef_gas:
        mov.l r3, @(12, r10)
        mov.w @(26, r10), r0  /* brake */
        mov r2, r3
        tst #0x08, r0
        bf edit_keys_ef_brake
        tst #0x80, r0
        bt edit_keys_ef_brake
        mov r1, r3
    edit_keys_ef_brake:
        mov.l r3, @(16, r10)
    edit_keys_ef_done:
        mov.l @r15+, r11
        mov.l @r15+, r10
        mov.l @r15+, r9
        mov.l @r15+, r8
        lds.l @r15+, pr
        mov.l .L_pool_edit_keys_ef_next_at, r0
        jmp @r0
        nop
        /* r0 = the SMPC ID, r8 the player -> r9 their layout for that device */
    edit_keys_layout_of:
        mov #0, r1
        cmp/eq #2, r0
        bt edit_keys_lo_dev
        mov #1, r1
        cmp/eq #19, r0
        bt edit_keys_lo_dev
        cmp/eq #21, r0
        bt edit_keys_lo_dev
        mov #2, r1
    edit_keys_lo_dev:
        mov r8, r0
        shll r0
        add r8, r0
        add r1, r0
        mov r0, r1
        shll2 r0
        add r1, r0
        mov.l .L_pool_edit_keys_ef_layouts, r9
        rts
        add r0, r9
        /* r9 = the layout, r11 the slot -> r0 its code (0: TYPE E's job) */
    edit_keys_code_of:
        mov r11, r0
        shlr r0
        mov.b @(r0, r9), r0
        mov r11, r1
        shlr r1
        bt edit_keys_co_low
        shlr2 r0
        shlr2 r0
    edit_keys_co_low:
        rts
        and #15, r0
        /* 0602FB94, the camera keys for a player, ends here (r5 = the row of the */
        /* device's table it copied; its stack as at 0602FC88, with the player's */
        /* camera block, 116 x player, at +4). */
    edit_keys_edit_camera:
        mov.l r8, @-r15
        mov.l r9, @-r15
        mov.l r10, @-r15
        mov.l r11, @-r15
        mov.l .L_pool_edit_keys_ec_tables, r0
        mov r5, r1
        sub r0, r1
        mov #40, r2
    edit_keys_ec_mod:
        cmp/hs r2, r1
        bf edit_keys_ec_row
        bra edit_keys_ec_mod
        sub r2, r1
    edit_keys_ec_row:
        mov r1, r0
        cmp/eq #32, r0  /* TYPE E's row: EDIT */
        bf edit_keys_ec_done
        mov.l @(20, r15), r10  /* the player's camera block (under our four) */
        mov #0, r8
        tst r10, r10
        bt edit_keys_ec_player
        mov #1, r8
    edit_keys_ec_player:
        mov.l .L_pool_edit_keys_ec_smpc, r0
        mov.b @(r0, r8), r0
        bsr edit_keys_layout_of
        extu.b r0, r0
        mov.l .L_pool_edit_keys_ec_cam, r0
        add r0, r10  /* the four words */
        mov #0, r6  /* up view */
        mov #0, r7  /* down view */
        mov.w @r10, r0
        tst r0, r0
        bf edit_keys_ec_slots
        mov.w @(4, r10), r0
        mov r0, r6
        mov.w @(6, r10), r0
        mov r0, r7
        mov #0, r0
        mov.w r0, @(4, r10)
        mov.w r0, @(6, r10)
    edit_keys_ec_slots:
        mov #0, r11
    edit_keys_ec_slot:
        bsr edit_keys_code_of
        nop
        tst r0, r0
        bt edit_keys_ec_next
        mov r0, r3
        mov.l .L_pool_edit_keys_ec_masks, r1
        mov r11, r0
        shll r0
        mov.w @(r0, r1), r2
        not r2, r5
        and r5, r6
        and r5, r7
        mov.w @r10, r0
        and r5, r0
        mov.w r0, @r10
        mov.w @(2, r10), r0
        and r5, r0
        mov.w r0, @(2, r10)
        mov.w @(4, r10), r0
        and r5, r0
        mov.w r0, @(4, r10)
        mov.w @(6, r10), r0
        and r5, r0
        mov.w r0, @(6, r10)
        mov r3, r0
        cmp/eq #10, r0
        bf edit_keys_ec_down
        bra edit_keys_ec_next
        or r2, r6
    edit_keys_ec_down:
        cmp/eq #11, r0
        bf edit_keys_ec_view
        bra edit_keys_ec_next
        or r2, r7
    edit_keys_ec_view:
        add #-12, r0
        cmp/pz r0
        bf edit_keys_ec_next  /* not a camera job */
        shll r0
        mov.w @(r0, r10), r1
        or r2, r1
        mov.w r1, @(r0, r10)
    edit_keys_ec_next:
        add #1, r11
        mov r11, r0
        cmp/eq #10, r0
        bf edit_keys_ec_slot
        mov.w @r10, r0  /* any view 1-4? */
        mov r0, r1
        mov.w @(2, r10), r0
        or r0, r1
        mov.w @(4, r10), r0
        or r0, r1
        mov.w @(6, r10), r0
        or r0, r1
        tst r1, r1
        bt edit_keys_ec_cycle
        mov.w @r10, r0
        tst r0, r0
        bf edit_keys_ec_done
        mov #1, r0  /* a bit no button sets */
        bra edit_keys_ec_done
        mov.w r0, @r10
    edit_keys_ec_cycle:
        mov r6, r0
        mov.w r0, @(4, r10)
    xref_06036608:
        mov r7, r0
        mov.w r0, @(6, r10)
    edit_keys_ec_done:
        mov.l @r15+, r11
        mov.l @r15+, r10
        mov.l @r15+, r9
        mov.l @r15+, r8
        add #8, r15
        lds.l @r15+, macl
        lds.l @r15+, pr
        mov.l @r15+, r13
        rts
        mov.l @r15+, r14
    .L_wpool_edit_keys_ef_keys:
        .2byte 0x015C
    .L_wpool_edit_keys_ef_type:
        .2byte 0x016A
    .L_pool_edit_keys_ef_cfg:
        .4byte 0x060540B5
    .L_pool_edit_keys_ef_masks:
        .4byte .L_wpool_edit_keys_slot_masks
    .L_pool_edit_keys_ef_offsets:
        .4byte edit_keys_job_offsets
    .L_pool_edit_keys_ef_triggers:
        .4byte 0x060540FE
    .L_pool_edit_keys_ef_layouts:
        .4byte 0x002FE7C2
    .L_pool_edit_keys_ef_next_at:
        .4byte FUN_06038A82
    .L_pool_edit_keys_ec_tables:
        .4byte DAT_0604F028
    .L_pool_edit_keys_ec_smpc:
        .4byte 0x060131C4
    .L_pool_edit_keys_ec_cam:
        .4byte 0x06051FF6
    .L_pool_edit_keys_ec_masks:
        .4byte .L_wpool_edit_keys_slot_masks
    .L_wpool_edit_keys_slot_masks:  /* A, B, C, X, Y, Z, L, R, up, down */
        .2byte 0x0400
        .2byte 0x0100
        .2byte 0x0200
        .2byte 0x0040
        .2byte 0x0020
        .2byte 0x0010
        .2byte 0x0008
        .2byte 0x0080
        .2byte 0x1000
        .2byte 0x2000
    edit_keys_job_offsets:  /* by code: the key config's mask for a driving job */
        .byte 0x00, 0x00, 0x18, 0x1A, 0x14, 0x16, 0x1C, 0x1E, 0x20, 0x22, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
        /* == Ultimate: trigger_pedals == */
    trigger_pedals_gas_approach:  /* r5 = pressed, r6 = target */
        mov.l .L_pool_trigger_pedals_throttle_at, r3
        mov #-120, r7
        bra trigger_pedals_approach
        extu.b r7, r7  /* +0x88, the raw gas */
    trigger_pedals_brake_approach:
        mov.l .L_pool_trigger_pedals_brake_at, r3
        mov #-104, r7
        extu.b r7, r7  /* +0x98, the raw brake */
    trigger_pedals_approach:  /* r3 = the button's function, r7 = the raw field */
        sts.l pr, @-r15
        mov.l r1, @-r15
        mov.l @(r0, r7), r4
        cmp/eq r4, r6
        bt trigger_pedals_a_flag  /* at the target */
        mov #0, r1  /* the button let go, unless below the target */
        cmp/gt r4, r6
        bf trigger_pedals_a_tick
        mov #-1, r1  /* held: every mask bit */
    trigger_pedals_a_tick:
        mov.l r7, @-r15
        mov.l r6, @-r15
        mov.l r5, @-r15
        jsr @r3  /* one tick of DUSA's button */
        nop
        mov.l @r15+, r5
        mov.l @r15+, r6
        mov.l @r15+, r7
        mov.l @(r0, r7), r4
        tst r1, r1
        bt trigger_pedals_a_down
        cmp/gt r6, r4  /* held: no further than the target */
        bf trigger_pedals_a_flag
        bra trigger_pedals_a_flag
        mov.l r6, @(r0, r7)
    trigger_pedals_a_down:
        cmp/ge r6, r4  /* let go: no lower than the target */
        bt trigger_pedals_a_flag
        mov.l r6, @(r0, r7)
    trigger_pedals_a_flag:
        add #-4, r7
        mov.l r5, @(r0, r7)  /* +0x84 / +0x94: pressed */
        mov.l @r15+, r1
        lds.l @r15+, pr
        rts
        nop
    .L_pool_trigger_pedals_throttle_at:
        .4byte throttle_throttle  /* patches/throttle.s (r1 = pad word, r13 = key config) */
    .L_pool_trigger_pedals_brake_at:
        .4byte FUN_0603704A  /* CCE's brake input with patches/brake_pedal.s */
    .L_060366C8:
        mov.l @(r0, r7), r6
        mov.l .L_pool_060366E8, r3
        cmp/ge r6, r3
        bt .L_060366D6
        neg r3, r3
        cmp/ge r6, r3
        bt .L_060366DE
    .L_060366D6:
        mov r3, r6
        mov #0x1, r4
        mov.w .L_wpool_060366E4, r1
        mov.w r4, @(r0, r1)
    .L_060366DE:
        lds.l @r15+, pr
        rts
        mov.l r6, @(r0, r7)
    .L_wpool_060366E4:
        .2byte 0x017E
    .L_wpool_060366E6:
        .2byte 0x0000
    .L_pool_060366E8:
        .4byte 0xFFFFCA00
}
