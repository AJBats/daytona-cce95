/* gfs_step: CCE's 0600ADB4-0600AE1D
 * A step of every file at work. *r4 is the file it is on. */
    .global gfs_step
gfs_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r12
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_gfs_memory_0600AFD4, r3
    mov.l r4, @r15
    mov.l @r3, r13
    add #0x34, r13
    bra .L_0600ADE6
    mov r12, r14
.L_0600ADCC:
    mov r14, r4
    shll2 r4
    mov r13, r3
    add r3, r4
    bsr gfs_step_one
    mov.l @r4, r4
    mov r0, r4
    cmp/pz r4
    bf .L_0600ADEE
    tst r4, r4
    bf .L_0600ADE4
    add #-0x1, r14
.L_0600ADE4:
    add #0x1, r14
.L_0600ADE6:
    mov #0x60, r0
    mov.l @(r0, r13), r3
    cmp/ge r3, r14
    bf .L_0600ADCC
.L_0600ADEE:
    mov #0x60, r0
    mov.l @(r0, r13), r1
    tst r1, r1
    bf .L_0600ADFE
    mov.l @r15, r2
    mov.l r12, @r2
    bra .L_0600AE10
    mov r12, r4
.L_0600ADFE:
    mov r4, r0
    mov.l @r15, r2
    cmp/eq #-0x14, r0
    mov.l @r13, r3
    mov.l r3, @r2
    bf .L_0600AE10
    cmp/pl r14
    bf .L_0600AE10
    mov #0x1, r4
.L_0600AE10:
    mov r4, r0
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
