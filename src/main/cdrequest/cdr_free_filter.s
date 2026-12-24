/* cdr_free_filter: CCE's 0600EC58-0600EC87
 * Gives it back. */
    .global cdr_free_filter
cdr_free_filter:
    cmp/pz r4
    bf .L_0600EC62
    mov #0x18, r2
    cmp/ge r2, r4
    bf .L_0600EC66
.L_0600EC62:
    rts
    mov #-0x6, r0
.L_0600EC66:
    mov.l .L_cdr_memory_0600EDF8, r2
    mov.l @r2, r5
    mov r5, r0
    add #0x18, r0
    mov.b @(r0, r4), r0
    cmp/eq #0x1, r0
    bt .L_0600EC78
    rts
    mov #-0x7, r0
.L_0600EC78:
    mov r5, r2
    add #0x18, r2
    add r2, r4
    mov #0x0, r3
    mov.b r3, @r4
    mov r3, r0
    rts
    nop
