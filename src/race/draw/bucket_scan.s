/* bucket_scan: ours, not in CCE
 * Links the used depth buckets into the VDP1 list, reading them two to a loop through the cache. */

    .balign 4
    /* == Ultimate: bucket_scan == */
bucket_scan_scan:
    sts.l pr, @-r15
    mov.l .L_pool_bucket_scan_cmds_at, r7  /* the command table */
    mov #0, r2
    shlr r6  /* pairs */
    add #-4, r5  /* r5: the lower of the pair */
bucket_scan_scan_pair:
    mov.w @(4, r5), r0
    tst r0, r0
    bf bucket_scan_scan_hi
bucket_scan_scan_lo:
    mov.w @r5, r0
    tst r0, r0
    bf bucket_scan_scan_lo_hit
bucket_scan_scan_next:
    dt r6
    bf/s bucket_scan_scan_pair
    add #-8, r5
    lds.l @r15+, pr
    rts
    mov r4, r8
bucket_scan_scan_hi:
    mov r5, r3
    bsr bucket_scan_scan_link
    add #4, r3
    bra bucket_scan_scan_lo
    nop
bucket_scan_scan_lo_hit:
    bsr bucket_scan_scan_link
    mov r5, r3
    bra bucket_scan_scan_next
    nop
bucket_scan_scan_link:  /* r0 the bucket's head, r3 the bucket: CCE's linking */
    mov r4, r1
    shll2 r1
    shll r1
    add r7, r1
    mov.w r0, @(2, r1)  /* the last command links on to the head */
    mov.w r2, @r3  /* the bucket emptied */
    mov.w @(2, r3), r0
    rts
    mov r0, r4  /* its tail the last command */
    nop  /* align */
    .balign 4
.L_pool_bucket_scan_cmds_at:
    .4byte 0x0601B000
    .balign 4
