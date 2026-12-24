/* gfs_free_handle: CCE's 0600B2F6-0600B313
 * Marks the file record free. */
    .global gfs_free_handle
gfs_free_handle:
    mov #0x0, r3
    rts
    mov.l r3, @r4
.L_wpool_0600B2FC:
    .2byte 0x0094
.L_wpool_0600B2FE:
    .2byte 0x0C60
.L_wpool_0600B300:
    .2byte 0x00A8
.L_wpool_0600B302:
    .2byte 0x0438
.L_wpool_0600B304:
    .2byte 0x044C
    .2byte 0xFFFF
    .balign 4
.L_gfs_memory_0600B308:
    .4byte gfs_memory
.L_gfs_entry_flags_named_0600B30C:
    .4byte gfs_entry_flags_named
.L_gfs_entry_flags_short_0600B310:
    .4byte gfs_entry_flags_short
