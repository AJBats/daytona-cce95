/* clear_car_details: CCE's 06030148-0603016B
 * Clears the cars' details at the left of the car select. */
    .global clear_car_details
clear_car_details:
    sts.l pr, @-r15
    mov.l .L_clear_mirror_mark_060302E4, r3
    jsr @r3
    nop
    mov.l .L_pool_060302E0, r3
    mov #0x35, r7
    mov.l .L_clear_box_060302D4, r1
    mov #0x60, r2
    mov.l r2, @-r15
    mov #0x23, r6
    mov.l r3, @-r15
    mov #0x1B, r5
    jsr @r1
    mov #0x4, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
