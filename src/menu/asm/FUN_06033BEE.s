/* FUN_06033BEE: CCE's 06033BEE-06033C6F */
    .global FUN_06033BEE
FUN_06033BEE:
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r14
    add #0x4, r14
    mov r14, r5
    mov r5, r7
    mov.l r5, @r15
    add #0x4, r7
    cmp/hs r7, r5
    bt .L_06033C12
    mov #0x10, r6
.L_06033C06:
    mov.w r6, @r5
    add #0x2, r5
    mov.w r6, @r5
    add #0x2, r5
    cmp/hs r7, r5
    bf .L_06033C06
.L_06033C12:
    extu.b r4, r5
    mov.l .L_DAT_0605395C_06033DF8, r3
    shll r5
    mov.b @r3, r0
    cmp/eq #0xA, r0
    bf/s .L_06033C26
    add r14, r5
    mov #0x20, r1
    bra .L_06033C2A
    mov.w r1, @r5
.L_06033C26:
    mov #0x0, r0
    mov.w r0, @r5
.L_06033C2A:
    mov #0x18, r1
    mov.l .L_pool_06033E00, r5
    mov #0x4, r7
    mov.l .L_pool_06033E04, r4
    mov.l @r15, r3
    mov.w @r3, r2
    extu.w r2, r2
    mov.l r2, @-r15
    mov #0x3, r2
    mov.l .L_pool_06033DFC, r3
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l .L_FUN_0602991C_06033E08, r3
    jsr @r3
    mov #0x6, r6
    mov #0x3, r2
    mov.l .L_pool_06033E00, r5
    mov #0x18, r1
    mov.l .L_pool_06033E0C, r4
    mov #0xA, r7
    mov.w @(2, r14), r0
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l .L_pool_06033DFC, r3
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l .L_FUN_0602991C_06033E08, r3
    jsr @r3
    mov #0x6, r6
    add #0x28, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
