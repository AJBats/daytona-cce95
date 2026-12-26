/* check_soft_reset: CCE's 060053E6-06005477
 * Asks for a soft reset when either pad holds A, B, C and Start. Not with the modem. */
    .global check_soft_reset
check_soft_reset:
    mov.l .L_xband_on_0600546C, r2
    mov.b @r2, r0
    tst r0, r0
    bf .L_0600540A
    mov.w .L_wpool_06005412, r5
    mov.l .L_pads_06005470, r4
    mov.w @r4, r3
    extu.w r3, r3
    and r5, r3
    cmp/eq r5, r3
    bf .L_0600540A
    mov.w @(2, r4), r0
    extu.w r0, r0
    tst r5, r0
    bt .L_0600540A
    mov.l .L_soft_reset_asked_06005474, r2
    mov #0x1, r3
    mov.b r3, @r2
.L_0600540A:
    rts
    nop
.L_wpool_0600540E:
    .2byte 0x7FFF
.L_wpool_06005410:
    .2byte (SHARED_END - SHARED) / 4
.L_wpool_06005412:
    .2byte 0x0F00
    .balign 4
.L_boot_step_06005414:
    .4byte boot_step
.L_unused_boot_flag_06005418:
    .4byte unused_boot_flag
.L_pool_0600541C:
    .4byte VDP2_TVMD
.L_pool_06005420:
    .4byte SYS_CHGSYSCK
.L_init_vdp1_06005424:
    .4byte init_vdp1
.L_init_vblank_06005428:
    .4byte init_vblank
.L_start_slave_0600542C:
    .4byte start_slave
.L_init_files_06005430:
    .4byte init_files
.L_init_pads_06005434:
    .4byte init_pads
.L_frame_count_06005438:
    .4byte frame_count
.L_pool_0600543C:
    .4byte LOW_RAM
.L_pool_06005440:
    .4byte 0x00008000
.L_pool_06005444:
    .4byte SHARED_RACE_TIME
.L_link_find_modem_06005448:
    .4byte link_find_modem
.L_init_vdp2_0600544C:
    .4byte init_vdp2
.L_init_text_06005450:
    .4byte init_text
.L_reset_program_flags_06005454:
    .4byte reset_program_flags
.L_tasks_init_06005458:
    .4byte tasks_init
.L_clear_vblank_routines_0600545C:
    .4byte clear_vblank_routines
.L_start_sound_driver_06005460:
    .4byte start_sound_driver
.L_load_sounds_06005464:
    .4byte load_sounds
.L_soft_reset_on_06005468:
    .4byte soft_reset_on
.L_xband_on_0600546C:
    .4byte xband_on
.L_pads_06005470:
    .4byte pads
.L_soft_reset_asked_06005474:
    .4byte soft_reset_asked
