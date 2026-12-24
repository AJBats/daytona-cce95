/* cd_write_command: CCE's 0600A1DC-0600A1F5
 * Writes the four words at r4 to the CD block's command registers. */
    .global cd_write_command
cd_write_command:
    mov.w @r4, r3
    mov.l .L_pool_0600A220, r2
    mov.l .L_pool_0600A224, r1
    mov.w r3, @r2
    mov.w @(2, r4), r0
    add #0xC, r2
    mov.l .L_pool_0600A228, r3
    mov.w r0, @r1
    mov.w @(4, r4), r0
    mov.w r0, @r3
    mov.w @(6, r4), r0
    rts
    mov.w r0, @r2
