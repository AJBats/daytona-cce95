/* The code of tone bank 0 in the race sound files for one player.
 * DUSA's tyre sounds on CCE95's 1P engine voice (docs/tyre_sound.md). Not a
 * disc patch: tools/engine_convert.py assembles this into tone bank 0 of the
 * 1P race sound files (sound RAM B000), so it is only there in 1P races. The
 * driver's engine module calls it after the player-1 engine when it finds
 * the tag (src/sound/engine/step_engine_and_tyres.s).
 *
 * The car tick (src/race/sound/car_tyre_sound.s) writes, with DUSA's rules, into the
 * player-1 mailbox: 6F10 |slip| >> 10, 6F11 the brake hold (on while not 0),
 * 6F12 a peel-out count and 6F13 its kind (1 onset, 2 end); and in 6F07,
 * in place of CCE's throttle level, the car mode, which times DUSA's start
 * woosh from the end of the grid (mode 9): the sound of the start lights
 * leaving, on slot 19 (DUSA 060121A8: AE 11 0E 51 frames after GO).
 *
 * Each sound is a layer of the engine voice (records 6-9, table blocks 6-9
 * at 7F300) on a slot of its own, played through the driver's layer routine
 * engine_layer: TL and pitch from the block at index v. Slip and brake key on when
 * v leaves 0 and off when it returns (DUSA's channels 1 and 2). The
 * peel-out is DUSA's one-shot on two slots, panned left and right; each
 * count starts it on the other of two pairs (slots 22-23, 20-21), so it
 * rings on over the last one as DUSA's new notes do, instead of cutting it.
 * With the engine off (rpm 0: pause, race over) slip and brake go off. */
    .4byte 0x44555341           /* 'DUSA': the driver hook's tag */
tyres:
    tst.b ready.l               /* first pass this race: forget the mailbox */
    bne.s started               /* an earlier race left */
    st ready.l
    clr.l 0x6f10.w
    clr.b 0x6f14.w
started:
    lea shadow.l,a3             /* what engine_layer reads: +2 index, +3 and +6 zero */
    move.l 0x6f98.w,0x18(a3)    /* bank base, as the engine's */
    moveq #0,d6
    tst.w 0x6f02.w              /* rpm */
    beq.s engine_off
    moveq #-1,d6
engine_off:
    move.b 0x6f10.w,d0          /* slip: DUSA's v = |slip| >> 10, at most 7 */
    cmpi.b #7,d0
    bls.s slip_v
    moveq #7,d0
slip_v:
    and.b d6,d0
    move.w #0x3c0,d4            /* slot 30 */
    movea.l #0x7f300,a2         /* block 6 */
    lea slip.l,a0
    bsr.w chan
    tst.b 0x6f11.w              /* brake: v 1 while the hold runs */
    sne d0
    andi.b #1,d0
    and.b d6,d0
    move.w #0x3e0,d4            /* slot 31 */
    movea.l #0x7f380,a2         /* block 7 */
    lea brake.l,a0
    bsr.w chan
    move.b 0x6f0f.w,d0          /* the gear, which nothing here reads: the car */
    cmpi.b #0xff,d0             /* tick (30 Hz) writes it, this marks it seen, */
    beq.s woosh_key             /* so the woosh counts car ticks, not driver ticks */
    st 0x6f0f.w                 /* (the driver's own tick wanders 180-220 Hz) */
    move.b 0x6f07.w,d0          /* the car mode, sent in place of CCE's throttle */
    cmpi.b #9,d0                /* level (src/race/sound/car_tyre_sound.s) */
    bne.s woosh_run
    move.w #29,woosh_t.l        /* on the grid: car ticks to the key-off. DUSA keys */
    bra.s woosh_key             /* it 53.5 frames after its last grid tick, 3 frames */
woosh_run:
    tst.w woosh_t.l
    beq.s woosh_key
    subq.w #1,woosh_t.l
woosh_key:
    moveq #0,d0
    move.w woosh_t.l,d1
    beq.s woosh_v
    cmpi.w #2,d1
    bhi.s woosh_v
    moveq #1,d0                 /* keyed for the last 2 car ticks */
woosh_v:
    and.b d6,d0
    move.w #0x260,d4            /* slot 19 */
    movea.l #0x7f500,a2         /* block 10 */
    lea woosh.l,a0
    bsr.w chan
    tst.b d6
    beq.w done
    move.b 0x6f12.w,d0          /* peel-out count */
    cmp.b count.l,d0
    beq.w done
    move.b d0,count.l
    not.b pair.l
    beq.s pair_b
    move.w #0x2c0,d4            /* slot 22, left */
    movea.l #0x7f400,a2         /* block 8 */
    lea peel_l.l,a0
    bsr.s peel
    move.w #0x2e0,d4            /* slot 23, right */
    movea.l #0x7f480,a2         /* block 9 */
    lea peel_r.l,a0
    bra.s peel
pair_b:
    move.w #0x280,d4            /* slot 20, left */
    movea.l #0x7f400,a2
    lea peel_l2.l,a0
    bsr.s peel
    move.w #0x2a0,d4            /* slot 21, right */
    movea.l #0x7f480,a2
    lea peel_r2.l,a0
peel:
    bsr.s release               /* restart: off (a slot still keyed won't key on */
    clr.w (a0)                  /* again), then set up and key on afresh */
    move.b 0x6f13.w,d0          /* kind: table index */
chan:                           /* d0 v, d4 slot, a2 block, a0 last v then keyed flag */
    cmp.b (a0)+,d0
    beq.w done
    move.b d0,-1(a0)
    tst.b d0
    beq.s key_off
    tst.b (a0)
    bne.s keyed
    move.l #0x00ff0000,0xc(a5,d4.w)/* silent, no modulation: a sequence may have */
    /* left bits here, and a release still rings */
keyed:
    move.b d0,0x2(a3)
    jmp engine_layer.l          /* update TL and pitch, or set up and key on */
key_off:
    tst.b (a0)
    beq.w done
    sf (a0)
release:
    move.b (a5,d4.w),d0
    andi.b #0x7,d0
    ori.b #0x10,d0
    move.b d0,(a5,d4.w)
done:
    rts

ready:
    .byte 0
count:
    .byte 0
pair:
    .byte 0
    .byte 0
peel_l2:
    .byte 0
    .byte 0
peel_r2:
    .byte 0
    .byte 0
slip:
    .byte 0
    .byte 0
brake:
    .byte 0
    .byte 0
peel_l:
    .byte 0
    .byte 0
peel_r:
    .byte 0
    .byte 0
woosh:
    .byte 0
    .byte 0
woosh_t:
    .2byte 0
shadow:
    .4byte 0
    .4byte 0
    .4byte 0
    .4byte 0
    .4byte 0
    .4byte 0
    .4byte 0
