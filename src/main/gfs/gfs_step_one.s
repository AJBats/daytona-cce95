/* gfs_step_one: CCE's 0600ACE8-0600ADB3
 * A step of the file r4's work: the drive, then the copying. r0 = 0 when done. */
    .global gfs_step_one
gfs_step_one:
    mov.l r14, @-r15
    mov r4, r14
    sts.l pr, @-r15
    tst r14, r14
    add #-0x4, r15
    bf .L_0600AD00
    bsr gfs_set_error
    mov #-0xB, r4
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AD00:
    mov.l @(8, r14), r0
    tst r0, r0
    bt .L_0600AD96
    mov.l .L_dma_copying_0600AD7C, r3
    mov.l @r3, r0
    cmp/eq #0x1, r0
    bf .L_0600AD28
    mov r15, r5
    mov.l .L_copy_step_0600AD80, r1
    jsr @r1
    mov r14, r4
    mov.l .L_dma_copying_0600AD7C, r3
    mov.l @r3, r0
    cmp/eq #0x1, r0
    bf .L_0600AD28
    mov.l @(8, r14), r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AD28:
    mov.l @(8, r14), r0
    cmp/eq #-0x1, r0
    bf .L_0600AD3A
    bsr gfs_resume
    mov r14, r4
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AD3A:
    bsr gfs_step_drive
    mov r14, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600AD4E
    mov r4, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AD4E:
    mov #0x5C, r0
    mov.l @(r0, r14), r1
    tst r1, r1
    bt .L_0600AD96
    bsr gfs_step_copy
    mov r14, r4
    cmp/eq #0x6, r0
    bf/s .L_0600AD96
    mov r0, r4
    bsr gfs_step_drive
    mov r14, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600AD84
    mov r4, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .balign 4
.L_gfs_drive_amount_in_0600AD74:
    .4byte gfs_drive_amount_in
.L_drive_resume_0600AD78:
    .4byte drive_resume
.L_dma_copying_0600AD7C:
    .4byte dma_copying
.L_copy_step_0600AD80:
    .4byte copy_step
.L_0600AD84:
    bsr gfs_all_copied
    mov r14, r4
    tst r0, r0
    bt .L_0600AD96
    mov #0x0, r4
    mov.l r4, @(4, r14)
    mov.l r4, @(8, r14)
    bsr gfs_remove_active
    mov r14, r4
.L_0600AD96:
    bsr gfs_set_error
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600ADAA
    mov r4, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600ADAA:
    mov.l @(8, r14), r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
