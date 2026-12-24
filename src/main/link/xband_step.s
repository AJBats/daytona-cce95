/* xband_step: CCE's 060195C8-060196ED
 * The link's work each frame over the modem: sends the pad, takes both consoles' into link_records. */
    .global xband_step
xband_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_link_on_06019740, r0
    mov.b @r0, r3
    tst r3, r3
    bt .L_060196DC
    mov.l .L_vblank_routines_on_06019744, r3
    mov #0x0, r8
    mov.l .L_DAT_060072C4_06019748, r5
    mov.b r8, @r3
    mov.l .L_DAT_060133AC_0601974C, r4
    mov.w @r5, r2
    mov.l .L_DAT_0601339C_06019758, r10
    mov.w r2, @r4
    mov.b @(8, r5), r0
    mov r10, r6
    mov.l .L_link_send_value_06019754, r2
    add #0x8, r6
    mov.b r0, @(2, r4)
    mov.b @(11, r5), r0
    mov.b r0, @(4, r4)
    mov.b @(10, r5), r0
    mov.b r0, @(3, r4)
    mov.l .L_pad_types_06019750, r0
    mov.b @r0, r0
    mov.b r0, @(5, r4)
    mov.w @r2, r0
    mov.w r0, @(6, r4)
    mov.l .L_pool_0601975C, r0
    mov.l @r0, r1
    jsr @r1
    mov r10, r5
    mov r0, r4
    exts.w r4, r3
    tst r3, r3
    bt .L_0601962C
    mov.l .L_link_error_06019760, r1
    mov #0x3, r2
    mov.l .L_xband_error_06019764, r3
    mov.w r2, @r1
    mov.w r4, @r3
    mov.l .L_link_on_06019740, r2
    bra .L_060196D6
    mov.b r8, @r2
.L_0601962C:
    mov.l .L_xband_repeat_counters_06019768, r12
    mov #0x0, r13
    mov.l .L_pad_pressed_and_repeat_06019770, r9
    mov r8, r11
    mov.l .L_pad_repeat_delays_0601976C, r14
    add r10, r13
    mov.l .L_xband_records_06019774, r10
.L_0601963A:
    mov r11, r4
    mov.w @r13, r2
    mov r11, r3
    shll2 r4
    add r3, r4
    shll2 r4
    exts.b r4, r4
    add r10, r4
    mov r13, r5
    mov.w r2, @r4
    mov.b @(2, r5), r0
    mov.b r0, @(8, r4)
    mov.b @(4, r5), r0
    mov.b r0, @(11, r4)
    mov.b @(3, r5), r0
    mov.b r0, @(10, r4)
    mov.b @(5, r5), r0
    mov.b r0, @(12, r4)
    mov.w @(6, r5), r0
    extu.w r0, r0
    mov.l r0, @(16, r4)
    mov.b @r14, r6
    jsr @r9
    mov r12, r5
    add #0x1, r11
    add #0xD, r12
    add #0x1, r14
    add #0x8, r13
    mov r11, r4
    mov.w @r13, r2
    mov r11, r3
    shll2 r4
    add r3, r4
    shll2 r4
    exts.b r4, r4
    add r10, r4
    mov r13, r5
    mov.w r2, @r4
    mov.b @(2, r5), r0
    mov.b r0, @(8, r4)
    mov.b @(4, r5), r0
    mov.b r0, @(11, r4)
    mov.b @(3, r5), r0
    mov.b r0, @(10, r4)
    mov.b @(5, r5), r0
    mov.b r0, @(12, r4)
    mov.w @(6, r5), r0
    extu.w r0, r0
    mov.l r0, @(16, r4)
    mov.b @r14, r6
    jsr @r9
    mov r12, r5
    add #0x1, r11
    add #0xD, r12
    add #0x1, r14
    extu.b r11, r3
    mov #0x2, r2
    cmp/ge r2, r3
    bf/s .L_0601963A
    add #0x8, r13
    mov.l .L_link_player_06019778, r1
    mov.l .L_pool_0601977C, r2
    mov.b @r1, r0
    xor #0x1, r0
    mov r0, r3
    shll2 r0
    add r3, r0
    shll2 r0
    exts.b r0, r0
    add r10, r0
    mov.l @(16, r0), r3
    cmp/eq r2, r3
    bf .L_060196D6
    mov.l .L_link_error_06019760, r0
    mov #0x3, r3
    mov.l .L_link_on_06019740, r2
    mov.w r3, @r0
    mov.b r8, @r2
.L_060196D6:
    mov #0x1, r3
    mov.l .L_vblank_routines_on_06019744, r1
    mov.b r3, @r1
.L_060196DC:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
