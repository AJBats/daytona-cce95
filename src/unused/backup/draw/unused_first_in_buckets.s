/* unused_first_in_buckets: CCE's 0602FCE2-0602FCFB
 * r0 = the first command in the r5 buckets down from r4, or the end of the list if all are empty. */
    .global unused_first_in_buckets
unused_first_in_buckets:
    mov.w @r4, r0
    tst r0, r0
    bf .L_0602FCF0
    dt r5
    bf/s unused_first_in_buckets
    add #-0x4, r4
    mov.w .L_wpool_0602FCF4, r0
.L_0602FCF0:
    rts
    nop
.L_wpool_0602FCF4:
    .2byte 0x01AC
    .2byte 0x0000
    .balign 4
.L_pool_0602FCF8:
    .4byte COMMANDS_LINK
