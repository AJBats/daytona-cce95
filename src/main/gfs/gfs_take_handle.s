/* gfs_take_handle: CCE's 0600B2C4-0600B2F5
 * r0 = a free file record, or 0. */
    .global gfs_take_handle
gfs_take_handle:
    mov.l .L_gfs_memory_0600B308, r3
    mov #0x0, r7
    mov.w .L_wpool_0600B2FE, r4
    mov.l @r3, r6
    add r6, r4
    bra .L_0600B2DE
    mov r7, r5
.L_0600B2D2:
    mov.l @r4, r0
    tst r0, r0
    bt .L_0600B2E4
    mov.w .L_wpool_0600B300, r2
    add #0x1, r5
    add r2, r4
.L_0600B2DE:
    mov.l @r6, r3
    cmp/ge r3, r5
    bf .L_0600B2D2
.L_0600B2E4:
    mov.l @r6, r1
    cmp/eq r1, r5
    bf .L_0600B2EE
    bra .L_0600B2F2
    mov r7, r4
.L_0600B2EE:
    mov #0x1, r3
    mov.l r3, @r4
.L_0600B2F2:
    rts
    mov r4, r0
