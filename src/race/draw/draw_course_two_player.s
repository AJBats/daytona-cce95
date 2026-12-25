/* draw_course_two_player: CCE's 0602AE74-0602AFD7
 * draw_course for one of two views, on one CPU. */
    .global draw_course_two_player
draw_course_two_player:
    sts.l pr, @-r15
    mov.l r4, @-r15
    mov.l .L_pool_0602AEF0, r2
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pl r0
    bt .L_0602AE84
    mov.l .L_pool_0602AEF4, r2
.L_0602AE84:
    mov.l .L_clear_sectors_drawn_0602AEF8, r0
    jsr @r0
    mov r2, r1
    mov r10, r0
    add #0x20, r0
    mov r0, r14
    mov.l r10, @-r15
    mov.l r11, @-r15
    mov r10, r13
    mov.l .L_sector_lookup_0602AEFC, r0
    jsr @r0
    nop
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l .L_camera_road_direction_0602AF00, r0
    jsr @r0
    nop
    mov.l .L_pool_0602AF04, r4
    mov.l .L_set_near_plane_context_0602AF08, r0
    jsr @r0
    nop
    mov.l @r15+, r4
    mov.l .L_pool_0602AF0C, r1
    add r10, r1
    mov.w @r1, r0
    mov.l r0, @-r15
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pl r0
    mov.l .L_pool_0602AF10, r0
    bt .L_0602AEC4
    add #0x1, r0
.L_0602AEC4:
    mov r0, r1
    mov.l @r15+, r0
    mov.b @r1, r1
    tst r1, r1
    bf .L_0602AFB4
    mov.l .L_pool_0602AF14, r1
    mov.w @r1, r1
    cmp/gt r1, r0
    bt/s .L_0602AFB4
    mov r0, r3
    mov.l .L_pool_0602AF18, r1
    add r10, r1
    mov.b @r1, r1
    mov.l .L_pool_0602AF1C, r7
    mov.b @r7, r7
    tst r7, r7
    bt/s .L_0602AF24
    nop
    mov.l .L_pool_0602AF20, r7
    mov.w @r7, r7
    bra .L_0602AF38
    nop
    .balign 4
.L_pool_0602AEF0:
    .4byte SECTORS_DRAWN
.L_pool_0602AEF4:
    .4byte SECTORS_DRAWN_2
.L_clear_sectors_drawn_0602AEF8:
    .4byte clear_sectors_drawn
.L_sector_lookup_0602AEFC:
    /* Ours: with camera_block alone, as CCE has it, a camera off the course's map has no sector, the count of
     * sectors below comes from address 0, and the loop over them never ends. */
    .4byte sector_fallback_sector_lookup
.L_camera_road_direction_0602AF00:
    .4byte camera_road_direction
.L_pool_0602AF04:
    .4byte 0x00016000
.L_set_near_plane_context_0602AF08:
    .4byte set_near_plane_context
.L_pool_0602AF0C:
    .4byte 0x00000052
.L_pool_0602AF10:
    .4byte PIT_CREW_ON
.L_pool_0602AF14:
    .4byte SECTOR_MASK
.L_pool_0602AF18:
    .4byte 0x0000006F
.L_pool_0602AF1C:
    .4byte DEBUG_CAMERA_ON
.L_pool_0602AF20:
    .4byte DEBUG_SECTOR_COUNT
.L_0602AF24:
    mov.l .L_pool_0602AF9C, r7
    add r10, r7
    mov r1, r0
    add #0x1, r0
    and #0x4, r0
    tst r0, r0
    bt/s .L_0602AF36
    nop
    add #0x1, r7
.L_0602AF36:
    mov.b @r7, r7
.L_0602AF38:
    bsr first_sector_two_player
    nop
    mov.l .L_pool_0602AFA0, r3
    mov.w @r3, r3
    and r3, r0
    mov.l r0, @-r15
    mov.l r7, @-r15
    mov r0, r12
    mov.l .L_pool_0602AFA4, r2
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pl r0
    bt .L_0602AF54
    mov.l .L_pool_0602AFA8, r2
.L_0602AF54:
    mov r12, r0
    mov #0x1, r1
.L_0602AF58:
    mov.b r1, @(r0, r2)
    add #0x1, r0
    dt r7
    bf/s .L_0602AF58
    and r3, r0
    mov.l @r15+, r7
    mov.l @r15+, r0
    mov.l r10, @-r15
.L_0602AF68:
    mov.l .L_pool_0602AFA0, r3
    mov.w @r3, r3
    and r3, r0
    mov.l r0, @-r15
    mov.l r7, @-r15
    shll2 r0
    mov.l .L_pool_0602AFAC, r5
    mov.l @r5, r5
    add r0, r5
    mov.l @r5, r5
    tst r5, r5
    bt/s .L_0602AF88
    nop
    mov.l .L_draw_model_clipped_0602AFB0, r0
    jsr @r0
    nop
.L_0602AF88:
    mov.l @r15+, r7
    mov.l @r15+, r0
    add #0x1, r0
    dt r7
    bf/s .L_0602AF68
    nop
    mov.l @r15+, r10
    bra .L_0602AFBC
    nop
.L_wpool_0602AF9A:
    .2byte 0x0000
    .balign 4
.L_pool_0602AF9C:
    .4byte 0x00000068
.L_pool_0602AFA0:
    .4byte SECTOR_MASK
.L_pool_0602AFA4:
    .4byte SECTORS_DRAWN
.L_pool_0602AFA8:
    .4byte SECTORS_DRAWN_2
.L_pool_0602AFAC:
    .4byte COURSE_MODEL_LIST
.L_draw_model_clipped_0602AFB0:
    .4byte draw_model_clipped
.L_0602AFB4:
    bsr draw_course_by_direction_two_player
    nop
    bra .L_0602AFC0
    nop
.L_0602AFBC:
    bsr draw_sector_list_two_player
    nop
.L_0602AFC0:
    mov.l .L_pool_0602AFD0, r4
    mov.l .L_set_near_plane_context_0602AFD4, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602AFCE:
    .2byte 0x0000
    .balign 4
.L_pool_0602AFD0:
    .4byte 0x00008000
.L_set_near_plane_context_0602AFD4:
    .4byte set_near_plane_context
