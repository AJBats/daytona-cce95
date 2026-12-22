/* second_car_tick_start: CCE's 06030DA2-06030DA9
 * Has the slave CPU run player_car_tick for the second car. */
    .global second_car_tick_start
second_car_tick_start:
    mov.l .L_second_car_tick_slave_06030E94, r4
    mov.l .L_pool_06030E98, r3
    jmp @r3
    nop
