/* FUN_0600689E: CCE's 0600689E-060068B7 */
    .global FUN_0600689E
FUN_0600689E:
    mov.l .L_DAT_0601332C_06006974, r6
    bra .L_060068AE
    nop
.L_060068A4:
    mov.b @r4+, r3
    mov.w @r6, r1
    add r1, r3
    mov.w r3, @r5
    add #0x2, r5
.L_060068AE:
    mov.b @r4, r2
    tst r2, r2
    bf .L_060068A4
    rts
    mov r5, r0
