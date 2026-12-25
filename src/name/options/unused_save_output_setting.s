/* unused_save_output_setting: CCE's 0602C7A4-0602C87F
 * Sets stereo or mono and stores the choice in the console's own memory (SMPC SETSMEM). Which value
 * is which is not checked. */
    .global unused_save_output_setting
unused_save_output_setting:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602C85C, r12
    mov.l .L_pool_0602C860, r13
    mov.l .L_pool_0602C864, r2
    mov.b @r2, r3
    tst r3, r3
    bf/s .L_0602C806
    mov #0x1, r14
    mov.l .L_pool_0602C868, r3
    jsr @r3
    mov #0x0, r4
.L_0602C7C0:
    mov.b @r13, r3
    extu.b r3, r3
    and r14, r3
    cmp/eq r14, r3
    bt .L_0602C7C0
    mov.b r14, @r13
    mov.w .L_wpool_0602C858, r4
    mov.l @r12, r3
    mov.l .L_pool_0602C86C, r2
    and r4, r3
    shlr16 r3
    shlr8 r3
    mov.b r3, @r2
    mov.l @r12, r1
    mov.l .L_pool_0602C870, r3
    and r4, r1
    shlr16 r1
    mov.b r1, @r3
    mov.l @r12, r0
    mov #0x17, r3
    mov.l .L_pool_0602C874, r1
    and r0, r4
    mov.l .L_pool_0602C878, r0
    shlr8 r4
    mov.b r4, @r1
    mov.l @r12, r2
    mov.b r2, @r0
    mov.l .L_pool_0602C87C, r2
    mov.b r3, @r2
.L_0602C7FA:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_0602C7FA
    bra .L_0602C84E
    nop
.L_0602C806:
    mov.l .L_pool_0602C868, r1
    jsr @r1
    mov #0x1, r4
.L_0602C80C:
    mov.b @r13, r2
    extu.b r2, r2
    and r14, r2
    cmp/eq r14, r2
    bt .L_0602C80C
    mov.b r14, @r13
    mov.w .L_wpool_0602C85A, r4
    mov.l @r12, r2
    mov.l .L_pool_0602C86C, r3
    or r4, r2
    shlr16 r2
    shlr8 r2
    mov.b r2, @r3
    mov.l @r12, r1
    mov.l .L_pool_0602C870, r2
    or r4, r1
    shlr16 r1
    mov.b r1, @r2
    mov.l @r12, r0
    mov #0x17, r2
    mov.l .L_pool_0602C874, r1
    or r0, r4
    mov.l .L_pool_0602C878, r0
    shlr8 r4
    mov.b r4, @r1
    mov.l @r12, r3
    mov.b r3, @r0
    mov.l .L_pool_0602C87C, r3
    mov.b r2, @r3
.L_0602C846:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_0602C846
.L_0602C84E:
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602C858:
    .2byte 0xFDFF
.L_wpool_0602C85A:
    .2byte 0x0200
    .balign 4
.L_pool_0602C85C:
    .4byte main_console_settings
.L_pool_0602C860:
    .4byte 0x20100063
.L_pool_0602C864:
    .4byte SHARED_SOUND_OUTPUT
.L_pool_0602C868:
    .4byte main_set_sound_output
.L_pool_0602C86C:
    .4byte 0x20100001
.L_pool_0602C870:
    .4byte 0x20100003
.L_pool_0602C874:
    .4byte 0x20100005
.L_pool_0602C878:
    .4byte 0x20100007
.L_pool_0602C87C:
    .4byte 0x2010001F
