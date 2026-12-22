/* FUN_06039014  0x06039014-0x0603910F  (generated naked asm shim) */
int FUN_06039014(void) asm {
        /* == Ultimate: tyre_sound == */
        mov.l r14, @-r15  /* 06039014's entry, as before */
        mov r4, r14
        sts.l pr, @-r15
        bra .L_060390B0  /* the rest: flag clears, bank 1 songs 9 and 12 */
        nop
    tyre_sound_tyres:  /* r2 = the player's car; r4, r5 for 06007940 */
        mov.l .L_pool_tyre_sound_mailboxes, r6  /* 06007940's, by player */
        extu.b r4, r0
        shll2 r0
        mov.l @(r0, r6), r6
        add #0x10, r6
        mov #0x68, r0
        mov.l @(r0, r2), r3  /* slip angle */
        cmp/pz r3
        bt tyre_sound_slip_abs
        neg r3, r3
    tyre_sound_slip_abs:
        shlr8 r3
        shlr2 r3
        mov r3, r0
        mov.b r0, @r6
        mov.b @(1, r6), r0  /* brake hold */
        tst r0, r0
        bt tyre_sound_brake_check
        add #-1, r0
        mov.b r0, @(1, r6)
        tst r0, r0
        bt tyre_sound_brake_done  /* ran out this tick: off, no check (DUSA) */
    tyre_sound_brake_check:
        mov #0x24, r0
        mov.l @(r0, r2), r3  /* speed */
        tst r3, r3
        bt tyre_sound_brake_done
        bra tyre_sound_grid_hold
        mov #0x5C, r0
    .L_pool_tyre_sound_mailboxes:
        .4byte 0x06010AB0
    tyre_sound_grid_hold:  /* car mode 9 (06037E28), waiting on the grid: */
        mov.l @(r0, r2), r0  /* the mode zeroes +0x24 each tick, then the */
        cmp/eq #9, r0  /* speed update refills it from the change in */
        bt tyre_sound_brake_done  /* rpm, so revving reads as moving */
        bra tyre_sound_brake_pedal
        mov #0x48, r0
        mov.b r3, @(r0, r14)
    .L_wpool_06039064:
        .2byte 0x01A2
    .L_wpool_06039066:
        .2byte 0xFDFF
    .L_wpool_06039068:
        .2byte 0x019C
    .L_wpool_0603906A:
        .2byte 0x019E
    .L_wpool_0603906C:
        .2byte 0x01A0
    .L_wpool_0603906E:
        /* == Ultimate: tyre_sound == */
    tyre_sound_brake_pedal:
        shll r0
        mov.l @(r0, r2), r3  /* brake pedal, 0-255 */
        mov #-56, r0
        extu.b r0, r0
        cmp/gt r0, r3  /* over 200 */
        bf tyre_sound_brake_done
        mov #15, r0
        mov.b r0, @(1, r6)
    tyre_sound_brake_done:
        mov.w .L_wpool_tyre_sound_peel_timer, r0
        mov.w @(r0, r2), r3
        mov.b @(4, r6), r0
        cmp/eq r3, r0
        bt tyre_sound_send
        mov r3, r0
        mov.b r0, @(4, r6)
        mov #1, r3
        cmp/eq #15, r0
        bt tyre_sound_peel
        mov #2, r3
        cmp/eq #4, r0
        bf tyre_sound_send
    tyre_sound_peel:
        mov r3, r0
        mov.b r0, @(3, r6)
        mov.b @(2, r6), r0
        add #1, r0
        mov.b r0, @(2, r6)
    tyre_sound_send:
        mov.l .L_pool_tyre_sound_engine_send, r0
        jmp @r0
        nop
    .L_pool_tyre_sound_engine_send:
        .4byte 0x06007940
    .L_wpool_tyre_sound_peel_timer:
        .2byte 0x0176
        mov r14, r4
    .L_060390B0:
        mov.l @(48, r14), r2
        mov r14, r0
        mov.w .L_wpool_0603915C, r3
        add #0x33, r0
        and r3, r2
        mov.l r2, @(48, r14)
        mov.b @r0, r0
        tst #0x2, r0
        bt .L_060390D8
        mov.w .L_wpool_0603915E, r0
        mov.w @(r0, r14), r3
        tst r3, r3
        bf .L_060390D8
        mov #0x9, r6
        mov #0x1, r5
        bsr FUN_06039AA4
        mov r14, r4
        mov.w .L_wpool_06039160, r2
        mov.w .L_wpool_0603915E, r0
        mov.w r2, @(r0, r14)
    .L_060390D8:
        mov.l @(48, r14), r3
        mov #-0x3, r1
        mov.w .L_wpool_0603915E, r0
        and r1, r3
        mov.l r3, @(48, r14)
        mov.w @(r0, r14), r2
        tst r2, r2
        bt .L_060390F0
        mov.w .L_wpool_0603915E, r0
        mov.w @(r0, r14), r3
        add #-0x1, r3
        mov.w r3, @(r0, r14)
    .L_060390F0:
        mov r14, r0
        add #0x33, r0
        mov.b @r0, r0
        tst #0x1, r0
        bt .L_06039102
        mov #0xC, r6
        mov #0x1, r5
        bsr FUN_06039AA4
        mov r14, r4
    .L_06039102:
        mov #-0x2, r3
        mov.l @(48, r14), r2
        and r3, r2
        mov.l r2, @(48, r14)
        lds.l @r15+, pr
        rts
        mov.l @r15+, r14
}
