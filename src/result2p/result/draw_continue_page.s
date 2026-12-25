/* draw_continue_page: CCE's 06028998-06028BF9
 * Draws the page that asks whether to go on, both answers on the first choice. */
    .global draw_continue_page
draw_continue_page:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0x4, r15
    bsr clear_map
    nop
    mov.l .L_pool_06028A10, r9
    mov #0x1A, r10
    mov.l .L_put_box_06028A0C, r11
    mov #0x4, r12
    mov.l .L_pool_06028A14, r13
    mov #0x0, r14
    mov #0x2E, r8
.L_060289BE:
    mov #0x3, r3
    mov.w .L_wpool_06028A04, r2
    mov #0x12, r1
    mov.l r2, @-r15
    mov r12, r7
    mov.l r9, @-r15
    mov #0x0, r6
    mov.l r3, @-r15
    tst r14, r14
    mov.l r12, @-r15
    mov #0x2F, r3
    mov.l r1, @-r15
    mul.l r3, r14
    sts macl, r3
    add #0x12, r3
    mov.l r3, @-r15
    mov.l r13, @-r15
    bf/s .L_060289EA
    mov r6, r5
    mov.l .L_player_1_map_06028A38, r4
    bra .L_060289EC
    nop
.L_060289EA:
    mov.l .L_player_2_map_06028A08, r4
.L_060289EC:
    jsr @r11
    nop
    mov.l .L_pool_06028A20, r3
    add #0x1C, r15
    mov.b @r3, r2
    extu.b r2, r2
    mov.l r2, @r15
    cmp/eq r14, r2
    bf .L_06028A3C
    mov.w .L_wpool_06028A06, r0
    bra .L_06028A40
    mov.l r0, @-r15
.L_wpool_06028A04:
    .2byte 0x0130
.L_wpool_06028A06:
    .2byte 0x0110
    .balign 4
.L_player_2_map_06028A08:
    .4byte player_2_map
.L_put_box_06028A0C:
    .4byte put_box
.L_pool_06028A10:
    .4byte 0x00013640
.L_pool_06028A14:
    .4byte PAGES_NBG2
.L_DAT_06032758_06028A18:
    .4byte DAT_06032758
.L_pool_06028A1C:
    .4byte 0x00024000
.L_pool_06028A20:
    .4byte SHARED_PLAYER_AHEAD
.L_pool_06028A24:
    .4byte SHARED_RACE_TIME
.L_draw_time_06028A28:
    .4byte draw_time
.L_lap_times_06028A2C:
    .4byte lap_times
.L_pool_06028A30:
    .4byte SHARED_LAP_TIMES
.L_pool_06028A34:
    .4byte SHARED_RACE_LAPS
.L_player_1_map_06028A38:
    .4byte player_1_map
.L_06028A3C:
    mov.w .L_wpool_06028AFA, r1
    mov.l r1, @-r15
.L_06028A40:
    mov.l .L_pool_06028B00, r2
    mov #0x6, r3
    mov.l r2, @-r15
    mov r14, r1
    mov.l r3, @-r15
    mov r14, r0
    mov.l r10, @-r15
    shll2 r1
    mov.l r8, @-r15
    mov r10, r7
    shll r1
    add r0, r1
    shll2 r1
    add #0xD, r1
    mov.l r1, @-r15
    mov #0x0, r6
    mov.l r13, @-r15
    mov.l @(28, r15), r1
    cmp/eq r14, r1
    bf/s .L_06028A70
    mov r6, r5
    mov.l .L_DAT_060327EE_06028B04, r4
    bra .L_06028A72
    nop
.L_06028A70:
    mov.l .L_DAT_06032926_06028B08, r4
.L_06028A72:
    jsr @r11
    nop
    add #0x1C, r15
    mov #0x0, r5
    bsr draw_answer
    mov r14, r4
    add #0x1, r14
    mov.w .L_wpool_06028AFC, r3
    mov #0x3, r2
    mov.l r3, @-r15
    mov #0x12, r1
    mov.l r9, @-r15
    mov #0x2F, r3
    mov.l r2, @-r15
    mov r12, r7
    mul.l r3, r14
    mov #0x0, r6
    mov.l r12, @-r15
    tst r14, r14
    mov.l r1, @-r15
    sts macl, r3
    add #0x12, r3
    mov.l r3, @-r15
    mov.l r13, @-r15
    bf/s .L_06028AAC
    mov r6, r5
    mov.l .L_player_1_map_06028B0C, r4
    bra .L_06028AAE
    nop
.L_06028AAC:
    mov.l .L_player_2_map_06028B10, r4
.L_06028AAE:
    jsr @r11
    nop
    add #0x1C, r15
    mov.l .L_pool_06028B14, r3
    mov.b @r3, r2
    extu.b r2, r2
    cmp/eq r14, r2
    mov.l r2, @r15
    bf .L_06028AC6
    mov.w .L_wpool_06028AFE, r0
    bra .L_06028ACA
    mov.l r0, @-r15
