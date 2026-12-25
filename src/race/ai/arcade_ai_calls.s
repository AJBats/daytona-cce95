/* arcade_ai_calls: ours, not in CCE
 * Between arcade_ai.c and CCE's code for the computer's cars, which has the car in r14 and GBR. */

    .balign 4
    /* == Ultimate: arcade_ai == */
    /* Before a tick of the computer's cars: arcade_ai in one player's race against them, once the
     * player drives and while nothing else does. */
arcade_ai_tick:
    mov.l .L_pool_arcade_ai_mode, r0
    mov #2, r1
    mov.b @r0, r0
    cmp/ge r1, r0  /* two players, linked: CCE's cars as they were */
    bt .L_arcade_ai_none
    mov.l .L_pool_arcade_ai_attract, r0
    mov.b @r0, r0
    tst r0, r0
    bf .L_arcade_ai_none
    mov.l .L_pool_arcade_ai_autopilot, r0
    mov.b @r0, r0
    tst r0, r0
    bf .L_arcade_ai_none
    mov.l .L_pool_arcade_ai_count, r0
    mov.b @r0, r0
    tst r0, r0
    bt .L_arcade_ai_none
    mov.l .L_pool_arcade_ai_player_mode, r0
    mov.l @r0, r0
    cmp/eq #1, r0
    bf .L_arcade_ai_none
    mov.l .L_pool_arcade_ai, r0
    jmp @r0
    nop
.L_arcade_ai_none:
    rts
    nop

    /* arcade_change_lane(r4 = the car, r5 = the place across the path): CCE's ai_lane_change_start from
     * after its test of how far that is, which would refuse some of these moves. */
arcade_change_lane:
    stc.l gbr, @-r15
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    ldc r4, gbr
    mov.l @(72, gbr), r0  /* the metres a tick it can move sideways, in r6 */
    mov.l .L_pool_arcade_ai_kmh, r7
    dmuls.l r0, r7
    sts mach, r7
    sts macl, r6
    xtrct r7, r6
    mov.l @(176, gbr), r0
    dmuls.l r0, r6
    sts mach, r7
    sts macl, r6
    xtrct r7, r6
    mov.l @(76, gbr), r0  /* how far, in r4, and which way, in r7 */
    mov r5, r4
    sub r0, r4
    cmp/pz r4
    movt r7
    bt .L_arcade_change_lane_right
    neg r4, r4
.L_arcade_change_lane_right:
    mov.l .L_pool_arcade_ai_lane, r0
    jsr @r0
    nop
.L_arcade_ai_back:
    lds.l @r15+, pr
    mov.l @r15+, r14
    rts
    ldc.l @r15+, gbr

    /* arcade_start_spin(r4 = the car, r5 = which way, 0 or 1): CCE's ai_spin_start */
arcade_start_spin:
    stc.l gbr, @-r15
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    ldc r4, gbr
    mov.l .L_pool_arcade_ai_spin, r0
    jsr @r0
    mov r5, r4
    bra .L_arcade_ai_back
    nop
    /* What GCC calls for r4 >> 8. It changes no other register: GCC counts on that. */
___ashiftrt_r4_8:
    shar r4
    shar r4
    shar r4
    shar r4
    shar r4
    shar r4
    shar r4
    rts
    shar r4
    .balign 4
.L_pool_arcade_ai_mode:
    .4byte SHARED_MODE
.L_pool_arcade_ai_attract:
    .4byte IS_ATTRACT
.L_pool_arcade_ai_autopilot:
    .4byte AUTOPILOT_ON
.L_pool_arcade_ai_count:
    .4byte AI_CAR_COUNT
.L_pool_arcade_ai_player_mode:
    .4byte CARS + CAR_MODE
.L_pool_arcade_ai:
    .4byte arcade_ai
.L_pool_arcade_ai_lane:
    .4byte .L_0603F5BC
.L_pool_arcade_ai_kmh:
    .4byte 0x0000025E
.L_pool_arcade_ai_spin:
    .4byte ai_spin_start
