/* draw_sectors_slave: CCE's 0602A048-0602A117
 * Draws the slave CPU's part of the sectors, leaving out the ones not in view. */
    .global draw_sectors_slave
draw_sectors_slave:
    sts.l pr, @-r15
    mov.l .L_pool_0602A0F4, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0602A0F8, r0
    jsr @r0
    nop
    mov.l .L_render_context_select_0602A0FC, r0
    jsr @r0
    nop
    mov.l .L_pool_0602A100, r4
    mov.l .L_set_near_plane_context_0602A104, r0
    jsr @r0
    nop
    mov.l .L_pool_0602A108, r1
    mov.l @(4, r1), r4
    mov.l @(8, r1), r7
    mov.l @(12, r1), r0
    mov.l .L_pool_0602A0E0, r3
    mov.w @r3, r3
    mov.l .L_pool_0602A0E4, r5
    mov.l @r5, r5
    mov.l .L_pool_0602A0E8, r8
    mov.b @r8, r8
.L_0602A078:
    and r3, r0
    mov.l r0, @-r15
    mov.l r3, @-r15
    mov.l r5, @-r15
    mov.l r7, @-r15
    mov.l r8, @-r15
    shll2 r0
    add r0, r5
    mov.l @r5, r5
    tst r5, r5
    bt/s .L_0602A0B0
    nop
    bsr sector_corners_in_view
    nop
    tst r1, r1
    bt/s .L_0602A0AA
    mov #0x4, r0
    cmp/eq r0, r1
    bt/s .L_0602A0B0
    nop
    mov.l .L_draw_model_clipped_0602A0EC, r0
    jsr @r0
    nop
    bra .L_0602A0B0
    nop
.L_0602A0AA:
    mov.l .L_draw_model_0602A10C, r0
    jsr @r0
    nop
.L_0602A0B0:
    mov.l @r15+, r8
    mov.l @r15+, r7
    mov.l @r15+, r5
    mov.l @r15+, r3
    mov.l @r15+, r0
    dt r7
    bf/s .L_0602A078
    add r8, r0
    mov.l .L_pool_0602A0D8, r0
    jsr @r0
    nop
    mov.l .L_pool_0602A110, r1
    mov.l r0, @r1
    mov.l .L_pool_0602A114, r4
    mov.l .L_set_near_plane_context_0602A104, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_0602A0D8:
    .4byte main_timer_read
.L_pool_0602A0DC:
    .4byte MASTER_SECTORS_FROM
.L_pool_0602A0E0:
    .4byte SECTOR_MASK
.L_pool_0602A0E4:
    .4byte COURSE_MODEL_LIST
.L_pool_0602A0E8:
    .4byte SECTOR_STEP
.L_draw_model_clipped_0602A0EC:
    .4byte draw_model_clipped
.L_pool_0602A0F0:
    .4byte MASTER_SECTORS_TO
.L_pool_0602A0F4:
    .4byte SH2_CCR
.L_pool_0602A0F8:
    .4byte main_timer_start
.L_render_context_select_0602A0FC:
    .4byte render_context_select
.L_pool_0602A100:
    .4byte 0x00014000
.L_set_near_plane_context_0602A104:
    .4byte set_near_plane_context
.L_pool_0602A108:
    .4byte SLAVE_ROUTINE
.L_draw_model_0602A10C:
    .4byte draw_model
.L_pool_0602A110:
    .4byte SLAVE_SECTORS_TIME
.L_pool_0602A114:
    .4byte 0x00008000
