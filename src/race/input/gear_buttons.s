/* gear_buttons: CCE's 06036F40-06036FDD
 * The gear asked for (CAR_GEAR_WANTED) from the shift keys, or from the four gear keys when no
 * key shifts down. */
    .global gear_buttons
gear_buttons:
    mov.l .L_KEYS_PRESSED_PTR_06036F6C, r2
    add r13, r2
    mov.l @r2, r1
    mov.w @r1, r1
    extu.w r1, r1
    mov.l .L_KEYS_SHIFT_DOWN_06036F70, r2
    add r13, r2
    mov.w @r2, r2
    cmp/pl r2
    mov.w .L_CAR_GEAR_WANTED_06036F66, r3
    bf .L_06036F90
    tst r1, r2
    bt .L_06036F74
    mov.w @(r0, r3), r4
    tst r4, r4
    bt .L_06036F62
    add #-0x1, r4
.L_06036F62:
    bra .L_06036FDA
    mov.w r4, @(r0, r3)
.L_CAR_GEAR_WANTED_06036F66:
    .2byte CAR_GEAR_WANTED
    .balign 4
.L_grid_pedals_grid_abrake_06036F68:
    /* == Ultimate: grid_pedals == */
    .4byte grid_pedals_grid_abrake  /* was 06037442 */
.L_KEYS_PRESSED_PTR_06036F6C:
    .4byte KEYS_PRESSED_PTR
.L_KEYS_SHIFT_DOWN_06036F70:
    .4byte KEYS_SHIFT_DOWN
.L_06036F74:
    mov.l .L_KEYS_SHIFT_UP_06036F8C, r2
    add r13, r2
    mov.w @r2, r2
    tst r1, r2
    bt .L_06036FDA
    mov.w @(r0, r3), r4
    mov #0x3, r2
    cmp/eq r4, r2
    bt .L_06036F88
    add #0x1, r4
.L_06036F88:
    bra .L_06036FDA
    mov.w r4, @(r0, r3)
    .balign 4
.L_KEYS_SHIFT_UP_06036F8C:
    .4byte KEYS_SHIFT_UP
.L_06036F90:
    mov.l .L_KEYS_GEAR_4_06036FA0, r2
    add r13, r2
    mov.w @r2, r2
    tst r1, r2
    bt .L_06036FA4
    mov #0x3, r4
    bra .L_06036FDA
    mov.w r4, @(r0, r3)
    .balign 4
.L_KEYS_GEAR_4_06036FA0:
    .4byte KEYS_GEAR_4
.L_06036FA4:
    mov.l .L_KEYS_GEAR_3_06036FB4, r2
    add r13, r2
    mov.w @r2, r2
    tst r1, r2
    bt .L_06036FB8
    mov #0x2, r4
    bra .L_06036FDA
    mov.w r4, @(r0, r3)
    .balign 4
.L_KEYS_GEAR_3_06036FB4:
    .4byte KEYS_GEAR_3
.L_06036FB8:
    mov.l .L_KEYS_GEAR_2_06036FC8, r2
    add r13, r2
    mov.w @r2, r2
    tst r1, r2
    bt .L_06036FCC
    mov #0x1, r4
    bra .L_06036FDA
    mov.w r4, @(r0, r3)
    .balign 4
.L_KEYS_GEAR_2_06036FC8:
    .4byte KEYS_GEAR_2
.L_06036FCC:
    mov.l .L_KEYS_GEAR_1_06037014, r2
    add r13, r2
    mov.w @r2, r2
    tst r1, r2
    bt .L_06036FDA
    mov #0x0, r4
    mov.w r4, @(r0, r3)
.L_06036FDA:
    rts
    nop
    .balign 4
.L_KEYS_GEAR_1_06037014:
    .4byte KEYS_GEAR_1
