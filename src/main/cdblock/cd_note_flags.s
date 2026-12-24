/* cd_note_flags: CCE's 0600A044-0600A04D
 * Adds r4 to cd_flags_seen. */
    .global cd_note_flags
cd_note_flags:
    mov.l .L_cd_flags_seen_0600A134, r5
    mov.w @r5, r3
    or r4, r3
    rts
    mov.w r3, @r5
