/* wheel_gains: ours, not in CCE
 * Per car: how far the front and the rear turn it with the wheel's steering. */

    .balign 4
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
    .balign 4
