/* ai_car_detail_by_distance: CCE's 0603FABE-0603FAD3
 * r0 = 4 within 10 units, 3 within 52, else 2. */
    .global ai_car_detail_by_distance
ai_car_detail_by_distance:
    mov.l .L_pool_0603FC4C, r6
    cmp/ge r6, r4
    bf/s .L_0603FAD0
    mov #0x4, r0
    mov.l .L_pool_0603FC50, r6
    cmp/ge r6, r4
    bf/s .L_0603FAD0
    mov #0x3, r0
    mov #0x2, r0
.L_0603FAD0:
    rts
    nop
