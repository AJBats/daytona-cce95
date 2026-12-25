/* unused_first_in_buckets: CCE's 0603A722-0603A73B
 * r0 = the first command in the r5 buckets down from r4, or the end of the list if all are empty. */
    .global unused_first_in_buckets
unused_first_in_buckets:
    mov.w @r4, r0
    tst r0, r0
    bf .L_0603A730
    dt r5
    bf/s unused_first_in_buckets
    add #-0x4, r4
    mov.w .L_wpool_0603A734, r0
.L_0603A730:
    rts
    nop
.L_wpool_0603A734:
    .2byte 0x01AC
    .2byte 0x0000
    .balign 4
.L_pool_0603A738:
    .4byte COMMANDS_LINK
