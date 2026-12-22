/* FUN_06040280  0x06040280-0x06040417  (generated naked asm shim) */

/* Ultimate, car_choice (from DaytonaDecompV2 patches/car_choice.s):
 * The Hornet races DUSA's car or CCE's own, and a car with a '95 livery
 * races it on DUSA's body or CCE's own car, as chosen with left/right in
 * car select (docs/car_select.md, docs/liveries.md). Assembled into
 * patches/car_choice.patch by tools/mkpatch.py.
 *
 * tools/car_convert.py builds DUSA's body as the secret car 9's files
 * (PLCAR09, PLCAR29 in two-player) with the Gallop's paint, and a '95
 * car's paint as a TEX of its own, PLCAR3n (PLCAR5n in two-player) for car
 * n from 1; every car's own PLCARn stays as CCE shipped it. The car load
 * (06040280, r12 = player, r11 = player x 6) names the files by car number
 * from 1 (060402AC: the config byte 060540B6 + 6 x player, plus 1;
 * 0604028C adds 20 in two-player); its literal for 060540B6 now points at
 * car_number, which the load calls in the config byte's read's place and
 * which gives 9 for a car on DUSA's body. So the load, and
 * patches/livery.s after it, see car 9 and load PLCAR09.MDL; the TEX load
 * (0604828C) goes through tex_load, which names a '95 car's own TEX.
 *
 * The choice is 002FC3A9 + player (0 DUSA's body, the default; 1 CCE's
 * car), bytes the boot clears and nothing else uses; car select's code
 * (tools/car_pictures.py) flips it on the cars that have a choice. The
 * attract always has DUSA's car. is_dusa is also called by
 * patches/reflection.s (DUSA's window) at its address, 060334FC.
 *
 * Caves: 060334FC-0603353B, the end of the dead function after
 * patches/near_clip.s, and 0603CC34-0603CC63, the end of the unreferenced
 * function after patches/reflection.s, nothing reads either; 0603C734-
 * 0603C77B, after patches/sector_fallback.s in the unreferenced function at
 * 0603C6A0.
 */

/* Ultimate, livery (from DaytonaDecompV2 patches/livery.s):
 * Each car on DUSA's body has its livery follow the transmission, as in
 * DUSA: the Gallop automatic red/blue and manual yellow/red, a '95 car its
 * two versions (docs/liveries.md). Assembled into patches/livery.patch by
 * tools/mkpatch.py.
 *
 * The two liveries share the pixels and differ in 16-colour tables 2-14;
 * tools/car_convert.py puts the automatic set there and the manual set in
 * tables 16-28 of the car's TEX. After a player car's load relocates its
 * texture table (call at 0604030E, r6 = the TEX tables in VRAM, r11 = car
 * number from 1, r12 = player), this copies the manual set over tables
 * 2-14 when that player's transmission is manual (config byte 060540B8 +
 * 6 x player, 0 = automatic, as car +0x174), before the race and its
 * rolling start. Only for car 9's files, DUSA's body, which the load also
 * takes for a car with DUSA's body chosen (patches/car_choice.s): every
 * other car's tables are its own colours. Two-player split loads the
 * low-detail cars PLCAR21+ instead (0604028C adds 20); PLCAR29 and the
 * '95 cars' PLCAR5n have the same tables, so both players get their
 * transmission's livery.
 * Cave: after the render setup of patches/camera.s in the unreferenced
 * function at 0603C994.
 */

