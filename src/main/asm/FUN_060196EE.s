/* FUN_060196EE: CCE's 060196EE-06019787 */
    .global FUN_060196EE
FUN_060196EE:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0601977C, r14
    mov.l .L_DAT_0601336E_06019754, r3
    mov.l .L_DAT_060133F8_06019778, r11
    mov.l .L_DAT_060133B4_06019774, r12
    mov.l .L_FUN_06005760_06019780, r13
    bra .L_0601970E
    mov.w r14, @r3
.L_06019706:
    jsr @r13
    nop
    bsr FUN_060195C8
    nop
.L_0601970E:
    mov.b @r11, r2
    mov r2, r3
    shll2 r2
    add r3, r2
    shll2 r2
    exts.b r2, r2
    add r12, r2
    mov.l @(16, r2), r1
    cmp/eq r14, r1
    bt .L_0601972E
    mov.l .L_DAT_060133B2_06019784, r3
    mov.l .L_pool_0601977C, r1
    mov.w @r3, r2
    extu.w r2, r2
    cmp/eq r1, r2
    bf .L_06019706
.L_0601972E:
    mov #0x0, r3
    mov.l .L_DAT_060133F6_06019740, r2
    mov.b r3, @r2
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_DAT_060133F6_06019740:
    .4byte DAT_060133F6
.L_DAT_06011F9F_06019744:
    .4byte DAT_06011F9F
.L_DAT_060072C4_06019748:
    .4byte DAT_060072C4
.L_DAT_060133AC_0601974C:
    .4byte DAT_060133AC
.L_DAT_060131C4_06019750:
    .4byte DAT_060131C4
.L_DAT_0601336E_06019754:
    .4byte DAT_0601336E
.L_DAT_0601339C_06019758:
    .4byte DAT_0601339C
.L_pool_0601975C:
    .4byte 0x06002F9C
.L_DAT_06013370_06019760:
    .4byte DAT_06013370
.L_DAT_060133FA_06019764:
    .4byte DAT_060133FA
.L_DAT_060133DC_06019768:
    .4byte DAT_060133DC
.L_DAT_06013326_0601976C:
    .4byte DAT_06013326
.L_FUN_0600664A_06019770:
    .4byte FUN_0600664A
.L_DAT_060133B4_06019774:
    .4byte DAT_060133B4
.L_DAT_060133F8_06019778:
    .4byte DAT_060133F8
.L_pool_0601977C:
    .4byte 0x0000FFFF
.L_FUN_06005760_06019780:
    .4byte FUN_06005760
.L_DAT_060133B2_06019784:
    .4byte DAT_060133B2
