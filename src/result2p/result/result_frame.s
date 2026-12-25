/* result_frame: CCE's 06028000-0602811F
 * The two-player result's step, called by the main program: sets the pages up at the first call,
 * keeps the link going, and on a link error stops everything, shows its picture and leaves. Returns
 * result_answer: 0 while it runs, then 1 for the menu or 2 to stop. */
    .global result_frame
result_frame:
    mov.l r14, @-r15
    tst r4, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.l .L_link_lost_060280D0, r12
    mov.l .L_result_answer_060280D4, r14
    bt/s .L_0602804A
    mov #0x0, r13
    mov #0x1, r3
    mov.l .L_pool_060280D8, r2
    mov.b r3, @r2
    mov.b r13, @r12
    mov.l .L_pool_060280DC, r3
    jsr @r3
    mov #0x15, r4
    bsr copy_lap_times
    mov.b r13, @r14
    bsr result_setup
    nop
    mov.l .L_set_layer_priorities_060280E0, r2
    jsr @r2
    nop
    mov.l .L_pool_060280E4, r3
    jsr @r3
    nop
    mov.l .L_pool_060280E8, r2
    jsr @r2
    mov #0x0, r4
    mov.l .L_scroll_vblank_060280EC, r4
    mov.l .L_pool_060280F0, r3
    jsr @r3
    nop
    mov.l .L_times_task_060280F4, r4
    mov.l .L_start_task_060280F8, r2
    jsr @r2
    nop
.L_0602804A:
    mov.l .L_link_step_060280FC, r3
    jsr @r3
    nop
    mov.l .L_link_lost_ticks_06028100, r4
    mov.b @r12, r0
    tst r0, r0
    bt .L_06028092
    mov.w @r4, r3
    add #0x1, r3
    mov.w r3, @r4
    mov.l .L_pool_06028104, r2
    mov.b @r2, r0
    cmp/eq #0x3, r0
    bf .L_06028072
    mov.l .L_link_close_06028108, r1
    jsr @r1
    nop
    mov #0x2, r3
    bra .L_060280BE
    mov.b r3, @r14
.L_06028072:
    mov.l .L_pool_0602810C, r1
    mov.w .L_wpool_060280CC, r3
    mov.w @(2, r1), r0
    extu.w r0, r0
    tst r3, r0
    bf .L_06028088
    mov.l .L_link_lost_ticks_06028100, r0
    mov.w .L_wpool_060280CE, r3
    mov.w @r0, r2
    cmp/gt r3, r2
    bf .L_060280BE
.L_06028088:
    mov.l .L_pool_06028110, r1
    jsr @r1
    nop
    bra .L_060280BE
    nop
.L_06028092:
    mov.l .L_pool_06028114, r2
    mov.w @r2, r0
    tst r0, r0
    bt .L_060280BE
    mov.w r13, @r4
    mov.l .L_pool_06028118, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_pool_0602811C, r2
    jsr @r2
    nop
    mov.l .L_pool_060280E4, r2
    mov #0x1, r3
    jsr @r2
    mov.b r3, @r12
    mov.l .L_pool_06028104, r2
    mov.b @r2, r0
    cmp/eq #0x3, r0
    bt .L_060280BE
    mov.l .L_pool_06028114, r1
    bsr show_link_error
    mov.w @r1, r4
.L_060280BE:
    mov.b @r14, r0
    lds.l @r15+, pr
    extu.b r0, r0
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_060280CC:
    .2byte 0x0FF8
.L_wpool_060280CE:
    .2byte 0x0384
    .balign 4
.L_link_lost_060280D0:
    .4byte link_lost
.L_result_answer_060280D4:
    .4byte result_answer
.L_pool_060280D8:
    .4byte program_end + 0x94
.L_pool_060280DC:
    .4byte main_play_cd_loop
.L_set_layer_priorities_060280E0:
    .4byte set_layer_priorities
.L_pool_060280E4:
    .4byte main_clear_vblank_routines
.L_pool_060280E8:
    .4byte main_set_frame_rate
.L_scroll_vblank_060280EC:
    .4byte scroll_vblank
.L_pool_060280F0:
    .4byte main_add_vblank_routine
.L_times_task_060280F4:
    .4byte times_task
.L_start_task_060280F8:
    .4byte start_task
.L_link_step_060280FC:
    .4byte link_step
.L_link_lost_ticks_06028100:
    .4byte link_lost_ticks
.L_pool_06028104:
    .4byte SHARED_MODE
.L_link_close_06028108:
    .4byte link_close
.L_pool_0602810C:
    .4byte main_pads
.L_pool_06028110:
    .4byte main_xband_leave
.L_pool_06028114:
    .4byte main_link_error
.L_pool_06028118:
    .4byte main_pause_cd
.L_pool_0602811C:
    .4byte main_tasks_init
