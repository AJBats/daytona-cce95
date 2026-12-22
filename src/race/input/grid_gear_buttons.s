/* grid_gear_buttons: CCE's 060374F2-06037591
 * gear_buttons for the starting grid. */
    .global grid_gear_buttons
grid_gear_buttons:
    mov.l .L_KEYS_PRESSED_PTR_06037520, r2
    add r13, r2
    mov.l @r2, r1
    mov.w @r1, r1
    extu.w r1, r1
    mov.l .L_KEYS_SHIFT_DOWN_06037524, r2
    add r13, r2
    mov.w @r2, r2
    mov.w .L_CAR_GEAR_WANTED_06037518, r3
    cmp/pl r2
    bf .L_06037544
    tst r1, r2
    bt .L_06037528
    mov.w @(r0, r3), r4
    tst r4, r4
    bt .L_06037514
    add #-0x1, r4
.L_06037514:
    bra .L_0603758E
    mov.w r4, @(r0, r3)
.L_CAR_GEAR_WANTED_06037518:
    .2byte CAR_GEAR_WANTED
.L_wpool_0603751A:
    .2byte 0x0000
    .balign 4
.L_grid_input_analog_pad_0603751C:
    .4byte grid_input_analog_pad
.L_KEYS_PRESSED_PTR_06037520:
    .4byte KEYS_PRESSED_PTR
.L_KEYS_SHIFT_DOWN_06037524:
    .4byte KEYS_SHIFT_DOWN
.L_06037528:
    mov.l .L_KEYS_SHIFT_UP_06037540, r2
    add r13, r2
    mov.w @r2, r2
    tst r1, r2
    bt .L_0603758E
    mov.w @(r0, r3), r4
    mov #0x3, r2
    cmp/eq r4, r2
    bt .L_0603753C
    add #0x1, r4
.L_0603753C:
    bra .L_0603758E
    mov.w r4, @(r0, r3)
    .balign 4
.L_KEYS_SHIFT_UP_06037540:
    .4byte KEYS_SHIFT_UP
.L_06037544:
    mov.l .L_KEYS_GEAR_4_06037554, r2
    add r13, r2
    mov.w @r2, r2
    tst r1, r2
    bt .L_06037558
    mov #0x3, r4
    bra .L_0603758E
    mov.w r4, @(r0, r3)
    .balign 4
.L_KEYS_GEAR_4_06037554:
    .4byte KEYS_GEAR_4
.L_06037558:
    mov.l .L_KEYS_GEAR_3_06037568, r2
    add r13, r2
    mov.w @r2, r2
    tst r1, r2
    bt .L_0603756C
    mov #0x2, r4
    bra .L_0603758E
    mov.w r4, @(r0, r3)
    .balign 4
.L_KEYS_GEAR_3_06037568:
    .4byte KEYS_GEAR_3
.L_0603756C:
    mov.l .L_KEYS_GEAR_2_0603757C, r2
    add r13, r2
    mov.w @r2, r2
    tst r1, r2
    bt .L_06037580
    mov #0x1, r4
    bra .L_0603758E
    mov.w r4, @(r0, r3)
    .balign 4
.L_KEYS_GEAR_2_0603757C:
    .4byte KEYS_GEAR_2
.L_06037580:
    /* == Ultimate: grid_pedals == */
    mov #KEYS_GEAR_1, r2  /* the GEAR 1 key at +0x1C (was mov.l from 060375D0) */
    add r13, r2
    mov.w @r2, r2
    tst r1, r2
    bt .L_0603758E
    mov #0x0, r4
    mov.w r4, @(r0, r3)
.L_0603758E:
    rts
    nop
