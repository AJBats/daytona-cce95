/* gfs_find_active: CCE's 0600B3D8-0600B41B
 * r0 = the file r4's place in the list of files at work, or -1. */
    .global gfs_find_active
gfs_find_active:
    mov.l .L_gfs_memory_0600B410, r3
    mov.l @r3, r6
    add #0x34, r6
    bra .L_0600B3F2
    mov #0x0, r5
.L_0600B3E2:
    mov r5, r3
    shll2 r3
    mov r6, r2
    add r2, r3
    mov.l @r3, r1
    cmp/eq r1, r4
    bt .L_0600B3FA
    add #0x1, r5
.L_0600B3F2:
    mov #0x60, r0
    mov.l @(r0, r6), r3
    cmp/ge r3, r5
    bf .L_0600B3E2
.L_0600B3FA:
    mov #0x60, r0
    mov.l @(r0, r6), r1
    cmp/eq r1, r5
    bf .L_0600B404
    mov #-0x1, r5
.L_0600B404:
    rts
    mov r5, r0
.L_wpool_0600B408:
    .2byte 0x00B4
.L_wpool_0600B40A:
    .2byte 0x00A8
.L_wpool_0600B40C:
    .2byte 0x00B8
    .2byte 0xFFFF
    .balign 4
.L_gfs_memory_0600B410:
    .4byte gfs_memory
.L_copy_stop_0600B414:
    .4byte copy_stop
.L_cd_error_0600B418:
    .4byte cd_error
