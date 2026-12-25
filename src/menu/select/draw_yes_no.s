/* draw_yes_no: CCE's 0602CA6E-0602CBEF
 * Draws one player's choice of two at 002FD5BA. */
    .global draw_yes_no
draw_yes_no:
    mov #0x0, r7
    mov.w .L_wpool_0602CB06, r5
    mov #0x2, r6
    mov.l .L_pool_0602CB2C, r3
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    mov.l .L_pool_0602CB30, r2
    mov r5, r4
    mov.l r12, @-r15
    add #-0x30, r4
    mov.l r11, @-r15
    exts.b r14, r12
    mov.l r10, @-r15
    shll2 r12
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x10, r15
    mov.b @r3, r9
    mov r15, r13
    mov.b @r2, r8
    mov r9, r0
    add #0x8, r13
    cmp/eq #0x4, r0
    bf/s .L_0602CB38
    add r13, r12
    mov.l .L_yes_no_choices_0602CB34, r1
    exts.b r14, r9
    exts.b r14, r0
    tst r9, r9
    mov.b @(r0, r1), r1
    mov.b r1, @r15
    bf/s .L_0602CAB8
    mov #0x20, r10
    bra .L_0602CABA
    mov #0x36, r11
.L_0602CAB8:
    mov #0x49, r11
.L_0602CABA:
    cmp/eq r9, r8
    bt .L_0602CAE2
    mov r12, r4
.L_0602CAC0:
    mov.w r5, @r4
    add #0x2, r7
    add #0x2, r4
    cmp/ge r6, r7
    mov.w r5, @r4
    bf/s .L_0602CAC0
    add #0x2, r4
    exts.b r14, r2
    mov.b @r15, r3
    shll2 r2
    add r13, r2
    shll r3
    add r3, r2
    mov.w .L_wpool_0602CB08, r3
    mov.w r3, @r2
    bra .L_0602CB92
    nop
.L_0602CAE2:
    mov r12, r5
.L_0602CAE4:
    mov.w r4, @r5
    add #0x2, r7
    add #0x2, r5
    cmp/ge r6, r7
    mov.w r4, @r5
    bf/s .L_0602CAE4
    add #0x2, r5
    exts.b r14, r2
    mov.b @r15, r3
    shll2 r2
    add r13, r2
    shll r3
    add r3, r2
    mov.w .L_wpool_0602CB0A, r3
    mov.w r3, @r2
    bra .L_0602CB92
    nop
.L_wpool_0602CB06:
    .2byte 0x00C0
.L_wpool_0602CB08:
    .2byte 0x00D0
.L_wpool_0602CB0A:
    .2byte 0x00A0
    .balign 4
.L_flash_count_0602CB0C:
    .4byte flash_count
.L_rival_cycle_speed_0602CB10:
    .4byte rival_cycle_speed
.L_lit_cycle_speed_0602CB14:
    .4byte lit_cycle_speed
.L_pool_0602CB18:
    .4byte SHARED_LEAD_SECONDS
.L_pool_0602CB1C:
    .4byte SHARED_HANDICAP
.L_pool_0602CB20:
    .4byte SHARED_CATCH_UP
.L_start_fade_out_0602CB24:
    .4byte start_fade_out
.L_select_substep_0602CB28:
    .4byte select_substep
.L_pool_0602CB2C:
    .4byte SHARED_MODE
.L_pool_0602CB30:
    .4byte SHARED_MENU_PLAYER
.L_yes_no_choices_0602CB34:
    .4byte yes_no_choices
.L_0602CB38:
    mov.l .L_pool_0602CC58, r0
    mov #0x3C, r11
    mov.b @r0, r1
    mov r9, r0
    mov.b r1, @r15
    cmp/eq #0x3, r0
    bf/s .L_0602CB72
    mov #0x1E, r10
    mov r8, r0
    cmp/eq #0x1, r0
    bf .L_0602CB72
    mov r12, r4
.L_0602CB50:
    mov.w r5, @r4
    add #0x2, r7
    add #0x2, r4
    cmp/ge r6, r7
    mov.w r5, @r4
    bf/s .L_0602CB50
    add #0x2, r4
    exts.b r14, r2
    mov.b @r15, r3
    shll2 r2
    add r13, r2
    shll r3
    add r3, r2
    mov.w .L_wpool_0602CC52, r3
    mov.w r3, @r2
    bra .L_0602CB92
    nop
.L_0602CB72:
    mov r12, r5
.L_0602CB74:
    mov.w r4, @r5
    add #0x2, r7
    add #0x2, r5
    cmp/ge r6, r7
    mov.w r4, @r5
    bf/s .L_0602CB74
    add #0x2, r5
    exts.b r14, r2
    mov.b @r15, r3
    shll2 r2
    add r13, r2
    shll r3
    add r3, r2
    mov.w .L_wpool_0602CC54, r3
    mov.w r3, @r2
.L_0602CB92:
    exts.b r14, r14
    mov.l .L_pool_0602CC5C, r3
    mov #0x3, r2
    mov.l .L_pool_0602CC60, r5
    mov #0x6, r1
    mov.l .L_pool_0602CC64, r4
    extu.b r11, r6
    shll2 r14
    add r13, r14
    mov.l r14, @r15
    mov.w @(2, r14), r0
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r6, @(20, r15)
    mov.l .L_draw_picture_0602CC68, r3
    jsr @r3
    extu.b r10, r7
    mov #0x6, r1
    mov.l .L_pool_0602CC60, r5
    extu.b r10, r7
    mov.l .L_pool_0602CC6C, r4
    mov.l @(16, r15), r2
    mov.w @r2, r3
    extu.w r3, r3
    mov.l r3, @-r15
    mov #0x3, r3
    mov.l .L_pool_0602CC5C, r2
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov.l @(36, r15), r6
    mov.l .L_draw_picture_0602CC68, r3
    jsr @r3
    add #0x5, r7
    add #0x30, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
