/* car_choice: ours, not in CCE
 * Which body a car has, DUSA's or CCE's (Options), and the number and textures to load for it. */

    .balign 4
    /* == Ultimate: car_choice == */
    /* T = player r1's car is on DUSA's body: the secret car always, a car with */
    /* a choice (the Hornet, the '95 liveries) in the attract or with DUSA's */
    /* body chosen. Uses r0-r2. */
car_choice_is_dusa:
    mov r1, r0
    shll r0
    add r1, r0
    shll r0  /* player x 6 */
    mov.l .L_pool_car_choice_cars_at, r2
    mov.b @(r0, r2), r0
    mov.l .L_pool_car_choice_bodies_at, r2
    mov.b @(r0, r2), r0
    cmp/eq #1, r0
    bf/s car_choice_is_done
    shlr r0  /* no choice: T = DUSA's body always (3) or never (0) */
    mov.l .L_pool_car_choice_demo_at, r2
    mov.b @r2, r0
    tst r0, r0
    bf car_choice_is_attract
    mov.l .L_pool_car_choice_choice_at, r2
    add r1, r2
    mov.b @r2, r0
    rts
    tst r0, r0  /* DUSA's body chosen */
car_choice_is_attract:
    sett
car_choice_is_done:
    rts
    nop
    nop  /* align */
    .balign 4
.L_pool_car_choice_cars_at:
    .4byte PLAYER_CONFIG_CAR  /* each player's car, from 0, 6 bytes apart */
.L_pool_car_choice_bodies_at:
    .4byte .L_wpool_car_choice_bodies
.L_pool_car_choice_demo_at:
    .4byte IS_ATTRACT  /* the attract's demo, 0 outside it */
.L_pool_car_choice_choice_at:
    .4byte SHARED_LIVERIES
    /* == Ultimate: car_choice == */
    /* The TEX load (r4 the TEX file's name, r5 where it goes, r12 the player): */
    /* a '95 car on DUSA's body loads its own paint, PLCAR3n (PLCAR5n in */
    /* two-player) for car n from 1, over the name's digits; the Hornet and the */
    /* secret car keep PLCAR09/29's, the Gallop. */
car_choice_tex_load:
    sts.l pr, @-r15
    mov.l .L_pool_car_choice_is_dusa_at2, r0
    jsr @r0
    mov r12, r1
    bf car_choice_tex_go
    mov r12, r0
    shll r0
    add r12, r0
    shll r0  /* player x 6 */
    mov.l .L_pool_car_choice_cars_at2, r2
    mov.b @(r0, r2), r0
    cmp/eq #8, r0
    bt car_choice_tex_go
    tst r0, r0
    bt car_choice_tex_go
    add #0x31, r0  /* '1' + car from 0 */
    mov.b r0, @(6, r4)
    mov.l .L_pool_car_choice_mode_at, r2
    mov.b @r2, r0
    cmp/eq #2, r0
    mov #0x33, r0  /* '3' */
    bf car_choice_tex_tens
    mov #0x35, r0  /* '5' in two-player */
car_choice_tex_tens:
    mov.b r0, @(5, r4)
car_choice_tex_go:
    lds.l @r15+, pr
    mov.l .L_pool_car_choice_tex_loader, r0
    jmp @r0
    nop
    .balign 4
.L_pool_car_choice_is_dusa_at2:
    .4byte car_choice_is_dusa
.L_pool_car_choice_cars_at2:
    .4byte PLAYER_CONFIG_CAR
.L_pool_car_choice_mode_at:
    .4byte SHARED_MODE  /* 2 in two-player */
.L_pool_car_choice_tex_loader:
    .4byte load_textures
    /* == Ultimate: car_choice == */
    /* The car load's car number: the config's car from 1, 9 for DUSA's body. */
car_choice_car_number:
    sts.l pr, @-r15
    mov.l .L_pool_car_choice_number_cars, r0
    mov.b @(r0, r11), r11
    add #1, r11
    mov.l .L_pool_car_choice_is_dusa_at, r0
    jsr @r0
    mov r12, r1
    bf car_choice_number_done
    mov #9, r11
car_choice_number_done:
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_car_choice_number_cars:
    .4byte PLAYER_CONFIG_CAR
.L_pool_car_choice_is_dusa_at:
    .4byte car_choice_is_dusa
    /* Each car's body, by car from 0: 0 CCE's only, 1 DUSA's or CCE's as */
    /* chosen, 3 DUSA's always (the secret car). The 1s are the Hornet (DUSA's */
    /* own Gallop) and the cars in tools/liveries.py's NINETY_FIVE, which */
    /* tools/car_convert.py checks against this table. */
.L_wpool_car_choice_bodies:  /* a byte a car, two a word */
    .2byte 0x0101  /* Hornet, Gallop */
    .2byte 0x0101  /* Max, Phoenix */
    .2byte 0x0101  /* Oriole, Magic */
    .2byte 0x0101  /* Wolf, Balance */
    .2byte 0x0300  /* the secret car, horse 1 */
    .2byte 0x0000  /* horse 2 */
    .balign 4
