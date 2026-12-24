/* cdr_is_deleted: CCE's 0600F0C8-0600F0E5
 * r0 = 1 once they are. */
    .global cdr_is_deleted
cdr_is_deleted:
    mov.l .L_cdr_memory_0600F1A4, r3
    mov.l @r3, r5
    mov.w .L_wpool_0600F19E, r0
    mov.l @(r0, r5), r0
    tst r0, r0
    bt .L_0600F0E0
    mov.w .L_wpool_0600F1A0, r0
    mov.l @(r0, r5), r2
    cmp/eq r4, r2
    bf .L_0600F0E0
    rts
    mov #0x0, r0
.L_0600F0E0:
    mov #0x1, r0
    rts
    nop
