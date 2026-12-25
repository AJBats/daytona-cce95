/* draw_ghost_car: CCE's 060405CC-060405F7
 * Draws the ghost's car, solid, see-through or blinking as the options say. The name is a guess. */
    .global draw_ghost_car
draw_ghost_car:
    mov.l .L_pool_060405F0, r1
    mov.b @r1, r1
    add r1, r1
    mova .L_pool_060405DC, r0
    mov.w @(r0, r1), r1
    mov.l .L_pool_060405F4, r0
    braf r1
    mov.l @r0, r0
.L_base_060405DC:  /* the table below counts from here */
    .balign 4
.L_pool_060405DC:
    .2byte .L_060405EA - .L_base_060405DC
    .2byte draw_ghost_car_blinks - .L_base_060405DC
    .2byte .L_06040606 - .L_base_060405DC
    .2byte .L_06040614 - .L_base_060405DC
    .2byte .L_06040618 - .L_base_060405DC
    .2byte .L_06040622 - .L_base_060405DC
    .2byte .L_06040602 - .L_base_060405DC
.L_060405EA:
    bra draw_player_car
    mov #0x4, r6
.L_wpool_060405EE:
    .2byte 0x0000
    .balign 4
.L_pool_060405F0:
    .4byte SHARED_GHOST_CAR
.L_pool_060405F4:
    .4byte COURSE_TICKS
