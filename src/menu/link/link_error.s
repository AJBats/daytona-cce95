/* link_error: CCE's 0602DDCA-0602E043
 * Shows one of three pictures by link_state's error, waits 900 ticks or for a button, and goes
 * back. */
    .global link_error
link_error:
    mov #0x55, r5
    mov.l .L_link_error_ticks_0602DF08, r4
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x4, r12
    mov.l .L_menu_ticks_0602DF10, r13
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_link_error_step_0602DF0C, r11
    mov.b @r11, r0
    cmp/eq #0x0, r0
    bt/s .L_0602DE08
    mov #0x0, r14
    cmp/eq #0x1, r0
    bt .L_0602DE20
    cmp/eq #0x2, r0
    bt .L_0602DEE0
    cmp/eq #0x3, r0
    bf .L_0602DDFC
    bra .L_0602DF74
    nop
.L_0602DDFC:
    cmp/eq #0x4, r0
    bf .L_0602DE04
    bra .L_0602DF94
    nop
.L_0602DE04:
    bra .L_0602E006
    nop
.L_0602DE08:
    mov.l .L_start_fade_out_0602DF14, r3
    jsr @r3
    mov.w r14, @r13
    mov.l .L_pool_0602DF18, r3
    mov.b @r3, r0
    cmp/eq #0x4, r0
    bf .L_0602DE1C
    mov #0x1, r1
    bra .L_0602E006
    mov.b r1, @r11
.L_0602DE1C:
    bra .L_0602E006
    mov.b r12, @r11
.L_0602DE20:
    mov.w @r13, r2
    add #0x1, r2
    mov.w r2, @r13
    mov.w @r13, r3
    extu.w r3, r3
    cmp/gt r5, r3
    bt .L_0602DE32
    bra .L_0602E006
    nop
.L_0602DE32:
    mov.l .L_pool_0602DF1C, r3
    mov.l .L_pool_0602DF20, r2
    mov.w r3, @r2
    mov.l .L_pool_0602DF24, r1
    mov.l .L_clear_nbg2_0602DF28, r3
    jsr @r3
    mov.w r12, @r1
    mov.l .L_draw_picture_0602DF2C, r8
    mov.l .L_copy_bytes_0602DF30, r9
    mov.l .L_pool_0602DF34, r10
    mov.l .L_pool_0602DF38, r12
    mov.l .L_pool_0602DF3C, r2
    mov.w @r2, r0
    cmp/eq #0x1, r0
    bt .L_0602DE5C
    cmp/eq #0x2, r0
    bt .L_0602DE7C
    cmp/eq #0x3, r0
    bt .L_0602DE9C
    bra .L_0602DEC0
    nop
.L_0602DE5C:
    mov.l .L_pool_0602DF40, r3
    mov.l @r3, r6
    mov.l .L_pool_0602DF44, r4
    jsr @r9
    mov r12, r5
    mov #0x1C, r2
    mov.l .L_pool_0602DF48, r4
    mov #0x2C, r3
    mov.l r14, @-r15
    mov r14, r7
    mov.l r12, @-r15
    mov r14, r6
    mov.l r2, @-r15
    mov.l r3, @-r15
    bra .L_0602DEBA
    mov r10, r5
.L_0602DE7C:
    mov.l .L_pool_0602DF4C, r3
    mov.l @r3, r6
    mov.l .L_pool_0602DF50, r4
    jsr @r9
    mov r12, r5
    mov #0x1C, r2
    mov.l .L_pool_0602DF54, r4
    mov #0x2C, r3
    mov.l r14, @-r15
    mov r14, r7
    mov.l r12, @-r15
    mov r14, r6
    mov.l r2, @-r15
    mov.l r3, @-r15
    bra .L_0602DEBA
    mov r10, r5
.L_0602DE9C:
    mov.l .L_pool_0602DF58, r3
    mov.l @r3, r6
    mov.l .L_pool_0602DF5C, r4
    jsr @r9
    mov r12, r5
    mov #0x1C, r2
    mov.l .L_pool_0602DF60, r4
    mov #0x2C, r3
    mov.l r14, @-r15
    mov r14, r7
    mov.l r12, @-r15
    mov r14, r6
    mov.l r2, @-r15
    mov r10, r5
    mov.l r3, @-r15
.L_0602DEBA:
    jsr @r8
    nop
    add #0x10, r15
.L_0602DEC0:
    mov.l .L_pool_0602DF64, r4
    mov #0x10, r6
    mov.l .L_load_colours_0602DF68, r3
    jsr @r3
    mov #0x0, r5
    mov.l .L_start_fade_in_0602DF6C, r2
    jsr @r2
    mov.w r14, @r13
    mov.l .L_pool_0602DF70, r3
    mov #0x0, r6
    mov r6, r5
    jsr @r3
    mov r6, r4
    mov #0x2, r2
    bra .L_0602E006
    mov.b r2, @r11
.L_0602DEE0:
    mov.w @r13, r1
    add #0x1, r1
    mov.w r1, @r13
    mov.w @r13, r3
    extu.w r3, r3
    cmp/gt r5, r3
    bt .L_0602DEF2
    bra .L_0602E006
    nop