int FUN_06040280(void) asm {
        mov.l r14, @-r15
        mov r4, r2
        mov.l .L_pool_0604037C, r0
        mov r4, r14
        mov.l .L_pool_06040378, r3
        shll2 r2
        mov.l r13, @-r15
        shll2 r14
        mov.l r12, @-r15
        mov #0xA, r13
        mov.l r11, @-r15
        mov r4, r12
        mov.l r10, @-r15
        shll2 r14
        mov.l r9, @-r15
        mov r4, r11
        mov.l r8, @-r15
        shll r14
        sts.l pr, @-r15
        shll r11
        add r2, r11
        exts.b r11, r11
        /* == Ultimate: car_choice == */
        jsr @r0  /* was mov.b @(r0,r11),r11 */
        nop  /* was add #1,r11 */
        mov r11, r4
        cmp/ge r13, r4
        bt/s .L_060402C2
        add r3, r14
        mov.l .L_pool_06040380, r2
        mov.b @r2, r0
        cmp/eq #0x2, r0
        bf .L_060402C2
        add #0x14, r4
    .L_060402C2:
        mov r4, r1
        mov.l .L_pool_0604038C, r8
        mov.l .L_pool_06040384, r9
        mov.l .L_pool_06040388, r10
        mov.l @r10, r3
        mov.l @r9, r2
        add #0x5, r3
        add #0x5, r2
        jsr @r8
        mov r13, r0
        add #0x30, r0
        mov.l .L_pool_06040390, r8
        mov r4, r1
        mov.b r0, @r2
        mov.b r0, @r3
        mov.l @r10, r3
        add #0x6, r3
        mov.l @r9, r2
        add #0x6, r2
        jsr @r8
        mov r13, r0
        mov.l .L_pool_06040394, r5
        add #0x30, r0
        mov.b r0, @r2
        mov.b r0, @r3
        mov.l .L_pool_06040398, r3
        jsr @r3
        mov.l @r10, r4
        mov.l .L_pool_06040394, r5
        mov.l .L_pool_0604039C, r2
        jsr @r2
        mov.l @r9, r4
        mov.l .L_pool_060403A0, r3
        mov.l .L_pool_060403A4, r2
        mov.l @r3, r6
        mov.l @r2, r5
        mov.l .L_pool_060403A8, r1
        mov.l .L_pool_060403AC, r3
        jsr @r3
        mov.l @r1, r4
        cmp/ge r13, r11
        bt .L_060403D8
        shll2 r12
        mov.l .L_pool_060403B4, r0
        mov.l .L_pool_060403B0, r3
        mov.w .L_wpool_06040372, r2
        mov.l @r3, r4
        mov.l .L_pool_060403B8, r1
        mov.l r4, @(r0, r12)
        mov.w r2, @r4
        mov.l @r1, r0
        mov.l .L_pool_060403BC, r2
        mov.w @(2, r0), r0
        mov.l .L_pool_060403C0, r1
        mov.w r0, @(2, r4)
        mov.w @r2, r0
        mov.w r0, @(4, r4)
        mov.w .L_wpool_06040374, r0
        mov.w r0, @(6, r4)
        mov.l @r1, r0
        mov.l r0, @r14
        mov.l .L_pool_060403C4, r2
        add #0x4, r14
        mov.l .L_pool_060403C8, r1
        mov.l @r2, r0
        mov.l .L_pool_060403CC, r2
        mov.l r0, @r14
        mov.l @r1, r0
        add #0x4, r14
        mov.l r0, @r14
        add #0x4, r14
        mov.l @r2, r0
        mov.l r0, @r14
        add #0x4, r14
        mov.l .L_pool_060403D0, r4
        mov.l @r4, r0
        mov.l r0, @r14
        mov.l @r4, r0
        add #0x4, r14
        mov.l r0, @r14
        add #0x4, r14
        mov.l @r4, r0
        mov.l r0, @r14
        mov.l .L_pool_060403D4, r0
        add #0x4, r14
        mov.l @r0, r3
        bra .L_06040406
        mov.l r3, @r14
    .L_wpool_06040372:
        .2byte 0x1488
    .L_wpool_06040374:
        .2byte 0x0420
    .L_wpool_06040376:
        .2byte 0xFFFF
    .L_pool_06040378:
        .4byte 0x06056578
    .L_pool_0604037C:
        /* == Ultimate: car_choice == */
        .4byte car_choice_car_number  /* was 060540B6, the config's car bytes */
    .L_pool_06040380:
        .4byte 0x002FC233
    .L_pool_06040384:
        .4byte DAT_0604EC50
    .L_pool_06040388:
        .4byte DAT_0604EC4C
    .L_pool_0604038C:
        .4byte 0x06008A5C
    .L_pool_06040390:
        .4byte FUN_0604C88C
    .L_pool_06040394:
        .4byte 0x060565D0
    .L_pool_06040398:
        .4byte FUN_06048278
    .L_pool_0604039C:
        /* == Ultimate: car_choice == */
        .4byte car_choice_tex_load  /* was 0604828C, the TEX load */
    .L_pool_060403A0:
        .4byte 0x060568B4
    .L_pool_060403A4:
        .4byte 0x060568B8
    .L_pool_060403A8:
        .4byte 0x0605666C
    .L_pool_060403AC:
        /* == Ultimate: livery == */
        .4byte livery_livery  /* was 060482F8, the relocation */
    .L_pool_060403B0:
        .4byte 0x06056670
    .L_pool_060403B4:
        .4byte 0x060565BC
    .L_pool_060403B8:
        .4byte 0x060565D4
    .L_pool_060403BC:
        .4byte 0x060565C8
    .L_pool_060403C0:
        .4byte 0x06056680
    .L_pool_060403C4:
        .4byte 0x06056678
    .L_pool_060403C8:
        .4byte 0x0605667C
    .L_pool_060403CC:
        .4byte 0x06056674
    .L_pool_060403D0:
        .4byte 0x06056688
    .L_pool_060403D4:
        .4byte 0x06056684
    .L_060403D8:
        mov.l .L_pool_060404DC, r1
        mov.l @r1, r3
        mov.l .L_pool_060404E0, r0
        mov.l r3, @r14
        mov.l @r0, r3
        add #0x4, r14
        mov.l .L_pool_060404E4, r1
        mov.l r3, @r14
        mov.l @r1, r3
        add #0x4, r14
        mov.l .L_pool_060404E8, r0
        mov.l r3, @r14
        mov.l @r0, r3
        add #0x4, r14
        mov.l .L_pool_060404EC, r1
        mov.l r3, @r14
        mov.l @r1, r3
        add #0x4, r14
        mov.l r3, @r14
        add #0x4, r14
        mov.l .L_pool_060404F0, r3
        mov.l @r3, r2
        mov.l r2, @r14
    .L_06040406:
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
