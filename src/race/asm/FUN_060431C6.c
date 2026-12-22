/* FUN_060431C6  0x060431C6-0x060431F7  (generated naked asm shim) */

/* Ultimate, start_signal (from DaytonaDecompV2 patches/start_signal.s):
 * The start signal (the lights and the countdown board) clear of the car,
 * where DUSA's are. Assembled into patches/start_signal.patch by
 * tools/mkpatch.py.
 *
 * At a standing start CCE hangs three lights in front of the camera and
 * shows the count on a dot-matrix board under them. DUSA's camera (patches/
 * camera.s: lens 160 for CCE's 224, the projection centre 23 lines lower)
 * put both on the car's roof in 1P: the lights behind it, the board, on the
 * HUD layer, over it. DUSA hangs its lights above the car and its board
 * beside the road on the left. Two-player keeps CCE's camera and both.
 *
 * Lights: 060431C6 starts a player's lights at 060515F4's (0, 4, 17) in
 * camera space (units), with the count at 225; 06043216 lowers them 0.05
 * and brings them 1/6 closer a tick until 165, to (0, 1, 7), and 06043384
 * draws them there. 1P now starts them 1.5 higher, so they stop at
 * (0, 2.5, 7): 57 lines above the projection centre, where CCE (1 x 224 /
 * 7 lines above its centre, 32 lines higher) and DUSA show them.
 *
 * Board: 0602EFE4 draws it, 5 x 5 cells of NBG2 (priority 6, above every
 * sprite): 1P at the literal 0602F108 (cells 19-23, rows 12-16), 2P at row
 * 6 + 14 x player from the literal 0602F10C (cell 19). Its task kept the
 * row at +18 for the clear (0602F092: row x 128 + 0602F10C's base); it now
 * keeps the byte offset from that base, so the clear needs no shifts and
 * 1P's board can go elsewhere: cells 8-12, rows 8-12 (64-104 on screen,
 * both ways), left of the lights, where DUSA's board shows on its grid.
 *
 * Cave: 06030DEE-06030E31, a function nothing branches to or points at,
 * dead in DaytonaCCEReverse's sweeps and never run in the CDLs.
 */

int FUN_060431C6(void) asm {
        mov #0x38, r3
        mov.l .L_pool_060432B4, r2
        mov #0x0, r0
        sts.l macl, @-r15
        muls.w r3, r4
        /* == Ultimate: start_signal == */
        mov.l .L_pool_start_signal_lights_go, r3
        sts macl, r4
        jmp @r3
        exts.b r4, r4  /* r4: the player x 56, r2: 06054044 */
        add r2, r4
        mov.l r1, @(4, r4)
        mov.l @(4, r3), r1
        mov.l r1, @(8, r4)
        mov.l @(8, r3), r1
        mov.l r1, @(12, r4)
        mov.w .L_wpool_060432A8, r2
        mov #0x34, r1
        add r4, r1
        mov.w r0, @r1
        mov.w .L_wpool_060432A6, r1
        mov #0x36, r0
        mov.w r1, @(r0, r4)
        mov.w r2, @r4
        rts
        lds.l @r15+, macl
}
