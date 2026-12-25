/* records_table_step: CCE's 0603372E-060338C5
 * The table of the records screen: draws it when the choice has stayed 20 ticks; in time attack one
 * button shows the sections' page and one starts the replay. */
    .global records_table_step
records_table_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_060337E8, r11
    mov.w @(2, r11), r0
    mov.l .L_records_page_060337EC, r12
    extu.w r0, r9
    mov.l .L_records_table_step_now_060337F0, r13
    mov.b @r13, r0
    cmp/eq #0x0, r0
    bf/s .L_06033752
    mov #0x0, r14
    bra .L_060338B6
    nop
.L_06033752:
    cmp/eq #0x1, r0
    bt .L_06033766
    cmp/eq #0x2, r0
    bt .L_060337A0
    cmp/eq #0x3, r0
    bf .L_06033762
    bra .L_060338A6
    nop
.L_06033762:
    bra .L_060338B6
    nop
.L_06033766:
    mov.l .L_clear_records_list_060337F4, r2
    jsr @r2
    nop
    mov.b @r12, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_06033784
    mov.l .L_set_nbg3_scroll_060337E0, r2
    mov #0x8, r5
    jsr @r2
    mov #0x0, r4
    mov.w .L_wpool_060337C8, r3
    mov.l .L_pool_060337F8, r2
    bra .L_06033792
    mov.w r3, @r2
.L_06033784:
    mov.l .L_pool_060337FC, r5
    mov.l .L_set_nbg3_scroll_060337E0, r3
    jsr @r3
    mov #0x0, r4
    mov.w .L_wpool_060337CA, r2
    mov.l .L_pool_060337F8, r3
    mov.w r2, @r3
.L_06033792:
    mov #0x2, r3
    mov.l .L_sections_page_step_06033804, r2
    mov.l .L_select_substep_06033800, r1
    mov.b r14, @r1
    mov.b r3, @r13
    bra .L_060338B6
    mov.b r14, @r2
.L_060337A0:
    bsr scroll_records
    nop
    mov.w @r11, r4
    extu.w r4, r4
    mov.w .L_wpool_060337CC, r3
    tst r4, r3
    bf .L_060337B4
    mov.w .L_wpool_060337CE, r2
    tst r4, r2
    bt .L_0603380C
.L_060337B4:
    bsr clear_records
    nop
    mov.l .L_records_scroll_060337D4, r4
    mov.l .L_pool_060337D8, r2
    jsr @r2
    nop
    mov.l .L_records_still_ticks_06033808, r3
    mov.l r14, @r3
    bra .L_060338B6
    mov.b r14, @r13
.L_wpool_060337C8:
    .2byte 0x01E0
.L_wpool_060337CA:
    .2byte 0x0174
.L_wpool_060337CC:
    .2byte 0x1000
.L_wpool_060337CE:
    .2byte 0x2000
    .balign 4
.L_menu_state_060337D0:
    .4byte menu_state
.L_records_scroll_060337D4:
    .4byte records_scroll
.L_pool_060337D8:
    .4byte main_remove_vblank_routine
.L_records_colours_060337DC:
    .4byte records_colours
.L_set_nbg3_scroll_060337E0:
    .4byte set_nbg3_scroll
.L_pool_060337E4:
    .4byte main_stop_sound
.L_pool_060337E8:
    .4byte main_pads
.L_records_page_060337EC:
    .4byte records_page
.L_records_table_step_now_060337F0:
    .4byte records_table_step_now
.L_clear_records_list_060337F4:
    .4byte clear_records_list
.L_pool_060337F8:
    .4byte 0x25F800CE
.L_pool_060337FC:
    .4byte 0x0000FF48
.L_select_substep_06033800:
    .4byte select_substep
.L_sections_page_step_06033804:
    .4byte sections_page_step
.L_records_still_ticks_06033808:
    .4byte records_still_ticks
.L_0603380C:
    mov.b @r12, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_060338B6
    mov.l .L_pool_06033920, r10
    mov.w .L_wpool_06033916, r2
    tst r9, r2
    bt .L_06033830
    mov #0x3, r6
    mov #0x1, r5
    jsr @r10
    mov #0x0, r4
    mov.l .L_sections_page_step_06033924, r1
    mov #0x3, r3
    mov.b r3, @r13
    mov #0x1, r2
    bra .L_060338B6
    mov.b r2, @r1
.L_06033830:
    mov.w .L_wpool_06033918, r0
    tst r0, r9
    bt .L_060338B6
    mov.w @r11, r3
    mov.w .L_wpool_0603391A, r2
    extu.w r3, r3
    tst r2, r3
    bt .L_0603386E
    mov #0x3, r6
    mov #0x1, r5
    jsr @r10
    mov #0x0, r4
    mov.l .L_replay_disc_ghost_06033928, r2
    mov #0xD, r1
    mov.l .L_select_state_0603392C, r0
    mov #0x1, r3
    mov.b r3, @r2
    mov #0x0, r3
    mov.l .L_start_fade_out_06033934, r2
    mov.b r1, @r0
    mov.b r14, @r13
    mov.l .L_records_ticks_06033930, r1
    mov.l r3, @r1
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0603386E:
    mov.b @(1, r12), r0
    mov.l .L_has_stored_lap_06033938, r3
    jsr @r3
    mov r0, r4
    tst r0, r0
    bt .L_060338B6
    mov #0x3, r6
    mov #0x1, r5
    jsr @r10
    mov #0x0, r4
    mov #0xD, r2
    mov.l .L_select_state_0603392C, r1
    mov.l .L_replay_disc_ghost_06033928, r3
    mov.l .L_records_ticks_06033930, r0
    mov.b r14, @r3
    mov.b r2, @r1
    mov #0x0, r2
    mov.l .L_start_fade_out_06033934, r3
    mov.b r14, @r13
    mov.l r2, @r0
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_060338A6:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra best_sections_page
    mov.l @r15+, r14
.L_060338B6:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