.L_0602DEF2:
    mov #0x3, r3
    mov.l r14, @r4
    bra .L_0602E006
    mov.b r3, @r11
    .2byte 0xFFFF
    .balign 4
.L_link_found_cycle_0602DEFC:
    .4byte link_found_cycle
.L_link_flash_ticks_0602DF00:
    .4byte link_flash_ticks
.L_set_cycled_colour_0602DF04:
    .4byte set_cycled_colour
.L_link_error_ticks_0602DF08:
    .4byte link_error_ticks
.L_link_error_step_0602DF0C:
    .4byte link_error_step
.L_menu_ticks_0602DF10:
    .4byte menu_ticks
.L_start_fade_out_0602DF14:
    .4byte start_fade_out
.L_pool_0602DF18:
    .4byte SHARED_MODE
.L_pool_0602DF1C:
    .4byte 0x00008001
.L_pool_0602DF20:
    .4byte VDP2_TVMD
.L_pool_0602DF24:
    .4byte VDP2_BGON
.L_clear_nbg2_0602DF28:
    .4byte clear_nbg2
.L_draw_picture_0602DF2C:
    .4byte draw_picture
.L_copy_bytes_0602DF30:
    .4byte copy_bytes
.L_pool_0602DF34:
    .4byte MAP_NBG2
.L_pool_0602DF38:
    .4byte CHARS_TEXT
.L_pool_0602DF3C:
    .4byte main_link_error
.L_pool_0602DF40:
    .4byte XBAND_DOOR_SIZE
.L_pool_0602DF44:
    .4byte XBAND_DOOR_CHARS
.L_pool_0602DF48:
    .4byte XBAND_DOOR_MAP
.L_pool_0602DF4C:
    .4byte XBAND_RESET_SIZE
.L_pool_0602DF50:
    .4byte XBAND_RESET_CHARS
.L_pool_0602DF54:
    .4byte XBAND_RESET_MAP
.L_pool_0602DF58:
    .4byte XBAND_LINE_SIZE
.L_pool_0602DF5C:
    .4byte XBAND_LINE_CHARS
.L_pool_0602DF60:
    .4byte XBAND_LINE_MAP
.L_pool_0602DF64:
    .4byte XBAND_ERROR_COLOURS
.L_load_colours_0602DF68:
    .4byte load_colours
.L_start_fade_in_0602DF6C:
    .4byte start_fade_in
.L_pool_0602DF70:
    .4byte main_stop_sound
.L_0602DF74:
    mov.l @r4, r1
    add #0x1, r1
    mov.l r1, @r4
    mov.l .L_pool_0602E01C, r3
    mov.w @(2, r3), r0
    tst r0, r0
    bf .L_0602DF8A
    mov.w .L_wpool_0602E018, r2
    mov.l @r4, r1
    cmp/hi r2, r1
    bf .L_0602E006
.L_0602DF8A:
    mov.l .L_start_fade_out_0602E020, r3
    jsr @r3
    mov.w r14, @r13
    bra .L_0602E006
    mov.b r12, @r11
.L_0602DF94:
    mov.w @r13, r3
    add #0x1, r3
    mov.w r3, @r13
    mov.w @r13, r2
    extu.w r2, r2
    cmp/gt r5, r2
    bf .L_0602E006
    mov.l .L_pool_0602E024, r3
    mov.b @r3, r0
    cmp/eq #0x4, r0
    bf .L_0602DFBE
    lds.l @r15+, pr
    mov.l .L_pool_0602E028, r1
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r1
    mov.l @r15+, r14
.L_0602DFBE:
    mov #0x0, r6
    mov.l .L_pool_0602E02C, r2
    mov r6, r5
    jsr @r2
    mov r6, r4
    mov.l .L_link_close_0602E030, r3
    jsr @r3
    nop
    mov.l .L_pool_0602E034, r3
    mov.w @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602DFEC
    mov #0x1, r4
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l .L_pool_0602E038, r1
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r1
    mov.l @r15+, r14
.L_0602DFEC:
    mov.l .L_menu_result_0602E03C, r1
    mov #0x2, r2
    mov.l r2, @r1
    lds.l @r15+, pr
    mov.l .L_pool_0602E040, r2
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602E006:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602E018:
    .2byte 0x0384
    .2byte 0xFFFF
    .balign 4
.L_pool_0602E01C:
    .4byte main_pads
.L_start_fade_out_0602E020:
    .4byte start_fade_out
.L_pool_0602E024:
    .4byte SHARED_MODE
.L_pool_0602E028:
    .4byte main_xband_leave
.L_pool_0602E02C:
    .4byte main_stop_sound
.L_link_close_0602E030:
    .4byte link_close
.L_pool_0602E034:
    .4byte main_link_error
.L_pool_0602E038:
    .4byte main_leave_game
.L_menu_result_0602E03C:
    .4byte menu_result
.L_pool_0602E040:
    .4byte main_clear_vblank_routines
