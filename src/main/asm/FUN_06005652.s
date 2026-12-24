/* FUN_06005652: CCE's 06005652-060056F7 */
    .global FUN_06005652
FUN_06005652:
    mov.l r14, @-r15
    mov.l r7, @-r15
    stc sr, r14
    mov.l r6, @-r15
    mov.l r5, @-r15
    mov.l r4, @-r15
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r0, @-r15
    sts.l pr, @-r15
    mov.w .L_wpool_0600570E, r3
    or r14, r3
    ldc r3, sr
    mov.l .L_DAT_06011F9D_06005720, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt .L_06005698
    cmp/eq #0x1, r0
    bt .L_06005698
    cmp/eq #0x2, r0
    bt .L_06005684
    bra .L_06005698
    nop
.L_06005684:
    mov.l .L_DAT_06011F99_06005724, r1
    mov.b @r1, r3
    tst r3, r3
    bt .L_06005698
    mov.l .L_FUN_0600718E_06005710, r3
    jsr @r3
    mov #0x0, r4
    mov.l .L_FUN_060071AE_06005728, r2
    jsr @r2
    nop
.L_06005698:
    mov.l .L_DAT_06011F9B_0600572C, r3
    mov #0x0, r2
    mov.l .L_DAT_06011FA4_06005730, r4
    mov.b r2, @r3
    mov.w @r4, r2
    add #0x1, r2
    mov.w r2, @r4
    mov.l .L_DAT_06011F98_06005734, r1
    mov.b @r1, r0
    extu.b r0, r0
    tst #0x1, r0
    bt .L_060056C6
    mov.w @r4, r2
    mov.l .L_DAT_06011FA6_06005738, r3
    mov.w @r3, r0
    cmp/hs r0, r2
    bf .L_060056C6
    mov.l .L_FUN_060063FC_0600573C, r3
    jsr @r3
    nop
    mov.l .L_FUN_060053E6_06005740, r2
    jsr @r2
    nop
.L_060056C6:
    mov.l .L_pool_06005714, r2
    mov.w .L_wpool_0600570C, r4
    mov.l @r2, r3
    jsr @r3
    nop
    ldc r14, sr
    mov.l .L_DAT_060133F7_06005744, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_060056E0
    mov.l .L_FUN_06007FBA_06005748, r2
    jsr @r2
    nop
.L_060056E0:
    lds.l @r15+, pr
    mov.l @r15+, r0
    mov.l @r15+, r1
    mov.l @r15+, r2
    mov.l @r15+, r3
    mov.l @r15+, r4
    mov.l @r15+, r5
    mov.l @r15+, r6
    mov.l @r15+, r7
    mov.l @r15+, r14
    rte
    nop
