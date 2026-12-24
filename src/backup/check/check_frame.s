/* check_frame: CCE's 06028000-060282FD
 * The backup check's step, called by the main program before the title, by check_state: the logos
 * fade in, wait and fade out (1-3, 4-6), the notice (7), then the console's memory (0B) and the
 * saves (0C) with their questions, and the end (0D: sound output set, returns 1). 0E: a link
 * error's picture. Over the modem it loads the save without asking. */

/* Ultimate, logo_skip_bkup:
 * Any button hurries the logos before the backup check (src/main/main/hurry_logos.s): BKUP.BIN's side.
 *
 * The frame routine's check that the state is inside its switch's table
 * becomes the jump to logo_skip, which makes the same check. The fade routine
 * no longer sets its step to 3 each frame; logo_skip sets it before.
 */

    .global check_frame
check_frame:
    mov.l r14, @-r15
    tst r4, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x0, r12
    mov.l .L_check_state_06028064, r13
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r12, r8
    mov.l .L_state_start_0602805C, r9
    mov.l .L_pool_06028060, r10
    bt/s .L_060280A2
    mov #0x1, r11
    mov.l .L_link_reset_06028068, r3
    jsr @r3
    nop
    mov #0x3, r3
    mov.l .L_DAT_06036F3A_06028070, r1
    mov.l .L_error_state_0602806C, r2
    mov.l .L_DAT_06036F38_06028074, r0
    mov.b r12, @r2
    mov.w r3, @r1
    mov.b r12, @r0
    mov.b r12, @r13
    mov.b r11, @r9
    mov.l .L_messages_loaded_06028078, r3
    mov.b r12, @r3
    mov.l .L_DAT_06036F3D_0602807C, r2
    mov.b r12, @r2
    mov.l .L_message_shown_06028080, r1
    mov.l .L_setup_vdp2_06028084, r3
    jsr @r3
    mov.b r12, @r1
    mov.l .L_pool_06028088, r2
    mov.l .L_pool_0602808C, r3
    mov.w r2, @r3
    mov.b @r10, r0
    tst r0, r0
    bt .L_06028098
    mov.l .L_pool_06028090, r5
    mov.l .L_DAT_060367B4_06028094, r4
    bra .L_0602809C
    nop
    .balign 4
.L_state_start_0602805C:
    .4byte state_start
.L_pool_06028060:
    .4byte main_xband_on
.L_check_state_06028064:
    .4byte check_state
.L_link_reset_06028068:
    .4byte link_reset
.L_error_state_0602806C:
    .4byte error_state
.L_DAT_06036F3A_06028070:
    .4byte DAT_06036F3A
.L_DAT_06036F38_06028074:
    .4byte DAT_06036F38
.L_messages_loaded_06028078:
    .4byte messages_loaded
.L_DAT_06036F3D_0602807C:
    .4byte DAT_06036F3D
.L_message_shown_06028080:
    .4byte message_shown
.L_setup_vdp2_06028084:
    .4byte setup_vdp2
.L_pool_06028088:
    .4byte 0x000080C3
.L_pool_0602808C:
    .4byte 0x25F80000
.L_pool_06028090:
    .4byte 0x00220000
.L_DAT_060367B4_06028094:
    .4byte DAT_060367B4
.L_06028098:
    mov.l .L_pool_060280E0, r5
    mov.l .L_DAT_060367C0_060280E4, r4
.L_0602809C:
    mov.l .L_pool_060280E8, r2
    jsr @r2
    nop
.L_060280A2:
    mov.l .L_link_step_060280EC, r3
    jsr @r3
    nop
    mov.b @r10, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_060280BC
    mov.l .L_pool_060280F0, r3
    mov.w @r3, r2
    tst r2, r2
    bt .L_060280BC
    mov #0xE, r1
    mov.b r1, @r13
.L_060280BC:
    mov.l .L_state_ticks_060280F4, r14
    mov #0x4, r6
    mov.l .L_pool_060280F8, r3
    mov #0x55, r5
    mov.b @r9, r4
    mov.b @r3, r7
    mov.b @r13, r0
    /* == Ultimate: logo_skip_bkup == */
    mov.l .L_pool_060280D0, r1  /* was the state check */
    jmp @r1
    nop
    .balign 4
