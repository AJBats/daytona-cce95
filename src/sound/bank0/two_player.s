/* The code of tone bank 0 in the race sound files for two players.
 * DUSA's engine and tyre sounds for both players in CCE95's 2P races
 * (docs/two_player.md). Not a disc patch: tools/engine_convert.py assembles
 * this into tone bank 0 of the 2P race sound files (sound RAM B000). When
 * bank 0 carries the tag 'DUS2', the driver's engine module hands its whole
 * tick to this code instead of running CCE's two 4-layer engines, and
 * reserves slots 16-31 for it (src/sound/engine/step_engine_and_tyres.s).
 *
 * Slots: 16-17 the peel-out, shared by both players (each one starts on the
 * other slot, so it rings on over the last as DUSA's do); 18-19 player 1's
 * slip and brake, 20-21 player 2's; 22-26 player 1's engine, 27-31 player
 * 2's. Each sound is set up and played by the driver's layer routine engine_layer
 * from its table block at 7F000 (blocks 0-5 DUSA's six engine layers, 6
 * slip, 7 brake, 8 peel-out), then panned to its player's side with the pan
 * words in block 15 (7F780 player 1, 7F782 player 2; centre in the mono
 * files).
 *
 * DUSA's engine has six layers, at most five in range at once. Five slots
 * play them: the top-end layer (3, in range from step 19) and one of the
 * idle pair (4, up to step 17) share a slot, which switches blocks at step
 * 18, where both tables are silent.
 *
 * The car tick (src/race/sound/car_tyre_sound.s) writes each player's tyre values
 * after its engine values: player 1 at 6F10, player 2 at 6F30 (|slip| >>
 * 10, the brake hold, a peel-out count and its kind). */
    .4byte 0x44555332           /* 'DUS2': the driver hook's tag */
tick:
    tst.b ready.l               /* first pass this race: forget the mailboxes */
    bne.s started               /* an earlier race left, and key our slots off: */
    st ready.l                  /* a sequence may have left one keyed, and a */
    clr.l 0x6f10.w              /* slot still keyed won't key on again */
    clr.b 0x6f14.w
    clr.l 0x6f30.w
    clr.b 0x6f34.w
    move.w #0x200,d4            /* slot 16 */
first_off:
    bsr.w release
    addi.w #0x20,d4
    cmpi.w #0x400,d4
    bne.s first_off
started:
    lea p1.l,a1
    bsr.s player
    lea p2.l,a1
player:                         /* a1 the player's record */
    movea.w 0x2(a1),a3          /* engine shadow (6F80, 6FA0) */
    move.l 0x18(a3),d0          /* bank base: 0 until the mode command */
    beq.w done                  /* set this player up */
    movea.l #0x7f000,a2
    move.w 0x4(a1),d5
    move.w 0x0(a2,d5.w),d5      /* this player's pan (DIPAN) */
    andi.w #0x1f00,d5
    lsr.w #8,d5
    move.l a1,-(a7)
    movea.w (a1),a1             /* mailbox (6F00, 6F20) */
    jsr engine_rpm.l            /* rpm -> step i and fraction f */
    jsr engine_throttle.l       /* throttle level */
    moveq #0,d7                 /* d7: 0 with the engine off (rpm 0: pause, */
    tst.w 0x2(a1)               /* race over), else -1 */
    beq.s engine_off
    moveq #-1,d7
engine_off:
    movea.l (a7)+,a1
    lea 0xe(a1),a0              /* per slot: block, keyed flag */
    move.w 0x6(a1),d4           /* first engine slot */
    moveq #0,d6                 /* plan entry */
engine:
    tst.b d7
    beq.s engine_slot_off
    lea plan.l,a4
    moveq #0,d0
    move.b 0x2(a3),d0           /* i */
    move.b 0x0(a4,d6.w),d1      /* block below the switch step */
    cmp.b 0x2(a4,d6.w),d0
    bcs.s block_chosen
    move.b 0x1(a4,d6.w),d1      /* block from it */
block_chosen:
    tst.b 0x1(a0)
    beq.s block_set
    btst #3,(a5,d4.w)           /* keyed off behind our back (the mode */
    beq.s lost                  /* command keys slots 24-31 off) */
    cmp.b (a0),d1
    beq.s block_set
    bsr.w release               /* another layer for this slot: restart it */
lost:
    sf 0x1(a0)
block_set:
    move.b d1,(a0)
    andi.w #0xff,d1
    lsl.w #7,d1
    movea.l #0x7f000,a2
    lea 0x0(a2,d1.w),a2
    move.l a0,-(a7)
    addq.l #1,a0                /* the keyed flag, for engine_layer */
    tst.b (a0)
    bne.s engine_update
    move.l #0x00ff0000,0xc(a5,d4.w)
    bsr.w setup
    bra.s engine_done
