/* draw_ring: CCE's 06029776-06029847
 * Draws the ring of 29 letters. */
    .global draw_ring
draw_ring:
    mov #0x0, r3
    mov.l .L_front_letter_06029838, r1
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_ring_letter_06029834, r4
    mov.b r3, @r4
    mov.b @r4, r2
    mov.l .L_matrix_reset_call_0602983C, r3
    jsr @r3
    mov.b r2, @r1
    mov #0x0, r14
    mov.l .L_ring_angle_06029840, r10
    mov.l .L_letter_models_060297BC, r13
    mov.w .L_wpool_060297BA, r11
    mov.l .L_pool_06029844, r12
.L_0602979C:
    mov.w @r10, r5
    add r14, r5
    bsr draw_ring_letter
    mov.l @r13, r4
    add r11, r14
    cmp/ge r12, r14
    bf/s .L_0602979C
    add #0x4, r13
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_060297BA:
    .2byte 0x08D3
    .balign 4
.L_letter_models_060297BC:
    .4byte letter_models
.L_DAT_0602E90C_060297C0:
    .4byte DAT_0602E90C
.L_DAT_0602EA7C_060297C4:
    .4byte DAT_0602EA7C
.L_DAT_0602EE74_060297C8:
    .4byte DAT_0602EE74
.L_DAT_0602F1D0_060297CC:
    .4byte DAT_0602F1D0
.L_DAT_0602F4A4_060297D0:
    .4byte DAT_0602F4A4
.L_DAT_0602FB90_060297D4:
    .4byte DAT_0602FB90
.L_DAT_0602FCF4_060297D8:
    .4byte DAT_0602FCF4
.L_DAT_06030110_060297DC:
    .4byte DAT_06030110
.L_DAT_060302A0_060297E0:
    .4byte DAT_060302A0
.L_DAT_06030340_060297E4:
    .4byte DAT_06030340
.L_DAT_06030518_060297E8:
    .4byte DAT_06030518
.L_DAT_060306A8_060297EC:
    .4byte DAT_060306A8
.L_DAT_06030794_060297F0:
    .4byte DAT_06030794
.L_DAT_060309A8_060297F4:
    .4byte DAT_060309A8
.L_DAT_06030B40_060297F8:
    .4byte DAT_06030B40
.L_DAT_06030EFC_060297FC:
    .4byte DAT_06030EFC
.L_DAT_0603122C_06029800:
    .4byte DAT_0603122C
.L_DAT_0603163C_06029804:
    .4byte DAT_0603163C
.L_DAT_06031F08_06029808:
    .4byte DAT_06031F08
.L_DAT_06032350_0602980C:
    .4byte DAT_06032350
.L_DAT_06032468_06029810:
    .4byte DAT_06032468
.L_DAT_060326DC_06029814:
    .4byte DAT_060326DC
.L_DAT_060327E8_06029818:
    .4byte DAT_060327E8
.L_DAT_060329FC_0602981C:
    .4byte DAT_060329FC
.L_DAT_06032B8C_06029820:
    .4byte DAT_06032B8C
.L_DAT_06032CE4_06029824:
    .4byte DAT_06032CE4
.L_DAT_0603118C_06029828:
    .4byte DAT_0603118C
.L_DAT_06031DFC_0602982C:
    .4byte DAT_06031DFC
.L_DAT_0602F658_06029830:
    .4byte DAT_0602F658
.L_ring_letter_06029834:
    .4byte ring_letter
.L_front_letter_06029838:
    .4byte front_letter
.L_matrix_reset_call_0602983C:
    .4byte matrix_reset_call
.L_ring_angle_06029840:
    .4byte ring_angle
.L_pool_06029844:
    .4byte 0x0000FFE7
