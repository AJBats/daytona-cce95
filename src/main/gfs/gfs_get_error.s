/* gfs_get_error: CCE's 0600B0A6-0600B0BD
 * Copies the last error's record to r4. */
    .global gfs_get_error
gfs_get_error:
    mov r4, r1
    mov.w .L_wpool_0600B0DC, r0
    sts.l pr, @-r15
    mov.l .L_gfs_memory_0600B0F8, r3
    mov.l @r3, r2
    mov.l .L_copy_struct_0600B0FC, r3
    add r0, r2
    jsr @r3
    mov #0xC, r0
    lds.l @r15+, pr
    rts
    nop
