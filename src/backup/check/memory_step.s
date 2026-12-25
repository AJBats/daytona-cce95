/* memory_step: CCE's 060282FE-06028575
 * Asks about a console memory or cartridge that isn't formatted, by memory_state: message 1 or 5,
 * and on yes formats it (up to three tries) and says so (3, 6) or that it couldn't be done (4, 7),
 * on no message 2. Returns 1 when done. */
    .global memory_step
memory_step:
    tst r4, r4
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x0, r11
    mov.l .L_memory_state_060283B0, r13
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l r11, @r15
    bt .L_06028332
    mov.l .L_find_save_devices_call_060283B4, r3
    jsr @r3
    nop
    mov.l .L_tried_unused_060283B8, r3
    mov #0xC, r2
    mov.l .L_pool_060283C0, r1
    mov.b r2, @r13
    mov.b r11, @r3
    mov.l .L_tries_060283BC, r2
    mov.l .L_ghost_data_060283C4, r0
    mov.b r11, @r2
    mov.l r1, @r0
.L_06028332:
    mov #0x1, r14
    mov.b @r13, r0
    mov.l .L_message_step_060283C8, r8
    mov.l .L_message_number_060283CC, r9
    cmp/eq #0xC, r0
    mov.l .L_message_waits_060283D0, r10
    mov.l .L_memory_message_new_060283D4, r12
    bt/s .L_060283D8
    mov.b @r12, r4
    cmp/eq #0xD, r0
    bt .L_060283FA
    cmp/eq #0xE, r0
    bt .L_0602842A
    cmp/eq #0xF, r0
    bf .L_06028354
    bra .L_06028450
    nop
.L_06028354:
    cmp/eq #0x10, r0
    bf .L_0602835C
    bra .L_0602846C
    nop
.L_0602835C:
    cmp/eq #0x11, r0
    bf .L_06028364
    bra .L_060284A4
    nop
.L_06028364:
    cmp/eq #0x13, r0
    bf .L_0602836C
    bra .L_060284DC
    nop
.L_0602836C:
    cmp/eq #0x14, r0
    bf .L_06028374
    bra .L_0602850E
    nop
.L_06028374:
    cmp/eq #0x2B, r0
    bf .L_0602837C
    bra .L_06028550
    nop
.L_0602837C:
    bra .L_06028560
    nop
.L_wpool_06028380:
    .2byte 0x0200
    .2byte 0xFFFF
    .balign 4
.L_message_shown_06028384:
    .4byte message_shown
.L_pool_06028388:
    .4byte CHARS_BACK
.L_DAT_06035374_0602838C:
    .4byte DAT_06035374
.L_copy_bytes_06028390:
    .4byte copy_bytes
.L_pool_06028394:
    .4byte MAP_NBG0
.L_fill_map_char_06028398:
    .4byte fill_map_char
.L_pool_0602839C:
    .4byte MAP_NBG0_RIGHT
.L_save_output_setting_060283A0:
    .4byte save_output_setting
.L_pool_060283A4:
    .4byte main_clear_vblank_routines
.L_pool_060283A8:
    .4byte SHARED_LOGOS_SEEN
.L_fade_step_060283AC:
    .4byte fade_step
.L_memory_state_060283B0:
    .4byte memory_state
.L_find_save_devices_call_060283B4:
    .4byte find_save_devices_call
.L_tried_unused_060283B8:
    .4byte tried_unused
.L_tries_060283BC:
    .4byte tries
.L_pool_060283C0:
    .4byte STORED_GHOSTS
.L_ghost_data_060283C4:
    .4byte ghost_data
.L_message_step_060283C8:
    .4byte message_step
.L_message_number_060283CC:
    .4byte message_number
.L_message_waits_060283D0:
    .4byte message_waits
.L_memory_message_new_060283D4:
    .4byte memory_message_new
.L_060283D8:
    mov.l .L_system_status_060285C0, r3
    jsr @r3
    nop
    tst r0, r0
    bf .L_060283E6
    bra .L_06028558
    nop
.L_060283E6:
    mov #0x10, r2
    mov.l .L_memory_step_unused_060285C4, r1
    mov.b r11, @r1
    mov.l .L_state_ticks_060285C8, r3
    mov.w r11, @r3
    mov.b r2, @r13
    mov.b r14, @r9
    mov.b r14, @r10
    bra .L_06028560
    mov.b r14, @r12
.L_060283FA:
    mov.l .L_cartridge_status_060285CC, r2
    jsr @r2
    nop
    tst r0, r0
    bf .L_0602840C
    mov #0xE, r3
    mov.b r3, @r13
    bra .L_06028560
    mov.b r11, @r10
.L_0602840C:
    mov.l .L_cartridge_status_060285CC, r3
    jsr @r3
    nop
    cmp/eq #0x2, r0
    bf .L_06028422
    mov #0x5, r3
    mov.b r14, @r12
    mov.b r3, @r9
    mov.b r14, @r10
    bra .L_060284F8
    mov #0x13, r2
