/* first_in_buckets: CCE's 06035A7A-06035A93
 * r0 = the first command in the r5 buckets down from r4, or the end of the list if all are empty. */
    .global first_in_buckets
first_in_buckets:
    mov.w @r4, r0
    tst r0, r0
    bf .L_06035A88
    dt r5
    bf/s first_in_buckets
    add #-0x4, r4
    mov.w .L_wpool_06035A8C, r0
.L_06035A88:
    rts
    nop
.L_wpool_06035A8C:
    .2byte 0x01AC
    .2byte 0x0000
    .balign 4
.L_pool_06035A90:
    .4byte COMMANDS_LINK
