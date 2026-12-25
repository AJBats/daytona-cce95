/* unused_link_last_command: CCE's 0603A708-0603A721
 * Links the command r4, or the first after it that isn't one to be skipped, on to r5. */
    .global unused_link_last_command
unused_link_last_command:
    mov.l .L_pool_0603A738, r0
    shll2 r4
    shll r4
    add r0, r4
.L_0603A710:
    mov r4, r0
    add #-0x2, r0
    mov.b @r0, r0
    tst #0x70, r0
    bf .L_0603A71E
    bra .L_0603A710
    add #0x20, r4
.L_0603A71E:
    rts
    mov.w r5, @r4
