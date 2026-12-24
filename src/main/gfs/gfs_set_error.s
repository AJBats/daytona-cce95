/* gfs_set_error: CCE's 0600B388-0600B3D7
 * Notes the error r4 (or what cd_error says, if the disc is the trouble), calls the error routine,
 * returns it. */
    .global gfs_set_error
gfs_set_error:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_cd_error_0600B418, r3
    mov.l @r3, r0
    cmp/eq #-0x10, r0
    bt/s .L_0600B3B0
    mov r4, r14
    cmp/eq #-0xE, r0
    bt .L_0600B3AC
    cmp/eq #-0xD, r0
    bt .L_0600B3A8
    cmp/eq #0x0, r0
    bt .L_0600B3B2
    bra .L_0600B3B2
    nop
.L_0600B3A8:
    bra .L_0600B3B2
    mov #-0x17, r14
.L_0600B3AC:
    bra .L_0600B3B2
    mov #-0x2, r14
.L_0600B3B0:
    mov #-0x19, r14
.L_0600B3B2:
    tst r14, r14
    mov.l .L_gfs_memory_0600B410, r3
    mov.l @r3, r13
    mov.w .L_wpool_0600B40C, r2
    add r2, r13
    bt/s .L_0600B3CE
    mov.l r14, @(8, r13)
    mov.l @r13, r1
    tst r1, r1
    bt .L_0600B3CE
    mov r14, r5
    mov.l @r13, r3
    jsr @r3
    mov.l @(4, r13), r4
.L_0600B3CE:
    mov r14, r0
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
