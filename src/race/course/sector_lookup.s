/* sector_lookup: ours, not in CCE
 * The camera's sector: the lookup's own, or the nearest record's when it finds none. Every record's centre
 * lies in a sector on all five courses, so there always is one (docs/two_player.md). */

    .balign 4
    /* == Ultimate: sector_fallback == */
sector_fallback_sector_lookup:  /* r13: the camera struct, r14: its eye (+0x20) */
    sts.l pr, @-r15
    mov.l .L_pool_sector_fallback_lookup_at, r0
    jsr @r0
    nop
    mov #96, r0  /* +0x60: the sector record under the eye */
    mov.l @(r0, r13), r0
    tst r0, r0
    bf sector_fallback_sector_done
    mov.l @(32, r13), r4  /* none: the eye's x and z */
    mov.l @(40, r13), r5
    mov.l .L_pool_sector_fallback_blk_at, r1
    mov.l @r1, r1  /* the sector map */
    mov.l @r1, r2  /* +0: the records, 48 bytes each */
    mov.l @(4, r1), r7  /* +4: the grid, a list of records for each cell or 0 */
    add r1, r2
    add r1, r7
sector_fallback_first_list:
    mov.l @r7+, r3  /* the first list starts where the records end */
    tst r3, r3
    bt sector_fallback_first_list
    add r1, r3
    mov #-1, r6  /* the nearest yet (|dx| + |dz|): as far as can be */
    mov #48, r12
sector_fallback_nearest:
    mov.l @(4, r2), r7  /* the quad's centre: halfway between corners 0 and 2 */
    mov.l @(20, r2), r8
    add r8, r7
    shar r7
    mov.l @(8, r2), r8
    mov.l @(24, r2), r9
    add r9, r8
    shar r8
    mov r7, r9
    sub r4, r9
    cmp/pz r9
    bt sector_fallback_dx_abs
    neg r9, r9
sector_fallback_dx_abs:
    mov r8, r10
    sub r5, r10
    cmp/pz r10
    bt sector_fallback_dz_abs
    neg r10, r10
sector_fallback_dz_abs:
    add r10, r9
    cmp/hs r6, r9
    bt sector_fallback_next_sector
    mov r9, r6
    mov r7, r11
    mov r8, r1
sector_fallback_next_sector:
    add r12, r2
    cmp/hs r3, r2
    bf sector_fallback_nearest
    add #-12, r15  /* look up again from that centre */
    mov.l r11, @r15
    mov.l r1, @(8, r15)
    mov r15, r14
    mov.l .L_pool_sector_fallback_lookup_at, r0
    jsr @r0
    nop
    add #12, r15
    mov #96, r0
    mov.l @(r0, r13), r0
    tst r0, r0
    bf sector_fallback_sector_done
.L_0603C714:
    mov.l .L_pool_sector_fallback_follow_at, r14  /* still none: the car the camera follows */
    mov.l .L_pool_sector_fallback_lookup_at, r0
    jsr @r0
    mov.l @r14, r14
sector_fallback_sector_done:
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_sector_fallback_lookup_at:
    .4byte camera_block
.L_pool_sector_fallback_follow_at:
    .4byte CAMERA_CAR
.L_pool_sector_fallback_blk_at:
    .4byte SECTOR_MAP
    .balign 4
