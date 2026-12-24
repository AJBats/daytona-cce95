/* link_step: CCE's 06007ED0-06007F7F
 * The link's work each frame over the cable: sends this frame's input, takes the other's. FFFF from
 * either side ends it. */
    .global link_step
link_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov.l .L_link_on_06007F68, r13
    mov.b @r13, r3
    tst r3, r3
    bt .L_06007F48
    mov #0x0, r14
    mov.l .L_vblank_routines_on_06007F6C, r3
    mov.b r14, @r3
    mov.l .L_link_error_06007F70, r11
    mov.l .L_soft_reset_asked_06007F74, r2
    mov.b @r2, r0
    tst r0, r0
    bt .L_06007EF6
    mov #0x4, r1
    mov.w r1, @r11
.L_06007EF6:
    mov.l .L_pool_06007F60, r12
    mov.w @r11, r3
    tst r3, r3
    bt .L_06007F02
    mov.l .L_link_send_value_06007F54, r2
    mov.w r12, @r2
.L_06007F02:
    mov.l .L_link_send_value_06007F54, r3
    mov.l .L_link_exchange_06007F78, r2
    mov.w @r3, r4
    jsr @r2
    extu.w r4, r4
    mov.l .L_link_player_06007F58, r5
    mov.l .L_link_records_06007F7C, r4
    mov.b @r5, r0
    xor #0x1, r0
    mov r0, r3
    shll2 r0
    add r3, r0
    shll2 r0
    exts.b r0, r0
    add r4, r0
    mov.l @(16, r0), r2
    cmp/eq r12, r2
    bf .L_06007F2C
    mov #0x3, r1
    mov.w r1, @r11
    mov.b r14, @r13
.L_06007F2C:
    mov.b @r5, r3
    mov r3, r2
    shll2 r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    add r4, r3
    mov.l @(16, r3), r1
    cmp/eq r12, r1
    bf/s .L_06007F44
    mov #0x1, r2
    mov.b r14, @r13
.L_06007F44:
    mov.l .L_vblank_routines_on_06007F6C, r3
    mov.b r2, @r3
.L_06007F48:
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_link_send_value_06007F54:
    .4byte link_send_value
.L_link_player_06007F58:
    .4byte link_player
.L_pool_06007F5C:
    .4byte link_state + 0x20000000
.L_pool_06007F60:
    .4byte 0x0000FFFF
.L_wait_frame_06007F64:
    .4byte wait_frame
.L_link_on_06007F68:
    .4byte link_on
.L_vblank_routines_on_06007F6C:
    .4byte vblank_routines_on
.L_link_error_06007F70:
    .4byte link_error
.L_soft_reset_asked_06007F74:
    .4byte soft_reset_asked
.L_link_exchange_06007F78:
    .4byte link_exchange
.L_link_records_06007F7C:
    .4byte link_records
