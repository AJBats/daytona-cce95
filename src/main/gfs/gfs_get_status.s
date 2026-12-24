/* gfs_get_status: CCE's 0600AC5C-0600ACBD
 * What the file r4 is doing and how much of it is in. */
    .global gfs_get_status
gfs_get_status:
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    tst r14, r14
    sts.l pr, @-r15
    add #-0x8, r15
    bf/s .L_0600AC74
    mov r6, r13
    bsr gfs_set_error
    mov #-0xB, r4
    bra .L_0600ACB0
    nop
.L_0600AC74:
    mov r14, r3
    add #0x6C, r3
    mov.l r3, @(4, r15)
    mov #0x0, r7
    mov.l @(4, r14), r2
    mov r15, r3
    mov.l r2, @r5
    mov r7, r6
    mov.l r3, @-r15
    mov r7, r5
    bsr gfs_get_file_info
    mov r14, r4
    add #0x4, r15
    mov.l @r15, r0
    tst #0x40, r0
    bt .L_0600AC9A
    mov #0x0, r3
    bra .L_0600ACB0
    mov.l r3, @r13
.L_0600AC9A:
    mov.l @(4, r14), r0
    cmp/eq #0x2, r0
    bf .L_0600ACAA
    mov.l .L_gfs_drive_amount_in_0600AD74, r2
    jsr @r2
    mov r14, r4
    bra .L_0600ACB0
    mov.l r0, @r13
.L_0600ACAA:
    mov.l @(4, r15), r2
    mov.l @(8, r2), r3
    mov.l r3, @r13
.L_0600ACB0:
    bsr gfs_set_error
    mov #0x0, r4
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
