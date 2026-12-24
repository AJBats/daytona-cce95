/* drive_plan_read: CCE's 0600E348-0600E487
 * Works out which sectors to read next. */
    .global drive_plan_read
drive_plan_read:
    mov.l r14, @-r15
    mov #0x58, r0
    mov.l r13, @-r15
    mov r4, r14
    mov.l r12, @-r15
    mov r4, r13
    mov.l r11, @-r15
    mov r5, r11
    mov.l r10, @-r15
    mov r4, r10
    mov.l r9, @-r15
    mov r6, r9
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l @(r0, r14), r3
    mov #0x54, r0
    mov.l @(r0, r14), r2
    mov #0x5C, r0
    sub r3, r2
    mov r2, r5
    mov.l r2, @r11
    mov.l @(r0, r14), r4
    cmp/ge r4, r5
    bt/s .L_0600E37E
    add #0x1C, r13
    bra .L_0600E380
    mov r5, r3
.L_0600E37E:
    mov r4, r3
.L_0600E380:
    mov.l r3, @r11
    mov.l .L_drive_get_place_0600E464, r3
    jsr @r3
    mov r13, r4
    mov r0, r5
    bsr drive_interleave
    mov r10, r4
    mov.l @(4, r10), r8
    mov.l .L_gfs_memory_0600E468, r12
    add r0, r8
    mov #0x4C, r0
    mov.l @(r0, r14), r0
    cmp/eq #0x1, r0
    bf .L_0600E3CC
    mov.l .L_pool_0600E46C, r5
    mov #0x0, r6
    mov.l .L_drive_sectors_in_0600E470, r2
    jsr @r2
    mov r14, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600E3AE
    mov #0x0, r4
.L_0600E3AE:
    cmp/pl r4
    bf .L_0600E3CE
    mov.l .L_gfs_memory_0600E468, r2
    mov.w .L_wpool_0600E45E, r0
    mov.l @r2, r3
    mov.l @(r0, r3), r1
    cmp/ge r1, r8
    bt .L_0600E3CE
    mov.l @r12, r2
    mov.w .L_wpool_0600E45E, r0
    mov.l @(r0, r2), r3
    sub r8, r3
    sub r3, r4
    bra .L_0600E3CE
    nop
.L_0600E3CC:
    mov #0x0, r4
.L_0600E3CE:
    mov.l @r11, r2
    cmp/ge r2, r4
    bf .L_0600E40A
    mov.l @r11, r3
    mov #0x58, r0
    mov.l @(r0, r14), r2
    add r3, r2
    mov.l r2, @(r0, r14)
    mov r2, r1
    mov #0x54, r0
    mov.l @(r0, r14), r0
    cmp/eq r1, r0
    bf .L_0600E3FC
    mov.w .L_wpool_0600E460, r0
    mov #0x4, r2
    mov.l r2, @r9
    mov.l @r12, r3
    mov r3, r2
    mov.l @(r0, r2), r1
    add #-0x4, r0
    mov.l r1, @(r0, r3)
    bra .L_0600E406
    nop
.L_0600E3FC:
    mov.w .L_wpool_0600E45E, r0
    mov #0x2, r2
    mov.l r2, @r9
    mov.l @r12, r3
    mov.l r8, @(r0, r3)
.L_0600E406:
    bra .L_0600E476
    mov #0x0, r0
.L_0600E40A:
    mov.l @r11, r3
    mov.l .L_drive_get_place_0600E464, r2
    sub r4, r3
    mov.l r3, @r11
    mov.l r8, @(40, r13)
    jsr @r2
    mov r13, r4
    mov.l @r11, r5
    add r0, r5
    bsr drive_interleave
    mov r10, r4
    mov.l @(4, r10), r2
    add r2, r0
    mov.l r0, @(44, r13)
    mov.l @r12, r4
    mov.w .L_wpool_0600E45E, r0
    mov.l @(r0, r4), r4
    mov.l @(40, r13), r5
    cmp/gt r5, r4
    bt .L_0600E474
    mov.l @r12, r2
    mov.w .L_wpool_0600E460, r0
    mov.l @(r0, r2), r3
    cmp/ge r3, r5
    bt .L_0600E474
    mov.l @(44, r13), r1
    cmp/ge r1, r4
    bt .L_0600E474
    mov.l @r12, r2
    mov.w .L_wpool_0600E460, r0
    mov.l @(r0, r2), r3
    mov.l @(44, r13), r1
    cmp/gt r3, r1
    bt .L_0600E474
    mov.l @r12, r3
    mov.l @(40, r13), r2
    mov.w .L_wpool_0600E45E, r0
    mov.l r2, @(r0, r3)
    mov #0x1, r3
    mov.l r3, @r9
    bra .L_0600E476
    mov #0x0, r0
.L_wpool_0600E45E:
    .2byte 0x00AC
.L_wpool_0600E460:
    .2byte 0x00B0
    .2byte 0xFFFF
    .balign 4
.L_drive_get_place_0600E464:
    .4byte drive_get_place
.L_gfs_memory_0600E468:
    .4byte gfs_memory
.L_pool_0600E46C:
    .4byte 0x7FFFFFFF
.L_drive_sectors_in_0600E470:
    .4byte drive_sectors_in
.L_0600E474:
    mov #0x1, r0
.L_0600E476:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
