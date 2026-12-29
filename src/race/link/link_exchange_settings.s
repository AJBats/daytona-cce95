/* link_exchange_settings: CCE's 06034AA0-06034BA1
 * Swaps cars and gearboxes with the other console. r0 = 0 when both have come.
 *
 * Ultimate: bit 2, which CCE leaves 0, says that this is a 50 Hz Saturn. When both say so, link_pal is 1 and both take the
 * extra steps (src/race/ai/ai_split.s). */
    .global link_exchange_settings
link_exchange_settings:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r11, @-r15
    add #-0x4, r15
    mov.l .L_pool_06034B7C, r7
    mov r15, r5
    mov.l .L_pool_06034B80, r3
    mov.b @r7, r7
    mov.b @r3, r2
    shll2 r7
    mov.w .L_wpool_06034B5C, r4
    shll2 r7
    or r2, r7
    mov.l .L_link_settings_tvstat, r0
    mov.w @r0, r0
    and #0x1, r0  /* PAL */
    shll2 r0
    or r0, r7
    mov r7, r6
    mov.l .L_pool_06034B6C, r2
    mov.b @r2, r0
    tst r0, r0
    bt/s .L_06034AD4
    or r4, r6
    mov.l .L_pool_06034B84, r1
    mov.w r6, @r1
    mov.l .L_pool_06034B70, r6
    mov.l @(16, r6), r3
    mov.w r3, @r5
    bra .L_06034ADE
    nop
.L_06034AD4:
    mov.l .L_pool_06034B84, r1
    mov.w r6, @r1
    mov.l .L_pool_06034B74, r6
    mov.l @(16, r6), r3
    mov.w r3, @r5
.L_06034ADE:
    mov.l @(36, r6), r0
    mov.l .L_pool_06034B88, r6
    mov.w r0, @(2, r5)
    mov.w @r5, r3
    extu.w r3, r3
    and r6, r3
    cmp/eq r4, r3
    bf .L_06034B94
    mov.w @(2, r5), r0
    extu.w r0, r0
    and r6, r0
    cmp/eq r4, r0
    bf .L_06034B94
    mov.w @r5, r1
    mov.w @(2, r5), r0
    and r1, r0
    and #0x4, r0
    shlr2 r0
    mov.l .L_link_settings_pal, r1
    mov.b r0, @r1
    mov.l .L_pool_06034B8C, r14
    mov #0x0, r4
    mov.l .L_pool_06034B90, r7
    mov #0x2, r13
    mov.w .L_wpool_06034B5E, r6
.L_06034B02:
    exts.b r4, r1
    mov r7, r3
    add r1, r3
    exts.b r4, r11
    shll r11
    add r5, r11
    mov #0x1, r0
    mov.b @(r0, r11), r0
    add r14, r1
    and #0x3, r0
    add #0x1, r4
    mov.b r0, @r3
    mov r7, r3
    mov.w @r11, r2
    mov #0x1, r0
    extu.w r2, r2
    and r6, r2
    shar r2
    shar r2
    shar r2
    shar r2
    mov.b r2, @r1
    exts.b r4, r11
    exts.b r4, r1
    add r1, r3
    shll r11
    add r5, r11
    mov.b @(r0, r11), r0
    add r14, r1
    and #0x3, r0
    mov.b r0, @r3
    mov.w @r11, r2
    add #0x1, r4
    extu.w r2, r2
    and r6, r2
    shar r2
    shar r2
    shar r2
    shar r2
    mov.b r2, @r1
    exts.b r4, r3
    cmp/ge r13, r3
    bf .L_06034B02
    bra .L_06034B96
    mov #0x0, r4
.L_wpool_06034B5C:
    .2byte 0x1000
.L_wpool_06034B5E:
    .2byte 0x00F0
    .balign 4
.L_PADS_06034B60:
    .4byte PADS
.L_chase_camera_step_06034B64:
    .4byte chase_camera_step
.L_CAMERA_06034B68:
    .4byte CAMERA
.L_pool_06034B6C:
    .4byte main_xband_on
.L_pool_06034B70:
    .4byte main_xband_records
.L_pool_06034B74:
    .4byte main_link_records
.L_pool_06034B78:
    .4byte main_pad_types
.L_pool_06034B7C:
    .4byte SHARED_LAYOUTS
.L_pool_06034B80:
    .4byte SHARED_HANDLING_1
.L_pool_06034B84:
    .4byte main_link_send_value
.L_pool_06034B88:
    .4byte 0x0000F000
.L_link_settings_tvstat:
    .4byte VDP2_TVSTAT
.L_link_settings_pal:
    .4byte main_link_pal
.L_pool_06034B8C:
    .4byte LINK_PAD_TYPES
.L_pool_06034B90:
    .4byte LINK_GEARBOXES
.L_06034B94:
    mov #-0x1, r4
.L_06034B96:
    mov r4, r0
    add #0x4, r15
    mov.l @r15+, r11
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