.L_pool_060280D0:
    .4byte main_hurry_logos  /* logo_skip */
    shll r0
    mov r0, r1
    mova DAT_060280FC, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
    .balign 4
.L_base_060280E0:
.L_pool_060280E0:
    .4byte 0x00220000
.L_DAT_060367C0_060280E4:
    .4byte DAT_060367C0
.L_pool_060280E8:
    .4byte main_load_file
.L_link_step_060280EC:
    .4byte link_step
.L_pool_060280F0:
    .4byte main_link_error
.L_state_ticks_060280F4:
    .4byte state_ticks
.L_pool_060280F8:
    .4byte 0x002FD5BB
    .balign 4
DAT_060280FC:
    .2byte .L_0602811A - .L_base_060280E0
    .2byte .L_06028144 - .L_base_060280E0
    .2byte .L_0602815E - .L_base_060280E0
    .2byte .L_06028180 - .L_base_060280E0
    .2byte .L_060281A2 - .L_base_060280E0
    .2byte .L_060281BC - .L_base_060280E0
    .2byte .L_06028210 - .L_base_060280E0
    .2byte .L_0602823E - .L_base_060280E0
    .2byte .L_060282E4 - .L_base_060280E0
    .2byte .L_060282E4 - .L_base_060280E0
    .2byte .L_060282E4 - .L_base_060280E0
    .2byte .L_0602826C - .L_base_060280E0
    .2byte .L_06028284 - .L_base_060280E0
    .2byte .L_060282A4 - .L_base_060280E0
    .2byte .L_060282E0 - .L_base_060280E0
.L_0602811A:
    mov.b @r10, r1
    tst r1, r1
    bt .L_06028128
    bsr draw_notice
    mov.b r6, @r13
    bra .L_0602813A
    nop
.L_06028128:
    exts.b r7, r7
    tst r7, r7
    bt .L_06028136
    bsr draw_logo_again
    mov.b r11, @r13
    bra .L_0602813A
    nop
.L_06028136:
    bsr draw_logo
    mov.b r6, @r13
.L_0602813A:
    mov.l .L_start_fade_in_06028298, r3
    jsr @r3
    mov.w r12, @r14
    bra .L_060282E4
    nop
.L_06028144:
    mov.w @r14, r1
    add #0x1, r1
    mov.w r1, @r14
    mov.w @r14, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bt .L_06028156
    bra .L_060282E4
    nop
.L_06028156:
    mov #0x2, r1
    mov.b r1, @r13
    bra .L_060282E4
    mov.w r12, @r14
.L_0602815E:
    mov.w @r14, r2
    add #0x1, r2
    mov.w r2, @r14
    mov.w @r14, r1
    mov #0x78, r2
    extu.w r1, r1
    cmp/gt r2, r1
    bt .L_06028172
    bra .L_060282E4
    nop
.L_06028172:
    mov #0x3, r0
    mov.l .L_start_fade_out_0602829C, r1
    mov.b r0, @r13
    jsr @r1
    mov.w r12, @r14
    bra .L_060282E4
    nop
.L_06028180:
    mov.w @r14, r2
    add #0x1, r2
    mov.w r2, @r14
    mov.w @r14, r1
    extu.w r1, r1
    cmp/gt r5, r1
    bt .L_06028192
    bra .L_060282E4
    nop
.L_06028192:
    mov.b r6, @r13
    mov.l .L_start_fade_in_06028298, r1
    jsr @r1
    mov.w r12, @r14
    bsr draw_logo
    nop
    bra .L_060282E4
    nop
.L_060281A2:
    mov.w @r14, r1
    add #0x1, r1
    mov.w r1, @r14
    mov.w @r14, r2
    extu.w r2, r2
    cmp/gt r5, r2
    bt .L_060281B4
    bra .L_060282E4
    nop
.L_060281B4:
    mov #0x5, r2
    mov.b r2, @r13
    bra .L_060282E4
    mov.w r12, @r14
.L_060281BC:
    mov.b @r10, r0
    tst r0, r0
    bt/s .L_060281E4
    mov #0x6, r4
    mov.w @r14, r2
    add #0x1, r2
    mov.w r2, @r14
    mov #0x78, r2
    mov.w @r14, r1
    extu.w r1, r1
    cmp/gt r2, r1
    bt .L_060281D8
    bra .L_060282E4
    nop
