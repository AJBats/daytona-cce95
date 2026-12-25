/* unused_gfs_sector_address: CCE's 0600B802-0600B863
 * r0 = the disc address of sector r5 of file number r4. */
    .global unused_gfs_sector_address
unused_gfs_sector_address:
    sts.l pr, @-r15
    mov.l .L_gfs_get_dir_info_0600B8A0, r3
    add #-0x10, r15
    mov.l r5, @r15
    mov r15, r5
    add #0x4, r5
    jsr @r3
    nop
    mov r0, r4
    cmp/pz r4
    bt .L_0600B820
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov r4, r0
.L_0600B820:
    mov r15, r4
    add #0x4, r4
    mov.b @(8, r4), r0
    extu.b r0, r4
    tst r4, r4
    bf .L_0600B83C
    mov.l @r15, r3
    mov r15, r0
    add #0x4, r0
    mov.l @r0, r0
    add #0x10, r15
    lds.l @r15+, pr
    rts
    add r3, r0
.L_0600B83C:
    mov.l @r15, r1
    mov.l .L_divide_hardware_0600B8A4, r3
    jsr @r3
    mov r4, r0
    mov r0, r3
    mov r15, r2
    add #0x4, r2
    mov.b @(9, r2), r0
    extu.b r0, r0
    add r4, r0
    mul.l r0, r3
    mov r15, r0
    sts macl, r3
    add #0x4, r0
    mov.l @r0, r0
    add r3, r0
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