.L_06028422:
    mov #0xE, r1
    mov.b r1, @r13
    bra .L_06028560
    mov.b r11, @r10
.L_0602842A:
    mov.b @r10, r2
    tst r2, r2
    bf .L_0602843C
    mov.l .L_pool_060285D0, r3
    jsr @r3
    nop
    mov.l r14, @r15
    bra .L_06028560
    nop
.L_0602843C:
    jsr @r8
    nop
    tst r0, r0
    bt .L_0602844C
    mov.l .L_pool_060285D0, r3
    jsr @r3
    nop
    mov.l r14, @r15
.L_0602844C:
    bra .L_06028560
    mov.b r11, @r12
.L_06028450:
    jsr @r8
    nop
    tst r0, r0
    bt .L_06028468
    mov.l .L_pool_060285D4, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_pool_060285D0, r2
    jsr @r2
    nop
    mov #0x1, r3
    mov.l r3, @r15
.L_06028468:
    bra .L_06028560
    mov.b r11, @r12
.L_0602846C:
    jsr @r8
    nop
    tst r0, r0
    bt .L_060284A0
    mov.l .L_clear_choices_060285D8, r3
    jsr @r3
    nop
    mov.l .L_answer_yes_060285DC, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_06028492
    mov #0x3, r1
    mov.l .L_tries_060285E0, r2
    mov.b r1, @r9
    mov.b r14, @r10
    mov.b r11, @r2
    mov.b r14, @r12
    bra .L_0602849C
    mov #0x11, r1
.L_06028492:
    mov #0x2, r2
    mov.b r14, @r12
    mov #0xF, r1
    mov.b r2, @r9
    mov.b r14, @r10
.L_0602849C:
    bra .L_06028560
    mov.b r1, @r13
.L_060284A0:
    bra .L_06028560
    mov.b r11, @r12
.L_060284A4:
    mov.l .L_format_system_memory_060285E4, r3
    jsr @r3
    nop
    tst r0, r0
    bf .L_060284BE
    mov #0x3, r3
    mov.b r14, @r12
    mov #0x2B, r2
    mov.b r3, @r9
    mov.b r14, @r10
    mov.b r2, @r13
    bra .L_06028526
    mov #0x0, r4
.L_060284BE:
    mov #0x3, r1
    mov.l .L_tries_060285E0, r2
    mov.b @r2, r3
    extu.b r3, r3
    cmp/ge r1, r3
    bt .L_060284CE
    bra .L_0602853E
    mov #0x11, r0
.L_060284CE:
    mov #0x4, r0
    mov.b r14, @r12
    mov #0xF, r3
    mov.b r0, @r9
    mov.b r14, @r10
    bra .L_06028560
    mov.b r3, @r13
.L_060284DC:
    jsr @r8
    nop
    tst r0, r0
    bt .L_0602850A
    mov.l .L_clear_choices_060285D8, r3
    jsr @r3
    nop
    mov.l .L_answer_yes_060285DC, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_060284FC
    mov #0x14, r2
    mov.l .L_tries_060285E0, r1
    mov.b r11, @r1
.L_060284F8:
    bra .L_06028560
    mov.b r2, @r13
.L_060284FC:
    mov.b r14, @r12
    mov #0x2, r2
    mov.b r2, @r9
    mov #0xF, r1
    mov.b r14, @r10
    bra .L_06028560
    mov.b r1, @r13
.L_0602850A:
    bra .L_06028560
    mov.b r11, @r12
.L_0602850E:
    mov.l .L_format_cartridge_060285E8, r3
    jsr @r3
    nop
    tst r0, r0
    bf .L_06028530
    mov.b r14, @r12
    mov #0x6, r3
    mov.b r3, @r9
    mov #0xE, r2
    mov.b r14, @r10
    mov #0x1, r4
    mov.b r2, @r13
.L_06028526:
    mov.l .L_save_device_status_060285EC, r3
    jsr @r3
    nop
    bra .L_06028560
    nop
.L_06028530:
    mov.l .L_tries_060285E0, r2
    mov #0x3, r1
    mov.b @r2, r3
    extu.b r3, r3
    cmp/ge r1, r3
    bt .L_06028542
    mov #0x14, r0
.L_0602853E:
    bra .L_06028560
    mov.b r0, @r13
.L_06028542:
    mov #0x7, r0
    mov.b r14, @r12
    mov #0xF, r3
    mov.b r0, @r9
    mov.b r14, @r10
    bra .L_06028560
    mov.b r3, @r13
.L_06028550:
    jsr @r8
    nop
    tst r0, r0
    bt .L_0602855E
.L_06028558:
    mov #0xD, r3
    bra .L_06028560
    mov.b r3, @r13
.L_0602855E:
    mov.b r11, @r12
.L_06028560:
    mov.l @r15, r0
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
