/* unused_gfs_seek: CCE's 0600A64A-0600A6E5
 * Moves the file r4's place by r5 sectors, from where r6 says (0 start, 1 here, 2 end). */
    .global unused_gfs_seek
unused_gfs_seek:
    tst r4, r4
    mov.l r14, @-r15
    mov r5, r14
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    add #-0x8, r15
    bf/s .L_0600A662
    mov r6, r12
    bra .L_0600A6A8
    mov #-0xB, r4
.L_0600A662:
    mov r4, r13
    mov.l .L_gfs_memory_0600A844, r3
    mov #0x0, r7
    mov.l @r3, r11
    mov r15, r6
    add #0xC, r13
    mov r13, r5
    mov.l @(28, r5), r2
    add #0x4, r11
    shll2 r2
    shll2 r2
    add r2, r11
    bsr gfs_get_file_size
    mov r7, r5
    mov r12, r0
    cmp/eq #0x1, r0
    bf .L_0600A68E
    mov.l @(12, r11), r2
    jsr @r2
    mov r13, r4
    bra .L_0600A6A2
    add r0, r14
.L_0600A68E:
    mov r12, r0
    cmp/eq #0x2, r0
    bf .L_0600A69A
    mov.l @r15, r3
    bra .L_0600A6A2
    add r3, r14
.L_0600A69A:
    tst r12, r12
    bt .L_0600A6A2
    bra .L_0600A6A8
    mov #-0xD, r4
.L_0600A6A2:
    cmp/pz r14
    bt .L_0600A6B0
    mov #-0xC, r4
.L_0600A6A8:
    bsr gfs_set_error
    nop
    bra .L_0600A6D8
    nop
.L_0600A6B0:
    mov.l @r15, r2
    cmp/gt r2, r14
    bf .L_0600A6BE
    bsr gfs_set_error
    mov #-0xC, r4
    bra .L_0600A6D8
    nop
.L_0600A6BE:
    mov r14, r5
    mov.l @(8, r11), r3
    jsr @r3
    mov r13, r4
    mov.l r0, @(4, r15)
    bsr gfs_set_error
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600A6D6
    bra .L_0600A6D8
    mov r4, r0
.L_0600A6D6:
    mov.l @(4, r15), r0
.L_0600A6D8:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
