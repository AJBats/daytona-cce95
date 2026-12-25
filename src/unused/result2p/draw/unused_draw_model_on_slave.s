/* unused_draw_model_on_slave: CCE's 0602AB54-0602AC4D
 * Has the slave CPU draw a model. */
    .global unused_draw_model_on_slave
unused_draw_model_on_slave:
    mov.l .L_pool_0602AB8C, r3
    mov.l @(0, r3), r0
    tst r0, r0
    bf FUN_0602ABF8
    mov.l .L_pool_0602AB90, r2
    mov r4, r1
    mov #0xC, r7
.L_0602AB62:
    mov.l @r1+, r0
    mov.l r0, @r2
    dt r7
    bf/s .L_0602AB62
    add #0x4, r2
    mov.l .L_pool_0602AB90, r1
    mov.l r1, @(4, r3)
    mov.l r5, @(8, r3)
    mova DAT_0602AB7C, r0
    mov.l r0, @(0, r3)
    mov.l .L_pool_0602AB94, r1
    rts
    mov.w r0, @r1
    .balign 4
DAT_0602AB7C:
    .byte 0xD1, 0x06, 0xE0, 0x11
FUN_0602AB80:
    mov.b r0, @r1
    mov.l .L_pool_0602AB9C, r1
    mov.l @(4, r1), r4
    bra FUN_0602ABF8
    mov.l @(8, r1), r5
    .2byte 0x0000
    .balign 4
.L_pool_0602AB8C:
    .4byte SLAVE_LIST_END_THROUGH
.L_pool_0602AB90:
    .4byte LIB_MATRICES_SLAVE
.L_pool_0602AB94:
    .4byte 0x21000000
    .byte 0xFF, 0xFF, 0xFE, 0x92
    .balign 4
.L_pool_0602AB9C:
    .4byte SLAVE_LIST_END
FUN_0602ABA0:
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    bsr FUN_0602ABC4
    nop
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    nop
FUN_0602ABC4:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov.l r14, @-r15
    bsr unused_draw_model_begin
    mov.l r6, @-r15
    mov.l @r15+, r0
    bra .L_0602AC00
    mov.w r0, @(148, gbr)
FUN_0602ABD4:
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    bsr FUN_0602ABF8
    nop
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    nop
FUN_0602ABF8:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    bsr unused_draw_model_begin
    mov.l r14, @-r15
.L_0602AC00:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_0602AC3C
    bsr unused_model_transform
    mov r5, r1
    bsr unused_light_points
    mov.l @(48, r14), r1
    mov.l @(48, r14), r1
    mov.l @(8, r1), r8
    add r1, r8
    mov.w @(2, r1), r0
    mov r0, r7
.L_0602AC1C:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_0602AC3C
    mov.w @r8+, r0
    mov.w r0, @(128, gbr)
    tst #0x1, r0
    mov.w @r8+, r0
    bf/s .L_0602AC46
    mov.w r0, @(130, gbr)
    bsr unused_model_quad
    mov.l r7, @-r15
    mov.l @r15+, r7
.L_0602AC38:
    dt r7
    bf .L_0602AC1C
.L_0602AC3C:
    mov.l @(44, r14), r4
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
.L_0602AC46:
    bsr unused_model_triangle
    mov.l r7, @-r15
    bra .L_0602AC38
    mov.l @r15+, r7