engine_update:
    jsr engine_layer.l          /* TL and pitch at i, f */
engine_done:
    movea.l (a7)+,a0
    bra.s engine_next
engine_slot_off:
    tst.b 0x1(a0)
    beq.s engine_next
    sf 0x1(a0)
    bsr.w release
engine_next:
    addq.l #2,a0
    addi.w #0x20,d4
    addq.w #3,d6
    cmpi.w #15,d6
    bne.w engine

    lea shadow.l,a3             /* the tyres' own shadow: +2 v, +3 and +6 zero */
    move.l 0x6f98.w,0x18(a3)    /* bank base, as the engine's */
    movea.w (a1),a0
    move.b 0x10(a0),d0          /* slip: DUSA's v = |slip| >> 10, at most 7 */
    cmpi.b #7,d0
    bls.s slip_v
    moveq #7,d0
slip_v:
    and.b d7,d0
    move.w 0x8(a1),d4
    movea.l #0x7f300,a2         /* block 6 */
    lea 0x18(a1),a0
    bsr.w chan
    movea.w (a1),a0
    tst.b 0x11(a0)              /* brake: v 1 while the hold runs */
    sne d0
    andi.b #1,d0
    and.b d7,d0
    move.w 0xa(a1),d4
    movea.l #0x7f380,a2         /* block 7 */
    lea 0x1a(a1),a0
    bsr.w chan
    tst.b d7
    beq.w done
    movea.w (a1),a0
    move.b 0x12(a0),d0          /* peel-out count */
    cmp.b 0xc(a1),d0
    beq.w done
    move.b d0,0xc(a1)
    not.b pair.l
    beq.s pair_b
    move.w #0x200,d4            /* slot 16 */
    lea peel_a.l,a0
    bra.s peel
pair_b:
    move.w #0x220,d4            /* slot 17 */
    lea peel_b.l,a0
peel:
    bsr.s release               /* restart: off (a slot still keyed won't key on */
    clr.w (a0)                  /* again), then set up and key on afresh */
    movea.w (a1),a2
    move.b 0x13(a2),d0          /* kind: table index */
    movea.l #0x7f400,a2         /* block 8 */
chan:                           /* d0 v, d4 slot, a2 block, a0 last v then keyed flag */
    cmp.b (a0)+,d0
    beq.w done
    move.b d0,-1(a0)
    tst.b d0
    beq.s key_off
    move.b d0,0x2(a3)
    tst.b (a0)
    beq.s chan_new
    btst #3,(a5,d4.w)
    beq.s chan_lost
    jmp engine_layer.l          /* update TL and pitch */
chan_lost:
    sf (a0)
chan_new:
    move.l #0x00ff0000,0xc(a5,d4.w)/* silent, no modulation: a sequence may have */
    /* left bits here, and a release still rings */
setup:                          /* set up and key on through engine_layer, then pan */
    jsr engine_layer.l
    movea.l (a2),a4             /* the layer record */
    move.b 0x18(a4),d0          /* its direct level (DISDL) */
    andi.b #0xe0,d0
    or.b d5,d0
    move.b d0,0x16(a5,d4.w)     /* the high byte alone: on slots 16-17 the low */
    rts                         /* one is the CD audio's level and pan */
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

p1:                             /* mailbox, shadow, pan word in the table, first engine */
    .2byte 0x6f00               /* slot, slip slot, brake slot; +12 the last peel-out */
    .2byte 0x6f80               /* count; +14 engine slots (block, keyed) x 5; +24 */
    .2byte 0x780                /* slip (last v, keyed); +26 brake */
    .2byte 0x2c0
    .2byte 0x240
    .2byte 0x260
    .4byte 0
    .4byte 0
    .4byte 0
    .4byte 0
    .4byte 0
p2:
    .2byte 0x6f20
    .2byte 0x6fa0
    .2byte 0x782
    .2byte 0x360
    .2byte 0x280
    .2byte 0x2a0
    .4byte 0
    .4byte 0
    .4byte 0
    .4byte 0
    .4byte 0
shadow:
    .4byte 0
    .4byte 0
    .4byte 0
    .4byte 0
    .4byte 0
    .4byte 0
    .4byte 0
peel_a:                         /* last v, keyed (cleared as a word) */
    .byte 0
    .byte 0
peel_b:
    .byte 0
    .byte 0
ready:
    .byte 0
pair:
    .byte 0
plan:                           /* per engine slot: block below step, block from it, step */
    .byte 0
    .byte 0
    .byte 0xff
    .byte 1
    .byte 1
    .byte 0xff
    .byte 2
    .byte 2
    .byte 0xff
    .byte 4
    .byte 3
    .byte 18
    .byte 5
    .byte 5
    .byte 0xff
