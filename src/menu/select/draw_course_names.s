/* draw_course_names: CCE's 0602E700-0602E809
 * Draws the five course names, r4 lit. */
    .global draw_course_names
draw_course_names:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_menu_state_0602E74C, r3
    add #-0xC, r15
    mov.b @r3, r0
    mov r15, r14
    mov r14, r5
    mov r14, r13
    cmp/eq #0xD, r0
    bf/s .L_0602E764
    add #0xA, r13
    mov.l .L_pool_0602E760, r2
    mov.b @r2, r0
    cmp/eq #0x1, r0
    bf .L_0602E764
    cmp/hs r13, r5
    mov.w .L_wpool_0602E740, r6
    bt .L_0602E734
.L_0602E72C:
    mov.w r6, @r5
    add #0x2, r5
    cmp/hs r13, r5
    bf .L_0602E72C
.L_0602E734:
    mov.w .L_wpool_0602E742, r3
    exts.b r4, r0
    bra .L_0602E778
    shll r0
.L_wpool_0602E73C:
    .2byte 0x00F6
.L_wpool_0602E73E:
    .2byte 0x02D0
.L_wpool_0602E740:
    .2byte 0x00C0
.L_wpool_0602E742:
    .2byte 0x00D0
    .balign 4
.L_pool_0602E744:
    .4byte SHARED_LAP_RECORDS
.L_pool_0602E748:
    .4byte SHARED_COURSE
.L_menu_state_0602E74C:
    .4byte menu_state
.L_pool_0602E750:
    .4byte 0x25E60000
.L_draw_select_time_0602E754:
    .4byte draw_select_time
.L_pool_0602E758:
    .4byte SHARED_ARCADE_RECORDS + 0x8
.L_pool_0602E75C:
    .4byte SHARED_ATTACK_RECORDS + 0x8
.L_pool_0602E760:
    .4byte SHARED_MENU_PLAYER
.L_0602E764:
    mov.w .L_wpool_0602E85C, r6
    cmp/hs r13, r5
    bt .L_0602E772
.L_0602E76A:
    mov.w r6, @r5
    add #0x2, r5
    cmp/hs r13, r5
    bf .L_0602E76A
.L_0602E772:
    exts.b r4, r0
    mov.w .L_wpool_0602E85E, r3
    shll r0
.L_0602E778:
    mov.w r3, @(r0, r14)
    mov #0x3, r10
    mov.l .L_pool_0602E860, r11
    mov #0x1E, r7
    mov.l .L_pool_0602E86C, r4
    mov #0x2F, r6
    mov.l .L_pool_0602E864, r12
    mov #0x24, r3
    mov.l .L_draw_picture_0602E868, r13
    mov.w @r14, r2
    extu.w r2, r2
    mov.l r2, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    jsr @r13
    mov r12, r5
    mov #0x1B, r3
    mov.l .L_pool_0602E870, r4
    mov #0x22, r7
    mov.w @(2, r14), r0
    mov #0x2F, r6
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    jsr @r13
    mov r12, r5
    mov #0x23, r3
    mov.l .L_pool_0602E874, r4
    mov #0x26, r7
    mov.w @(4, r14), r0
    mov #0x2F, r6
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    jsr @r13
    mov r12, r5
    mov #0x25, r3
    mov.l .L_pool_0602E878, r4
    mov #0x2A, r7
    mov.w @(6, r14), r0
    mov #0x2F, r6
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    jsr @r13
    mov r12, r5
    mov #0x12, r3
    mov.l .L_pool_0602E87C, r4
    mov #0x2E, r7
    mov.w @(8, r14), r0
    mov #0x2F, r6
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    jsr @r13
    mov r12, r5
    add #0x5C, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
