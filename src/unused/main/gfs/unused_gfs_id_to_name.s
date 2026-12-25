/* unused_gfs_id_to_name: CCE's 0600A45C-0600A4C3
 * r0 = the name of file number r4. */
    .global unused_gfs_id_to_name
unused_gfs_id_to_name:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_gfs_memory_0600A524, r3
    add #-0x4, r15
    mov.w .L_wpool_0600A518, r2
    mov.l @r3, r14
    add r2, r14
    mov.l @(8, r14), r0
    tst r0, r0
    bt .L_0600A476
    mov.l @r14, r0
    cmp/eq #0x1, r0
    bt .L_0600A484
.L_0600A476:
    bsr gfs_set_error
    mov #-0x8, r4
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600A484:
    cmp/pz r4
    bf .L_0600A48E
    mov.l @(12, r14), r3
    cmp/gt r4, r3
    bt .L_0600A49C
.L_0600A48E:
    bsr gfs_set_error
    mov #-0x9, r4
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600A49C:
    mov.l .L_gfs_entry_named_0600A528, r2
    jsr @r2
    mov.l @(8, r14), r5
    mov.l r0, @r15
    bsr gfs_set_error
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600A4B8
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600A4B8:
    mov.l @r15, r0
    add #0xC, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
