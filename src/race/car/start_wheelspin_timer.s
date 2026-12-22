/* start_wheelspin_timer: CCE's 06035C58-06035C97
 * Starts or renews the wheelspin timer (CAR_WHEELSPIN_TIMER) and raises the tyre screech event. */
    .global start_wheelspin_timer
start_wheelspin_timer:
    mov.l r3, @-r15
    mov.l @(CAR_KMH, r0), r3
    mov.w .L_CAR_WHEELSPIN_TIMER_06035C8C, r1
    cmp/pl r3
    bf .L_06035C84
    mov.l r4, @-r15
    mov.l r5, @-r15
    mov #0x4, r4
    mov.w @(r0, r1), r3
    cmp/gt r4, r3
    bt .L_06035C80
    mov.l .L_pool_06035C90, r5
    tst r3, r3
    bt .L_06035C76
    /* == Ultimate: wheelspin == */
    add #-5, r5  /* retrigger 15 - 8 = 7 -> 15 - 5 = 10 */
.L_06035C76:
    mov.w r5, @(r0, r1)
    mov.l @(CAR_EVENTS, r0), r5
    mov.l .L_pool_06035C94, r4
    or r4, r5
    mov.l r5, @(CAR_EVENTS, r0)
.L_06035C80:
    mov.l @r15+, r5
    mov.l @r15+, r4
.L_06035C84:
    rts
    mov.l @r15+, r3
.L_wpool_06035C88:
    /* == Ultimate: wheelspin == */
    .2byte 0x03D7  /* spin decay per tick (DUSA 0x5C2 x 2/3) */
.L_CAR_WHEELSPIN_RPM_06035C8A:
    .2byte CAR_WHEELSPIN_RPM
.L_CAR_WHEELSPIN_TIMER_06035C8C:
    .2byte CAR_WHEELSPIN_TIMER
.L_wpool_06035C8E:
    .2byte 0x0000
    .balign 4
.L_pool_06035C90:
    .4byte 0x0000000F
.L_pool_06035C94:
    .4byte 0x00002000
