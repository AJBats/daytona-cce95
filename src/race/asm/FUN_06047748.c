/* FUN_06047748  0x06047748-0x0604776F  (generated naked asm shim) */
int FUN_06047748(void) asm {
        /* == Ultimate: bucket_scan == */
        /* 06047748, called from both halves: r4 the list's last command so far, r5 */
        /* the top bucket, r6 the count (2560, even). Gives the last command in r4 */
        /* and r8. */
        mov.l .L_pool_bucket_scan_scan_at, r0
        jmp @r0
    .L_0604774C:
        nop
        nop  /* align */
    .L_pool_bucket_scan_scan_at:
        .4byte bucket_scan_scan
        shll2 r1
        shll r1
        add r7, r1
        mov.w r0, @(2, r1)
        mov.w r2, @r5
        mov.w @(2, r5), r0
        mov r0, r4
    .L_06047762:
        dt r6
        bf/s .L_0604774C
        add #-0x4, r5
        rts
        mov r4, r8
    .L_pool_0604776C:
        .4byte 0x0601B000
}
