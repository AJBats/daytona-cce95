/* car_choice: ours, not in CCE
 * Which body a car has, DUSA's or CCE's (Options), and the number and textures to load for it. */

    .balign 4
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
    .4byte 0x060540B6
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
