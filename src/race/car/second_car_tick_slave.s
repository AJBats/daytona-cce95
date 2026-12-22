/* second_car_tick_slave: CCE's 06030DAA-06030DAF
 * The slave CPU's side of second_car_tick_start. */
    .global second_car_tick_slave
second_car_tick_slave:
    mov.l .L_player_car_tick_06030E9C, r3
    jmp @r3
    mov #0x1, r4
