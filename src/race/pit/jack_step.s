/* jack_step: CCE's 06043178-060431BB
 * Moves the car up onto the jack or down off it. */
    .global jack_step
jack_step:
    mov.w .L_wpool_060431A4, r0
    mov.b @(r0, r4), r0
    tst #0x1, r0
    bt/s .L_06043184
    mov #0x0, r5
    mov.w .L_wpool_060431A6, r5
.L_06043184:
    mov.w .L_wpool_060431A8, r0
    mov r0, r3
    mov.l @(r0, r4), r2
    add r4, r3
    mov.l @r3, r3
    sub r3, r5
    shar r5
    add r5, r2
    mov.l r2, @(r0, r4)
    mov.l @(CAR_Y, r4), r3
    add r2, r3
    rts
    mov.l r3, @(CAR_Y, r4)
.L_wpool_0604319E:
    .2byte 0x01D0
.L_wpool_060431A0:
    .2byte 0x01CC
.L_wpool_060431A2:
    .2byte 0x012C
.L_wpool_060431A4:
    .2byte 0x01D1
.L_wpool_060431A6:
    .2byte 0x3333
.L_wpool_060431A8:
    .2byte 0x01D4
.L_wpool_060431AA:
    .2byte 0xFFFF
    .balign 4
.L_copy_struct_060431AC:
    .4byte copy_struct
.L_pool_060431B0:
    .4byte DAT_06053D2C
.L_pool_060431B4:
    .4byte DAT_06053DEC
.L_draw_pit_man_060431B8:
    .4byte draw_pit_man
