/* edit_layout: ours, not in CCE
 * EDIT's button layouts, for driving and for the camera. */

/* Ultimate, edit_keys:
 * EDIT, the fifth type on Options > KEY CONFIG (tools/options_keys.py): TYPE
 * E's layout with the player's own jobs for some buttons.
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

    .balign 4
    /* == Ultimate: edit_keys == */
    /* Car setup, after the key fill (r4 = car): on to 06038A82 as before. */
edit_keys_edit_fill:
    sts.l pr, @-r15  /* setup's return, for 06038A82 */
    mov.l r8, @-r15
    mov.l r9, @-r15
    mov.l r10, @-r15
    mov.l r11, @-r15
    mov #CAR_PLAYER, r0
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
    add #KEYS_SHIFT_UP, r1  /* off every job's mask */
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
    mov.w @(KEYS_GAS, r10), r0  /* gas */
    mov r1, r3
    tst #0x80, r0
    bf edit_keys_ef_gas
    tst #0x08, r0
    bt edit_keys_ef_gas
    mov r2, r3
edit_keys_ef_gas:
    mov.l r3, @(KEYS_GAS_TRIGGER_PTR, r10)
    mov.w @(KEYS_BRAKE, r10), r0  /* brake */
    mov r2, r3
    tst #0x08, r0
    bf edit_keys_ef_brake
    tst #0x80, r0
    bt edit_keys_ef_brake
    mov r1, r3
edit_keys_ef_brake:
    mov.l r3, @(KEYS_BRAKE_TRIGGER_PTR, r10)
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
    .2byte CAR_KEYS
.L_wpool_edit_keys_ef_type:
    .2byte CAR_CONTROLLER
    .balign 4
.L_pool_edit_keys_ef_cfg:
    .4byte PLAYER_CONFIG
.L_pool_edit_keys_ef_masks:
    .4byte .L_wpool_edit_keys_slot_masks
.L_pool_edit_keys_ef_offsets:
    .4byte edit_keys_job_offsets
.L_pool_edit_keys_ef_triggers:
    .4byte 0x060540FE
.L_pool_edit_keys_ef_layouts:
    .4byte 0x002FE7C2
.L_pool_edit_keys_ef_next_at:
    .4byte car_course_position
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
    .balign 4
