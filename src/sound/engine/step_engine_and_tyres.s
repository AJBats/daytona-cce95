/* step_engine_and_tyres: ours
 * Player 1's engine, and then the code our race sound files have in tone bank 0 (sound memory B000), if its tag is
 * there: DUSA plays the tyres (src/sound/bank0/tyres.s), DUS2 both players' engines and tyres, and CCE's two
 * engines are left out (src/sound/bank0/two_player.s). tools/engine_convert.py puts them in. */
    .global step_engine_and_tyres
step_engine_and_tyres:
    /* == Ultimate: tyre sounds == */
    cmpi.l #0x44555332, 0xb1c0.l
    beq.s .L_two_players
    bsr.w step_engine
    cmpi.l #0x44555341, 0xb1c0.l
    bne.s .L_no_tyres
    jmp 0xb1c4.l
.L_two_players:
    addq.l #0x4, a7             /* back to step_engines' caller: player 2's engine is in there too */
    jmp 0xb1c4.l
.L_no_tyres:
    rts
