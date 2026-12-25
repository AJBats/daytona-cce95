/* copy_start: CCE's 0600DA4E-0600DB0F
 * Starts copying the block. */
    .global copy_start
copy_start:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    mov.l r12, @-r15
    add #0x6C, r14
    mov.l r11, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l r4, @r15
    mov.l @(12, r14), r13
    mov.l @(16, r14), r12
    mov.l @(56, r14), r0
    cmp/eq #0x4, r0
    bf/s .L_0600DA92
    mov r0, r4
    mov.l @(40, r14), r2
    mov.l @(12, r13), r5
    jsr @r2
    mov.l @(36, r14), r4
    mov r0, r4
    cmp/pz r4
    bf .L_0600DA8C
    mov.l r4, @(12, r13)
    mov.l r4, @(12, r12)
    mov.l @(44, r14), r2
    mul.l r2, r4
    sts macl, r4
    mov.l r4, @(8, r13)
    mov.l r4, @(8, r12)
    bra .L_0600DB00
    mov.l r4, @(32, r14)
.L_0600DA8C:
    mov.l r4, @(8, r13)
    bra .L_0600DB02
    mov #0x0, r0
.L_0600DA92:
    mov.l @(32, r14), r1
    tst r1, r1
    bf .L_0600DAAA
    mov.l @r15, r5
    add #0xC, r5
    mov.l .L_gfs_drive_start_copy_0600DBC0, r3
    jsr @r3
    mov r13, r4
    tst r0, r0
    bf .L_0600DAAA
    bra .L_0600DB02
    mov #0x0, r0
.L_0600DAAA:
    mov.l @(4, r13), r7
    mov.l @(32, r14), r6
    mul.l r6, r7
    mov.l @r13, r3
    sts macl, r6
    mov.l @(4, r12), r5
    add r3, r6
    mov.l @r12, r4
    mov.l @(56, r14), r0
    cmp/eq #0x0, r0
    mov r0, r13
    bt/s .L_0600DAC8
    mov.l @(8, r12), r11
    bra .L_0600DAE6
    nop
.L_0600DAC8:
    mov.l .L_pool_0600DBA8, r12
    and r4, r12
    mov.l .L_pool_0600DBAC, r2
    cmp/hs r2, r12
    bf .L_0600DAD8
    mov.l .L_pool_0600DBB0, r1
    cmp/hs r1, r12
    bf .L_0600DAE4
.L_0600DAD8:
    mov.l .L_pool_0600DBB4, r2
    cmp/hs r2, r12
    bf .L_0600DAE6
    mov.l .L_pool_0600DBB8, r1
    cmp/hs r1, r12
    bt .L_0600DAE6
.L_0600DAE4:
    mov #0x3, r13
.L_0600DAE6:
    mov r13, r3
    mov.l .L_copy_start_routines_0600DBC4, r0
    shll r13
    add r3, r13
    shll2 r13
    exts.b r13, r13
    mov.l @(r0, r13), r2
    jsr @r2
    mov.l r11, @-r15
    add #0x4, r15
    mov.l @(32, r14), r3
    add r11, r3
    mov.l r3, @(32, r14)
.L_0600DB00:
    mov #0x1, r0
.L_0600DB02:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