.L_06028AC6:
    mov.w .L_wpool_06028AFA, r1
    mov.l r1, @-r15
.L_06028ACA:
    mov #0x6, r3
    mov.l .L_pool_06028B00, r2
    mov r14, r1
    mov.l r2, @-r15
    mov r14, r0
    mov.l r3, @-r15
    shll2 r1
    mov.l r10, @-r15
    mov r10, r7
    mov.l r8, @-r15
    shll r1
    add r0, r1
    shll2 r1
    add #0xD, r1
    mov #0x0, r6
    mov.l r1, @-r15
    mov.l r13, @-r15
    mov.l @(28, r15), r1
    cmp/eq r14, r1
    bf/s .L_06028B18
    mov r6, r5
    mov.l .L_DAT_060327EE_06028B04, r4
    bra .L_06028B1A
    nop
.L_wpool_06028AFA:
    .2byte 0x0120
.L_wpool_06028AFC:
    .2byte 0x0130
.L_wpool_06028AFE:
    .2byte 0x0110
    .balign 4
.L_pool_06028B00:
    .4byte 0x00011480
.L_DAT_060327EE_06028B04:
    .4byte DAT_060327EE
.L_DAT_06032926_06028B08:
    .4byte DAT_06032926
.L_player_1_map_06028B0C:
    .4byte player_1_map
.L_player_2_map_06028B10:
    .4byte player_2_map
.L_pool_06028B14:
    .4byte SHARED_PLAYER_AHEAD
.L_06028B18:
    mov.l .L_DAT_06032926_06028C40, r4
.L_06028B1A:
    jsr @r11
    nop
    add #0x1C, r15
    mov #0x0, r5
    bsr draw_answer
    mov r14, r4
    add #0x1, r14
    mov #0x2, r3
    cmp/ge r3, r14
    bt .L_06028B32
    bra .L_060289BE
    nop
.L_06028B32:
    mov #0x5, r2
    mov.l .L_DAT_06032BD6_06028C48, r4
    mov #0x0, r6
    mov.w .L_wpool_06028C32, r1
    mov.l r1, @-r15
    mov.l .L_pool_06028C44, r3
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0x2C, r3
    mov.l r3, @-r15
    mov #0x16, r2
    mov.l r12, @-r15
    mov r3, r7
    mov.l r2, @-r15
    mov.l r13, @-r15
    jsr @r11
    mov r6, r5
    mov.w .L_wpool_06028C34, r3
    mov #0xC, r1
    mov.l .L_DAT_06032A5E_06028C50, r4
    mov #0x20, r14
    mov.l .L_pool_06028C4C, r2
    mov #0x0, r6
    mov.l r3, @-r15
    mov r14, r7
    mov.l r2, @-r15
    mov #0x1C, r3
    mov.l r12, @-r15
    mov.l r14, @-r15
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l r13, @-r15
    jsr @r11
    mov r6, r5
    mov #0x8, r1
    mov.l .L_DAT_06033178_06028C58, r4
    mov #0x0, r6
    mov.w .L_wpool_06028C36, r2
    mov.l r2, @-r15
    mov.l .L_pool_06028C54, r3
    mov #0x10, r2
    mov.l r3, @-r15
    mov #0x38, r3
    mov.l r1, @-r15
    mov r3, r7
    mov.l r3, @-r15
    mov.l r14, @-r15
    mov.l r2, @-r15
    mov.l r13, @-r15
    jsr @r11
    mov r6, r5
    mov.l .L_copy_to_vram_06028C5C, r14
    mov.l .L_DAT_0608EFB8_06028C60, r3
    mov.l .L_pool_06028C4C, r5
    mov.l .L_DAT_0608DF98_06028C64, r4
    jsr @r14
    mov.l @r3, r6
    mov.l .L_DAT_0608F57C_06028C68, r2
    mov.l .L_pool_06028C6C, r5
    mov.l .L_DAT_0608EFBC_06028C70, r4
    jsr @r14
    mov.l @r2, r6
    mov.l .L_DAT_0608DF94_06028C74, r3
    mov.l .L_pool_06028C44, r5
    mov.l .L_DAT_0608C5F4_06028C78, r4
    jsr @r14
    mov.l @r3, r6
    mov.l .L_DAT_06093E00_06028C7C, r2
    mov.l .L_pool_06028C54, r5
    mov.l .L_DAT_0608F580_06028C80, r4
    jsr @r14
    mov.l @r2, r6
    mov.l .L_load_colours_06028C84, r14
    mov.w .L_wpool_06028C34, r5
    mov.l .L_DAT_0608EF98_06028C88, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_06028C32, r5
    mov.l .L_DAT_0608DF74_06028C8C, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_06028C38, r5
    mov.l .L_DAT_0608F55C_06028C90, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_06028C36, r5
    mov.l .L_DAT_06093DE0_06028C94, r4
    jsr @r14
    mov #0x10, r6
    add #0x58, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
