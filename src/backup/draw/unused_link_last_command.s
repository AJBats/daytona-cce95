/* unused_link_last_command: CCE's 0602FCC8-0602FCE1
 * Links the command r4, or the first after it that isn't one to be skipped, on to r5. */
    .global unused_link_last_command
unused_link_last_command:
    mov.l .L_pool_0602FCF8, r0
    shll2 r4
    shll r4
    add r0, r4
.L_0602FCD0:
    mov r4, r0
    add #-0x2, r0
    mov.b @r0, r0
    tst #0x70, r0
    bf .L_0602FCDE
    bra .L_0602FCD0
    add #0x20, r4
.L_0602FCDE:
    rts
    mov.w r5, @r4
