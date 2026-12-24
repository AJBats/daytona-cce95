/* gfs_resume: CCE's 0600ACBE-0600ACE7
 * For a file whose status is -1: drive_resume, and status 1 if that worked. The name is a guess. */
    .global gfs_resume
gfs_resume:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    add #0xC, r4
    mov r4, r5
    add #0x1C, r5
    mov.l @r5, r0
    tst r0, r0
    bf .L_0600ACE0
    mov.l .L_drive_resume_0600AD78, r3
    jsr @r3
    nop
    cmp/eq #0x2, r0
    bf/s .L_0600ACE0
    mov r0, r4
    mov #0x1, r3
    mov.l r3, @(8, r14)
.L_0600ACE0:
    mov.l @(8, r14), r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
