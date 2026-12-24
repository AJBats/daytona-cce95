/* gfs_first_folder: CCE's 0600B108-0600B1A3
 * Goes to the disc's first folder and reads it. */
    .global gfs_first_folder
gfs_first_folder:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0600B1C4, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    movt r0
    cmp/eq #0x1, r0
    bf/s .L_0600B16A
    mov r4, r14
    tst r14, r14
    bt .L_0600B128
    mov.l .L_cdr_reserve_last_part_0600B1C8, r2
    jsr @r2
    mov #0x1, r4
.L_0600B128:
    mov.l .L_gfs_go_root_0600B1CC, r3
    jsr @r3
    nop
    mov r0, r4
    cmp/pz r4
    bt .L_0600B13E
    lds.l @r15+, pr
    mov #-0x7, r4
    mov.l @r15+, r13
    bra gfs_set_error
    mov.l @r15+, r14
.L_0600B13E:
    mov #0x0, r13
    mov.l .L_gfs_memory_0600B1D0, r3
    mov.l @r3, r4
    mov.w .L_wpool_0600B1C0, r2
    add r2, r4
    mov.l r13, @(8, r4)
    mov.l r13, @(12, r4)
    mov.l r13, @(4, r4)
    bsr gfs_set_dir
    mov r13, r4
    tst r14, r14
    bt .L_0600B15C
    mov.l .L_cdr_reserve_last_part_0600B1C8, r3
    jsr @r3
    mov #0x0, r4
.L_0600B15C:
    mov.l .L_pool_0600B1D4, r2
    mov.w @r2, r4
    extu.w r4, r4
    bsr gfs_load_dir
    mov r14, r5
    bra .L_0600B192
    mov r0, r13
.L_0600B16A:
    tst r14, r14
    bf .L_0600B17E
    mov.l .L_gfs_go_root_0600B1CC, r2
    jsr @r2
    nop
    mov r0, r13
    cmp/pz r13
    bt .L_0600B192
    bra .L_0600B18A
    mov #-0x7, r4
.L_0600B17E:
    bsr gfs_read_root
    mov r14, r4
    mov r0, r13
    cmp/pl r13
    bt .L_0600B192
    mov r13, r4
.L_0600B18A:
    lds.l @r15+, pr
    mov.l @r15+, r13
    bra gfs_set_error
    mov.l @r15+, r14
.L_0600B192:
    bsr gfs_set_dir
    mov r14, r4
    bsr gfs_set_error
    mov #0x0, r4
    mov r13, r0
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
