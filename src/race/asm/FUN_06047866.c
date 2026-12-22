/* FUN_06047866  0x06047866-0x060478B7  (generated naked asm shim) */

/* Ultimate, bucket_scan (from DaytonaDecompV2 patches/bucket_scan.s):
 * The depth buckets are linked into the command list faster: through the
 * cache, two to a loop. Assembled into patches/bucket_scan.patch by
 * tools/mkpatch.py.
 *
 * After both CPUs have drawn, each links half of the depth buckets into
 * VDP1's command list (06047748, a one-player race's: 2560 buckets at
 * 06060000-060627FF for the master, 06062800-06064FFF for the slave, a
 * word head and a word tail each, scanned from the top). Nearly all are
 * empty, and CCE read each cache-through, one bus read and a taken branch
 * a bucket: 2.6 ms on each CPU every tick in the Three Seven attract
 * (calibrated Mednafen). Both CPUs purge their caches right before the scan
 * (06047810, 06047868), and the drawing writes the buckets cache-through,
 * so read through the cache they are fresh and come four to a line; the
 * scan's clearing writes go through to memory as every write does, and the
 * next drawing uses the buckets cache-through again. The loop (scan, in
 * patches/car_job.s's cave) takes two buckets a turn and branches out only
 * on a full one. The two-player scan (06047770) keeps its own literals and
 * loop.
 */

int FUN_06047866(void) asm {
        sts.l pr, @-r15
        mov.l .L_pool_06047894, r1
        mov #0x11, r0
        mov.b r0, @r1
        mov.l .L_pool_0604789C, r1
        mov.l @(4, r1), r4
        mov.l .L_pool_060478B4, r5
        mov.l .L_pool_060478AC, r6
        bsr FUN_06047748
        nop
        mov.l .L_pool_0604789C, r1
        mov.l r4, @(4, r1)
        lds.l @r15+, pr
        rts
        nop
    .L_wpool_06047884:
        .2byte 0x8000
    .L_wpool_06047886:
        .2byte 0x01A8
    .L_wpool_06047888:
        .2byte 0x01BC
    .L_wpool_0604788A:
        .2byte 0x01AC
    .L_pool_0604788C:
        .4byte 0x0605490C
    .L_pool_06047890:
        .4byte 0x0600751C
    .L_pool_06047894:
        .4byte 0xFFFFFE92
    .L_pool_06047898:
        .4byte 0x06054914
    .L_pool_0604789C:
        .4byte 0x26003F00
    .L_pool_060478A0:
        .4byte FUN_06047866
    .L_pool_060478A4:
        .4byte 0x06007500
    .L_pool_060478A8:
        /* == Ultimate: bucket_scan == */
        .4byte 0x060627FC  /* was 260627FC: the master's buckets, from the top */
    .L_pool_060478AC:
        .4byte 0x00000A00
    .L_pool_060478B0:
        .4byte 0x0601B000
    .L_pool_060478B4:
        /* == Ultimate: bucket_scan == */
        .4byte 0x06064FFC  /* was 26064FFC: the slave's */
}
