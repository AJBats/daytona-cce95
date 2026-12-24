/* FUN_0600CC8A: CCE's 0600CC8A-0600CD43 */
    .global FUN_0600CC8A
FUN_0600CC8A:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r5, r14
    mov.l r12, @-r15
    mov r4, r5
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    add #-0x34, r15
    mov.l r4, @r15
    mov r15, r4
    add #0x20, r4
    bsr FUN_0600CD44
    mov r6, r12
    mov #0x2, r11
    mov.l .L_FUN_06009680_0600CCE4, r10
    bra .L_0600CD26
    mov #0x0, r13
.L_0600CCAE:
    mov r15, r5
    add #0x4, r5
    mov r15, r4
    add #0x20, r4
    bsr FUN_0600CF9E
    nop
    mov r0, r4
    tst r4, r4
    bt .L_0600CCE8
    bra .L_0600CD34
    mov r4, r0
    .balign 4
.L_FUN_0600A826_0600CCC4:
    .4byte FUN_0600A826
.L_FUN_0600AB30_0600CCC8:
    .4byte FUN_0600AB30
.L_FUN_06009640_0600CCCC:
    .4byte FUN_06009640
.L_pool_0600CCD0:
    .4byte 0x00030000
.L_FUN_0600F6A6_0600CCD4:
    .4byte FUN_0600F6A6
.L_FUN_0600F28E_0600CCD8:
    .4byte FUN_0600F28E
.L_FUN_0600F504_0600CCDC:
    .4byte FUN_0600F504
.L_FUN_0600F6AE_0600CCE0:
    .4byte FUN_0600F6AE
.L_FUN_06009680_0600CCE4:
    .4byte FUN_06009680
.L_0600CCE8:
    mov r15, r3
    add #0x4, r3
    mov.b @(8, r3), r0
    tst r0, r0
    bt .L_0600CD2A
    cmp/gt r11, r13
    bf .L_0600CD0A
    mov #0xC, r6
    mov.l .L_FUN_06009640_0600CDD0, r3
    mov r15, r5
    add #0x4, r5
    add #0xC, r5
    mov r14, r4
    jsr @r3
    add #-0xC, r4
    tst r0, r0
    bt .L_0600CD20
.L_0600CD0A:
    mov r15, r5
    add #0x4, r5
    bsr FUN_0600D2CE
    mov r14, r4
    mov #0xC, r6
    mov r15, r5
    add #0x4, r5
    add #0xC, r5
    mov r14, r4
    jsr @r10
    add #0xC, r4
.L_0600CD20:
    add #0x18, r14
    add #0x1, r13
    add #-0x1, r12
.L_0600CD26:
    cmp/pl r12
    bt .L_0600CCAE
.L_0600CD2A:
    add #-0x18, r14
    mov.b @(11, r14), r0
    or #0x1, r0
    mov.b r0, @(11, r14)
    mov r13, r0
.L_0600CD34:
    add #0x34, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
