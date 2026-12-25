/* unused_gfs_set_copy_mode: CCE's 0600AE86-0600AEED
 * Sets how the file r4's data is copied: by the CPU, the SCU's DMA or the CPU's. */
    .global unused_gfs_set_copy_mode
unused_gfs_set_copy_mode:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    add #-0x8, r15
    tst r14, r14
    mov.l r5, @(4, r15)
    bf .L_0600AEA0
    bsr gfs_set_error
    mov #-0xB, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AEA0:
    mov r15, r2
    mov #0x0, r7
    mov.l r2, @-r15
    mov r7, r6
    mov r7, r5
    bsr gfs_get_file_info
    mov r14, r4
    add #0x4, r15
    mov.l @r15, r0
    tst #0x40, r0
    bt .L_0600AEC0
    mov #-0x11, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AEC0:
    mov.l @(4, r15), r5
    mov r14, r4
    mov.l .L_copy_set_mode_0600AFD8, r3
    add #0xC, r4
    mov r14, r4
    jsr @r3
    add #0x6C, r4
    mov.l r0, @(4, r15)
    bsr gfs_set_error
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600AEE4
    mov r4, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AEE4:
    mov.l @(4, r15), r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
