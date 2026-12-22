/* ai_car_order_key: CCE's 0603FAA8-0603FABD
 * r4 = a computer's car's laps and place on its path, to compare cars by. */
    .global ai_car_order_key
ai_car_order_key:
    mov.l r0, @-r15
    shll8 r4
    add r14, r4
    ldc r4, gbr
    mov.b @(149, gbr), r0
    add #0x1, r0
    swap.w r0, r4
    mov.w @(128, gbr), r0
    or r0, r4
    rts
    mov.l @r15+, r0