.L_060281D8:
    mov.b r4, @r13
    mov.l .L_start_fade_out_0602829C, r1
    jsr @r1
    mov.w r12, @r14
    bra .L_060282E4
    nop
.L_060281E4:
    exts.b r7, r7
    tst r7, r7
    bt .L_060281F0
    mov #0xD, r2
    bra .L_060282E4
    mov.b r2, @r13
.L_060281F0:
    mov.w @r14, r0
    mov #0x78, r1
    add #0x1, r0
    mov.w r0, @r14
    mov.w @r14, r2
    extu.w r2, r2
    cmp/gt r1, r2
    bt .L_06028204
    bra .L_060282E4
    nop
.L_06028204:
    mov.b r4, @r13
    mov.l .L_start_fade_out_0602829C, r2
    jsr @r2
    mov.w r12, @r14
    bra .L_060282E4
    nop
.L_06028210:
    mov.w @r14, r2
    add #0x1, r2
    mov.w r2, @r14
    mov.w @r14, r1
    extu.w r1, r1
    cmp/gt r5, r1
    bf .L_060282E4
    mov #0x7, r1
    mov.l .L_start_fade_in_06028298, r2
    mov.b r1, @r13
    jsr @r2
    mov.w r12, @r14
    mov.b @r10, r0
    tst r0, r0
    bt .L_06028236
    bsr draw_notice_modem
    nop
    bra .L_060282E4
    nop
.L_06028236:
    bsr draw_notice
    nop
    bra .L_060282E4
    nop
.L_0602823E:
    mov.w @r14, r1
    add #0x1, r1
    mov.w r1, @r14
    mov.w @r14, r2
    extu.w r2, r2
    cmp/gt r5, r2
    bf .L_060282E4
    mov.b @r10, r0
    tst r0, r0
    bt .L_0602825A
    bsr load_save_only
    nop
    bra .L_0602828C
    nop
.L_0602825A:
    mov.b @r3, r0
    tst r0, r0
    bt .L_06028264
    bra .L_06028268
    mov #0xD, r2
.L_06028264:
    mov.b r11, @r9
    mov #0xB, r2
.L_06028268:
    bra .L_060282E4
    mov.b r2, @r13
.L_0602826C:
    bsr memory_step
    nop
    tst r0, r0
    bt .L_06028280
    mov.l .L_messages_loaded_060282A0, r2
    mov #0xC, r3
    mov.b r3, @r13
    mov.b r12, @r2
    bra .L_060282E4
    mov.b r11, @r9
.L_06028280:
    bra .L_060282E4
    mov.b r12, @r9
.L_06028284:
    bsr saves_step
    nop
    tst r0, r0
    bt .L_06028292
.L_0602828C:
    mov #0xD, r3
    bra .L_060282E4
    mov.b r3, @r13
.L_06028292:
    bra .L_060282E4
    mov.b r12, @r9
    .2byte 0xFFFF
    .balign 4
.L_start_fade_in_06028298:
    .4byte start_fade_in
.L_start_fade_out_0602829C:
    .4byte start_fade_out
.L_messages_loaded_060282A0:
    .4byte messages_loaded
.L_060282A4:
    mov.l .L_message_shown_06028384, r2
    mov.b @r2, r0
    cmp/eq #0x1, r0
    bf .L_060282CC
    mov.l .L_pool_06028388, r14
    mov #0x40, r6
    mov.l .L_DAT_06035374_0602838C, r4
    mov.l .L_copy_bytes_06028390, r1
    jsr @r1
    mov r14, r5
    mov.w .L_wpool_06028380, r6
    mov.l .L_pool_06028394, r4
    mov.l .L_fill_map_char_06028398, r3
    jsr @r3
    mov r14, r5
    mov.w .L_wpool_06028380, r6
    mov.l .L_pool_0602839C, r4
    mov.l .L_fill_map_char_06028398, r2
    jsr @r2
    mov r14, r5
.L_060282CC:
    mov.l .L_save_output_setting_060283A0, r3
    jsr @r3
    nop
    mov.l .L_pool_060283A4, r2
    jsr @r2
    nop
    mov.l .L_pool_060283A8, r3
    mov.b r11, @r3
    bra .L_060282E4
    mov r11, r8
.L_060282E0:
    bsr link_error_step
    nop
.L_060282E4:
    mov.l .L_fade_step_060283AC, r2
    jsr @r2
    nop
    mov r8, r0
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
