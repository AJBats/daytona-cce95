/* cd_clear_flags: CCE's 0600A01A-0600A02B
 * Clears the HIRQ flags that are 0 in r4, and forgets them in cd_flags_seen. */
    .global cd_clear_flags
cd_clear_flags:
    mov #0x1, r0
    mov.l .L_cd_flags_seen_0600A134, r5
    mov.l .L_pool_0600A130, r1
    mov.w @r5, r2
    mov.w @r1, r3
    or r3, r2
    mov.w r2, @r5
    bra cd_write_flags
    or r0, r4
