/* main: CCE's 06005200-06005307
 * The program the console starts, and the loop that runs the game: sets up, then for ever loads the
 * program next_program picks to 06028000 and calls it once a frame until it returns something other
 * than 0. */

/* Ultimate, crash:
 * The crash screen (src/crash.c, tools/crash.py) loaded at boot.
 *
 * CCE's kernel calls its init (06005308) once, from its entry (0600521A),
 * with interrupts on. It comes here instead: the init as before, then
 * DAYTONA/CRASH.BIN through the kernel's own file load (060058B4) into low
 * work RAM at 00200000, which the init has just cleared and nothing uses
 * until the first race (its replay buffer), and from there to CRASH_AT.
 * The load reads whole sectors, and the file's room ends where the main
 * program's code starts (060191A8), hence the stop on the way. Then the
 * scratch is cleared again, the cache's lines for the blob are purged, and
 * the blob's crash_init installs the exception vectors and the VBlank
 * watchdog. A disc without the file gets no crash screen.
 */

    .global main
main:
    mov.w .L_wpool_060052B8, r3
    ldc r3, sr
    mov.l .L_set_stack_060052BC, r2
    jsr @r2
    nop
    mov.l .L_install_cce_exceptions_060052C0, r1
    jsr @r1
    nop
    mov.l .L_xband_on_060052C4, r3
    mov #0x0, r12
    mov.b r12, @r3
    mov r12, r2
    ldc r2, sr
    /* == Ultimate: crash == */
    bsr init_and_load_crash_screen  /* was bsr 06005308, CCE's init */
    nop
    mov r12, r14
    mov.l .L_soft_reset_asked_060052C8, r3
    mov.b r14, @r3
    mov.l .L_wait_frame_060052CC, r8
    mov.l .L_link_mode_on_060052D0, r9
    mov.l .L_frame_count_060052D4, r10
    mov.l .L_frame_ready_060052D8, r11
    mov.l .L_pool_060052DC, r13
.L_0600522E:
    mov #0x0, r3
    ldc r3, sr
    mov.l .L_next_program_060052E0, r2
    jsr @r2
    mov r14, r4
    mov.l .L_call_r5_060052E4, r3
    mov r13, r5
    jsr @r3
    mov #0x1, r4
    jsr @r8
    nop
.L_06005244:
    mov.b r12, @r11
    mov.b @r9, r0
    tst r0, r0
    bt .L_06005264
    mov.l .L_xband_on_060052C4, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_0600525E
    mov.l .L_xband_step_060052E8, r2
    jsr @r2
    nop
    bra .L_06005264
    nop
.L_0600525E:
    mov.l .L_link_step_060052EC, r2
    jsr @r2
    nop
.L_06005264:
    /* == Ultimate: a step more every fifth picture at 50 Hz == */
    mov.l .L_pal_step, r3
    jsr @r3
    nop
    tst r0, r0
    bf/s .L_stepped  /* it ended the program: that was this pass's step */
    mov r0, r14
    mov.l .L_call_r5_060052E4, r3
    mov r13, r5
    jsr @r3
    mov #0x0, r4
    mov.l .L_tasks_run_060052F0, r2
    jsr @r2
    mov r0, r14
    mov.l .L_fade_step_060052F4, r3
    jsr @r3
    nop
    mov.l .L_cd_fade_step_060052F8, r2
    jsr @r2
    nop
.L_stepped:
    mov.l .L_ring_sound_driver_060052FC, r3
    jsr @r3
    nop
    mov.l .L_step_files_06005300, r2
    jsr @r2
    nop
    mov.l .L_soft_reset_asked_060052C8, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_06005298
    bsr do_soft_reset
    nop
    mov r0, r14
.L_06005298:
    mov #0x1, r3
    jsr @r8
    mov.b r3, @r11
    /* The main loop's adding to frame_count. The crash test puts its crash here. */
    .global count_a_frame
count_a_frame:
    mov.l @r10, r2
    add #0x1, r2
    mov.l r2, @r10
    mov.b @r9, r0
    tst r0, r0
    bt .L_060052B0
    mov.l .L_link_check_reset_button_06005304, r3
    jsr @r3
    nop
.L_060052B0:
    tst r14, r14
    bt .L_06005244
    bra .L_0600522E
    nop
.L_wpool_060052B8:
    .2byte 0x00F0
    .2byte 0xFFFF
    .balign 4
.L_set_stack_060052BC:
    .4byte set_stack
.L_install_cce_exceptions_060052C0:
    .4byte install_cce_exceptions
.L_xband_on_060052C4:
    .4byte xband_on
.L_soft_reset_asked_060052C8:
    .4byte soft_reset_asked
.L_wait_frame_060052CC:
    .4byte wait_frame
.L_link_mode_on_060052D0:
    .4byte link_mode_on
.L_frame_count_060052D4:
    .4byte frame_count
.L_frame_ready_060052D8:
    .4byte frame_ready
.L_pool_060052DC:
    .4byte 0x06028000
.L_next_program_060052E0:
    .4byte next_program
.L_pal_step:
    .4byte pal_step
.L_call_r5_060052E4:
    .4byte call_r5
.L_xband_step_060052E8:
    .4byte xband_step
.L_link_step_060052EC:
    .4byte link_step
.L_tasks_run_060052F0:
    .4byte tasks_run
.L_fade_step_060052F4:
    .4byte fade_step
.L_cd_fade_step_060052F8:
    .4byte cd_fade_step
.L_ring_sound_driver_060052FC:
    .4byte ring_sound_driver
.L_step_files_06005300:
    .4byte step_files
.L_link_check_reset_button_06005304:
    .4byte link_check_reset_button
