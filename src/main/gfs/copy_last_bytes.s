/* copy_last_bytes: CCE's 0600DB70-0600DB95
 * Copies the r4 bytes, 0 to 3, that are left after the longs. */
    .global copy_last_bytes
copy_last_bytes:
    add #-0x4, r15
    cmp/pl r4
    bf .L_0600DB92
    mov r5, r7
    mov.l @r6, r2
    mov #0x0, r6
    mov.l r2, @r15
    cmp/ge r4, r6
    bt/s .L_0600DB92
    mov r6, r5
.L_0600DB84:
    mov r15, r0
    mov.b @(r0, r5), r3
    mov.b r3, @r7
    add #0x1, r5
    cmp/ge r4, r5
    bf/s .L_0600DB84
    add #0x1, r7
.L_0600DB92:
    rts
    add #0x4, r15
