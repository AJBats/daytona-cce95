/* first_in_buckets: CCE's 06047986-0604799F
 * r0 = the first command in the r5 buckets down from r4, or the end of the list if all are empty. */
    .global first_in_buckets
first_in_buckets:
.L_06047986:
    mov.w @r4, r0
    tst r0, r0
    bf .L_06047994
    dt r5
    bf/s .L_06047986
    add #-0x4, r4
    mov.w .L_wpool_06047998, r0
.L_06047994:
    rts
    nop
.L_wpool_06047998:
    .2byte 0x01AC
.L_wpool_0604799A:
    .2byte 0x0000
    .balign 4
.L_pool_0604799C:
    .4byte COMMANDS_LINK
