/* FUN_06033B62  0x06033B62-0x06033BD5  (generated naked asm shim) */

/* Ultimate, hoods (from DaytonaDecompV2 patches/hoods.s):
 * The in-car view's hood of a car on DUSA's body is ours, in its '95
 * livery or DUSA's own, in the paint of the gearbox it races with
 * (docs/hoods.md). Assembled into patches/hoods.patch by tools/mkpatch.py.
 *
 * The race load (06028DD6) loads the hood picture by car (060540B6 + 6 x
 * player, from 0): with one player through 06033B62 (r4 = car; the player
 * racing is 002FC21C), with two through 06033BD6 for each (r4 = player,
 * r5 = car). Both were switches over CCE's nine names, HORNET.BIN ...
 * OLD_DAYT.BIN and HORNET2P.BIN ... OLD_DAY2.BIN, into the file loads: one
 * player's 06007D94 (the file to 0x220000, then each part to its address),
 * two players' 06033CBE (the same into each player's half of VRAM and the
 * colours, 128 added to player 2's). They are now one routine at the same
 * entries. A car on DUSA's body (patches/car_choice.s's is_dusa) whose
 * entry in OURS is its digit loads HOOD<digit><A|M><1|2>P.BIN
 * (tools/hoods.py), by the gearbox (060540B8 + 6 x player, 0 automatic)
 * and the player count; any other car loads CCE's file, named from the
 * tables of the names' places after 0604F588. No car past the secret car
 * loads one, as before.
 *
 * The switches' code, 06033B62-06033C2F, and their name literals after the
 * pool the functions before them share, 06033C5C-06033C93, hold it; the
 * name is written in place in NAME, in work RAM like the rest of RACE.BIN.
 */

int FUN_06033B62(void) asm {
        /* == Ultimate: hoods == */
    hoods_hood_1p:  /* r4 = the car */
        mov.l .L_pool_hoods_racer_at, r5
        mov r4, r7
        mov.b @r5, r5  /* the player racing */
        mov #0, r6
    hoods_hood:  /* r5 = player, r6 = 1 with two players, r7 = car */
        extu.b r7, r7
        mov #8, r0
        cmp/hi r0, r7
        bt hoods_hood_none  /* past the secret car: none, as CCE */
        sts.l pr, @-r15
        mov.l r8, @-r15
        mov.l r9, @-r15
        mov.l r10, @-r15
        mov r5, r8  /* the player */
        mov r6, r9  /* two players */
        mov r7, r10  /* the car */
        mov.l .L_pool_hoods_is_dusa_at, r0
        jsr @r0
        mov r5, r1
        bf hoods_hood_cce
        mova .L_wpool_hoods_ours, r0
        mov.b @(r0, r10), r0
        tst r0, r0
        bt hoods_hood_cce
        mov.l .L_pool_hoods_name_at, r4
        mov.b r0, @(4, r4)  /* the car's digit */
        mov r8, r0
        shll r0
        add r8, r0
        shll r0  /* player x 6 */
        mov.l .L_pool_hoods_gears_at, r1
        mov.b @(r0, r1), r0
        tst r0, r0
        mov #0x41, r0  /* 'A' */
        bt hoods_hood_gear
        mov #0x4D, r0  /* 'M' */
    hoods_hood_gear:
        mov.b r0, @(5, r4)
        mov r9, r0
        add #0x31, r0  /* '1' or '2' players */
        bra hoods_hood_load
        mov.b r0, @(6, r4)
    hoods_hood_cce:  /* CCE's name: its place, one player's nine then two players' */
        mov r9, r0
        shll2 r0
        shll r0
        add r9, r0
        add r10, r0
        mov r0, r1
        mova .L_wpool_hoods_names, r0
        mov.b @(r0, r1), r4
        extu.b r4, r4
        mov.l .L_pool_hoods_names_at, r1
        bra hoods_hood_load
        add r1, r4
    .L_06033BCA:
        jsr @r14
        nop
    .L_06033BCE:
        lds.l @r15+, pr
        mov.l @r15+, r13
        rts
        mov.l @r15+, r14
}
