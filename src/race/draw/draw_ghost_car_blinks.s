/* draw_ghost_car_blinks: CCE's 060405F8-06040633
 * draw_ghost_car's ways: each draws the car on some ticks and not on others. */
    .global draw_ghost_car_blinks
draw_ghost_car_blinks:
    and #0x7, r0
    add #-0x6, r0
    cmp/pz r0
    bf/s .L_06040634
    mov #0x4, r6
.L_06040602:
    rts
    nop
    .global FUN_06040606
FUN_06040606:
.L_06040606:
    and #0x1F, r0
    add #-0x18, r0
    cmp/pz r0
    bf/s .L_06040634
    mov #0x4, r6
    rts
    nop
    .global FUN_06040614
FUN_06040614:
.L_06040614:
    bra .L_06040634
    mov #0x3, r6
    .global FUN_06040618
FUN_06040618:
.L_06040618:
    tst #0x2, r0
    bt/s .L_06040634
    mov #0x3, r6
    rts
    nop
    .global FUN_06040622
FUN_06040622:
.L_06040622:
    tst #0x1, r0
    bf/s .L_06040602
    and #0x1F, r0
    add #-0x18, r0
    cmp/pz r0
    bf/s .L_06040634
    mov #0x3, r6
    rts
    nop
