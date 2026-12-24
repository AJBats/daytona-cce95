/* clear_cars_map: CCE's 06029346-0602935D
 * Clears the map of the cars' layer, then clear_map. */
    .global clear_cars_map
clear_cars_map:
    mov.w .L_wpool_0602938C, r5
    mov.l .L_pool_0602939C, r6
    mov.w .L_wpool_0602938E, r4
    bra .L_06029354
    nop
.L_06029350:
    mov.w r4, @r6
    add #0x2, r6
.L_06029354:
    tst r5, r5
    bf/s .L_06029350
    add #-0x1, r5
    bra clear_map
    nop
