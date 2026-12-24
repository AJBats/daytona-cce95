/* FUN_0600E57C: CCE's 0600E57C-0600E639 */
    .global FUN_0600E57C
FUN_0600E57C:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r6, r13
    mov.l .L_FUN_0600EF72_0600E5D0, r3
    sts.l pr, @-r15
    add #-0x18, r15
    mov.l r4, @(16, r15)
    mov.l r5, @(20, r15)
    mov.l @(16, r15), r14
    mov.l r6, @-r15
    add #0x1C, r14
    mov.l @(24, r15), r6
    mov r15, r7
    mov.l @(36, r14), r5
    add #0x4, r7
    jsr @r3
    mov.l @(4, r14), r4
    mov r0, r4
    tst r4, r4
    bt/s .L_0600E5D4
    add #0x4, r15
    bra .L_0600E62E
    mov #0x0, r0
.L_wpool_0600E5AC:
    .2byte 0x00FF
    .2byte 0xFFFF
    .balign 4
.L_FUN_060095B8_0600E5B0:
    .4byte FUN_060095B8
.L_FUN_0600EC88_0600E5B4:
    .4byte FUN_0600EC88
.L_FUN_0600EC26_0600E5B8:
    .4byte FUN_0600EC26
.L_FUN_0600ECB2_0600E5BC:
    .4byte FUN_0600ECB2
.L_FUN_0600EDC8_0600E5C0:
    .4byte FUN_0600EDC8
.L_FUN_0600F30E_0600E5C4:
    .4byte FUN_0600F30E
.L_FUN_0600F6AE_0600E5C8:
    .4byte FUN_0600F6AE
.L_FUN_0600EC58_0600E5CC:
    .4byte FUN_0600EC58
.L_FUN_0600EF72_0600E5D0:
    .4byte FUN_0600EF72
.L_0600E5D4:
    mov.l .L_FUN_0600F6AE_0600E7C8, r3
    jsr @r3
    nop
    tst r0, r0
    bt .L_0600E5E2
    bra .L_0600E62E
    mov #0x0, r0
.L_0600E5E2:
    tst r13, r13
    bt .L_0600E62C
    mov #0x0, r12
    mov.l r12, @-r15
    mov r12, r6
    mov.l r12, @-r15
    mov r15, r3
    add #0xC, r3
    mov.l r3, @-r15
    mov.l .L_FUN_0600DDE0_0600E7CC, r3
    mov r15, r2
    add #0x18, r2
    mov.l r2, @-r15
    mov.l @(32, r15), r4
    mov r15, r7
    add #0x18, r7
    jsr @r3
    mov r12, r5
    add #0x10, r15
    bsr FUN_0600E68C
    mov r14, r4
    mov.l @r15, r3
    add r3, r0
    mov.l @(12, r15), r2
    cmp/ge r2, r0
    bf .L_0600E62C
    mov.l @(4, r15), r0
    tst r0, r0
    bt .L_0600E62C
    cmp/pl r3
    bf .L_0600E62C
    mov.l @(4, r15), r3
    mov.l @(8, r15), r2
    mov.l @r13, r1
    sub r3, r2
    sub r2, r1
    mov.l r1, @r13
.L_0600E62C:
    mov.l @r15, r0
.L_0600E62E:
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
