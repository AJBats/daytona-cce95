/* FUN_060098CE: CCE's 060098CE-06009937 */
    .global FUN_060098CE
FUN_060098CE:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06009920, r4
    mov.l .L_FUN_0600C860_06009924, r3
    jsr @r3
    nop
    mov #0x0, r12
    mov.l .L_pool_0600992C, r13
    mov.l .L_DAT_060135FC_06009928, r2
    mov.l .L_pool_06009930, r14
    mov.l r0, @r2
.L_060098E8:
    mov.l @r14, r2
    jsr @r2
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bf .L_060098FA
    cmp/gt r13, r12
    bf/s .L_060098E8
    add #0x1, r12
.L_060098FA:
    mov.l .L_DAT_060135FC_06009928, r3
    mov.l .L_FUN_0600C860_06009924, r2
    jsr @r2
    mov.l @r3, r4
    mov.l .L_pool_06009934, r2
    lds.l @r15+, pr
    mov.l @r2, r1
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r1
    mov.l @r15+, r14
    .balign 4
.L_pool_06009910:
    .4byte 0x002C4020
.L_FUN_06009BD8_06009914:
    .4byte FUN_06009BD8
.L_FUN_0600C868_06009918:
    .4byte FUN_0600C868
.L_FUN_0600C982_0600991C:
    .4byte FUN_0600C982
.L_pool_06009920:
    .4byte 0x06002000
.L_FUN_0600C860_06009924:
    .4byte FUN_0600C860
.L_DAT_060135FC_06009928:
    .4byte DAT_060135FC
.L_pool_0600992C:
    .4byte 0x00E4E1C0
.L_pool_06009930:
    .4byte 0x06000288
.L_pool_06009934:
    .4byte 0x0600026C
