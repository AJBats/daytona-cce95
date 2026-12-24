/* cdr_reserve_last_part: CCE's 0600E9E8-0600EA0F
 * Keeps the buffer's last part and filter (17h) out of use, or lets them be used. */
    .global cdr_reserve_last_part
cdr_reserve_last_part:
    mov.l .L_cdr_memory_0600EADC, r5
    tst r4, r4
    bt/s .L_0600E9FE
    mov.l @r5, r6
    mov #0x1, r4
    mov #0x17, r0
    mov.b r4, @(r0, r6)
    mov.l @r5, r2
    add #0x18, r2
    bra .L_0600EA0C
    add r2, r0
.L_0600E9FE:
    mov #0x0, r4
    mov #0x17, r0
    mov.b r4, @(r0, r6)
    mov.l @r5, r2
    mov r2, r3
    add #0x18, r3
    add r3, r0
.L_0600EA0C:
    rts
    mov.b r4, @r0
