/* gfs_name_to_id: CCE's 0600A3E4-0600A45B
 * r0 = the number of the file named r4 in the current folder; -9 if it isn't there. */
    .global gfs_name_to_id
gfs_name_to_id:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_gfs_memory_0600A40C, r3
    add #-0x4, r15
    mov.w .L_wpool_0600A408, r2
    mov.l r4, @r15
    mov.l @r3, r14
    add r2, r14
    mov.l @(8, r14), r0
    tst r0, r0
    bt .L_0600A400
    mov.l @r14, r0
    cmp/eq #0x1, r0
    bt .L_0600A420
.L_0600A400:
    bra .L_0600A432
    mov #-0x8, r4
.L_wpool_0600A404:
    .2byte 0x00A0
.L_wpool_0600A406:
    .2byte 0x00C0
.L_wpool_0600A408:
    .2byte 0x0098
    .2byte 0xFFFF
    .balign 4
.L_gfs_memory_0600A40C:
    .4byte gfs_memory
.L_gfs_set_error_0600A410:
    .4byte gfs_set_error
.L_gfs_go_folder_0600A414:
    .4byte gfs_go_folder
.L_gfs_parse_folder_0600A418:
    .4byte gfs_parse_folder
.L_copy_struct_0600A41C:
    .4byte copy_struct
.L_0600A420:
    mov.l @(4, r14), r6
    mov.l @r15, r5
    mov.l .L_gfs_find_name_0600A51C, r3
    jsr @r3
    mov.l @(8, r14), r4
    mov r0, r14
    cmp/pz r14
    bt .L_0600A43C
    mov #-0x9, r4
.L_0600A432:
    add #0x4, r15
    mov.l .L_gfs_set_error_0600A520, r3
    lds.l @r15+, pr
    jmp @r3
    mov.l @r15+, r14
.L_0600A43C:
    mov.l .L_gfs_set_error_0600A520, r2
    jsr @r2
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600A452
    mov r4, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600A452:
    mov r14, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
