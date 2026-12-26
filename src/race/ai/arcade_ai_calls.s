/* arcade_ai_calls: ours, not in CCE
 * Between arcade_ai.c and CCE's code for the computer's cars, which has the car in r14 and GBR. */

    .balign 4
    /* == Ultimate: arcade_ai == */
    /* Before a tick of the computer's cars: arcade_ai in one player's race against them at DIFFICULTY : ARCADE (3), once
     * the player drives and while nothing else does. */
arcade_ai_tick:
    mov.l .L_pool_arcade_ai_skill, r0
    mov.b @r0, r0
    cmp/eq #3, r0
    bf .L_arcade_ai_none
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

    /* ai_car_place_on_path as the cars are set up for a race, r4 = the car: with arcade_grid first in the races
     * arcade_ai_tick lets the arcade's cars drive in */
arcade_ai_place:
    mov.l .L_pool_arcade_ai_skill, r0
    mov.b @r0, r0
    cmp/eq #3, r0
    bf .L_arcade_ai_place_cces
    mov.l .L_pool_arcade_ai_mode, r0
    mov #2, r1
    mov.b @r0, r0
    cmp/ge r1, r0
    bt .L_arcade_ai_place_cces
    mov.l .L_pool_arcade_ai_attract, r0
    mov.b @r0, r0
    tst r0, r0
    bf .L_arcade_ai_place_cces
    sts.l pr, @-r15
    mov.l .L_pool_arcade_ai_grid, r0
    jsr @r0
    mov.l r4, @-r15
    mov.l @r15+, r4
    lds.l @r15+, pr
.L_arcade_ai_place_cces:
    mov.l .L_pool_arcade_ai_on_path, r0
    jmp @r0
    nop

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

    /* arcade_start_flip(r4 = the car): CCE's ai_flip_start */
arcade_start_flip:
    stc.l gbr, @-r15
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    ldc r4, gbr
    mov.l .L_pool_arcade_ai_flip, r0
    jsr @r0
    nop
.L_arcade_ai_back:
    lds.l @r15+, pr
    mov.l @r15+, r14
    rts
    ldc.l @r15+, gbr

    /* arcade_shove(r4 = the car, r5, r6 = metres in x and z): CCE's ai_shove */
arcade_shove:
    stc.l gbr, @-r15
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r4, r14
    ldc r4, gbr
    mov r5, r1
    mov.l .L_pool_arcade_ai_shove, r0
    jsr @r0
    mov r6, r3
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    mov.l @r15+, r14
    rts
    ldc.l @r15+, gbr

    /* ai_take_contact, with the arcade's part first: a contact with another computer's car, and with the player's */
arcade_take_contact:
    mov.l .L_pool_arcade_ai_shoved, r0
    bra .L_arcade_take_contact
    nop
arcade_take_player_contact:
    mov.l .L_pool_arcade_ai_player_contact, r0
.L_arcade_take_contact:
    sts.l pr, @-r15
    jsr @r0
    mov.l r4, @-r15
    mov.l @r15+, r4
    mov.l .L_pool_arcade_ai_take, r0
    jmp @r0
    lds.l @r15+, pr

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
.L_pool_arcade_ai_skill:
    .4byte SHARED_SKILL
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
.L_pool_arcade_ai_flip:
    .4byte ai_flip_start
.L_pool_arcade_ai_shove:
    .4byte ai_shove
.L_pool_arcade_ai_shoved:
    .4byte arcade_shoved
.L_pool_arcade_ai_player_contact:
    .4byte arcade_player_contact
.L_pool_arcade_ai_take:
    .4byte ai_take_contact
.L_pool_arcade_ai_spin:
    .4byte ai_spin_start
.L_pool_arcade_ai_grid:
    .4byte arcade_grid
.L_pool_arcade_ai_on_path:
    .4byte ai_car_place_on_path
