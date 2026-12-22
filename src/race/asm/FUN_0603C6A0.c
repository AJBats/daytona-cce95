/* FUN_0603C6A0  0x0603C6A0-0x0603C795  (generated naked asm shim) */
int FUN_0603C6A0(void) asm {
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
        mov.l @(4, r1), r3  /* +4: the grid, after the last record */
        add r1, r2
        add r1, r3
        add #-47, r3  /* past the last whole record */
        mov.l .L_pool_sector_fallback_far_at, r6  /* the nearest yet (|dx| + |dz|) */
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
        mov.l @r14, r14
        mov.l .L_pool_sector_fallback_lookup_at, r0
        jsr @r0
        nop
    sector_fallback_sector_done:
        lds.l @r15+, pr
        rts
        nop
    .L_pool_sector_fallback_lookup_at:
        .4byte FUN_0602A6EC
    .L_pool_sector_fallback_follow_at:
        .4byte 0x06052098
    .L_pool_sector_fallback_blk_at:
        .4byte 0x06054934
    .L_pool_sector_fallback_far_at:
        .4byte 0x7FFFFFFF
        /* == Ultimate: car_choice == */
        /* The TEX load (r4 the TEX file's name, r5 where it goes, r12 the player): */
        /* a '95 car on DUSA's body loads its own paint, PLCAR3n (PLCAR5n in */
        /* two-player) for car n from 1, over the name's digits; the Hornet and the */
        /* secret car keep PLCAR09/29's, the Gallop. */
    car_choice_tex_load:
        sts.l pr, @-r15
        mov.l .L_pool_car_choice_is_dusa_at2, r0
        jsr @r0
        mov r12, r1
        bf car_choice_tex_go
        mov r12, r0
        shll r0
        add r12, r0
        shll r0  /* player x 6 */
        mov.l .L_pool_car_choice_cars_at2, r2
        mov.b @(r0, r2), r0
        cmp/eq #8, r0
        bt car_choice_tex_go
        tst r0, r0
        bt car_choice_tex_go
        add #0x31, r0  /* '1' + car from 0 */
        mov.b r0, @(6, r4)
        mov.l .L_pool_car_choice_mode_at, r2
        mov.b @r2, r0
        cmp/eq #2, r0
        mov #0x33, r0  /* '3' */
        bf car_choice_tex_tens
        mov #0x35, r0  /* '5' in two-player */
    car_choice_tex_tens:
        mov.b r0, @(5, r4)
    car_choice_tex_go:
        lds.l @r15+, pr
        mov.l .L_pool_car_choice_tex_loader, r0
        jmp @r0
        nop
    .L_pool_car_choice_is_dusa_at2:
        .4byte car_choice_is_dusa
    .L_pool_car_choice_cars_at2:
        .4byte 0x060540B6
    .L_pool_car_choice_mode_at:
        .4byte 0x002FC233  /* 2 in two-player */
    .L_pool_car_choice_tex_loader:
        .4byte FUN_0604828C
        add #0x1, r14
        cmp/ge r10, r14
        bf/s .L_0603C714
        add #0x2, r13
        lds.l @r15+, pr
        mov.l @r15+, r8
        mov.l @r15+, r9
        mov.l @r15+, r10
        mov.l @r15+, r11
        mov.l @r15+, r12
        mov.l @r15+, r13
        rts
        mov.l @r15+, r14
}
