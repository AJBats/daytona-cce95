/* FUN_06033BD6  0x06033BD6-0x06033CBD  (generated naked asm shim) */
int FUN_06033BD6(void) asm {
        /* == Ultimate: hoods == */
    hoods_hood_2p:  /* r4 = player, r5 = the car */
        mov r5, r7
        mov r4, r5
        bra hoods_hood
        mov #1, r6
    hoods_hood_load:  /* r4 = the name */
        mov.l .L_pool_hoods_buffer_at, r5
        mov r9, r0
        shll2 r0
        mov r0, r1
        mova .L_pool_hoods_loads, r0
        mov.l @(r0, r1), r0
        jsr @r0
        mov r8, r6  /* the player, for two players' load */
        mov.l @r15+, r10
        mov.l @r15+, r9
        mov.l @r15+, r8
        lds.l @r15+, pr
    hoods_hood_none:
        rts
        nop
        nop  /* align */
    .L_pool_hoods_racer_at:
        .4byte 0x002FC21C  /* the player racing, one player */
    .L_pool_hoods_is_dusa_at:
        .4byte car_choice_is_dusa  /* patches/car_choice.s: T = player r1's car on DUSA's body */
    .L_pool_hoods_gears_at:
        .4byte 0x060540B8  /* each player's gearbox, 6 bytes apart: 0 automatic */
    .L_pool_hoods_name_at:
        .4byte .L_pool_hoods_name
    .L_pool_hoods_names_at:
        .4byte DAT_0604F588  /* CCE's first hood name, BALANCE.BIN */
    .L_pool_hoods_buffer_at:
        .4byte 0x00220000  /* where both loads read the file */
    .L_pool_hoods_loads:
        .4byte 0x06007D94  /* one player's */
        .4byte FUN_06033CBE  /* two players' */
    .L_wpool_hoods_ours:  /* a byte a car from 0: the digit of our hood, or none */
        .2byte 0x3932  /* Hornet (DUSA's car, 9), Gallop */
        .2byte 0x3334  /* Max, Phoenix */
        .2byte 0x3536  /* Oriole, Magic */
        .2byte 0x3738  /* Wolf, Balance */
        .2byte 0x3900  /* the secret car (DUSA's car) */
        mov r14, r5
    .L_06033C28:
        mov.l .L_pool_06033C90, r4
        mov r13, r6
        bra .L_06033CB2
        mov r14, r5
    .L_pool_06033C30:
        .4byte DAT_0604F54E
    .L_pool_06033C34:
        .4byte 0x002F4000
    .L_pool_06033C38:
        .4byte 0x060058B4
    .L_pool_06033C3C:
        .4byte DAT_0604F55A
    .L_pool_06033C40:
        .4byte 0x0605492A
    .L_pool_06033C44:
        .4byte 0x00220000
    .L_pool_06033C48:
        .4byte DAT_0604F568
    .L_pool_06033C4C:
        .4byte DAT_0604F575
    .L_pool_06033C50:
        .4byte 0x06007D94
    .L_pool_06033C54:
        .4byte DAT_0604F57C
    .L_pool_06033C58:
        .4byte 0x0020DF00
    .L_pool_06033C5C:
        /* == Ultimate: hoods == */
    .L_pool_hoods_name:  /* HOOD<digit><A|M><1|2>P.BIN */
        .4byte 0x484F4F44  /* HOOD */
        .4byte 0x34413150  /* 4A1P */
        .4byte 0x2E42494E  /* .BIN */
        .4byte 0x00000000
    .L_wpool_hoods_names:  /* CCE's names' places after 0604F588, by car from 0 */
        .2byte 0x180C  /* one player: HORNET, GALLOP */
        .2byte 0x5448  /* MAX, PHENIX */
        .2byte 0x3C30  /* ORIOLE, MAGIC */
        .2byte 0x2400  /* WOLF, BALANCE */
        .2byte 0x5C8C  /* OLD_DAYT; two players: HORNET2P */
        .2byte 0x7CD4  /* GALLOP2P, MAX2P */
        .2byte 0xC4B4  /* PHENIX2P, ORIOLE2P */
        .2byte 0xA89C  /* MAGIC2P, WOLF2P */
        .2byte 0x6CE0  /* BALANC2P, OLD_DAY2 */
        .2byte 0xF5E4
    .L_pool_06033C80:
        .4byte DAT_0604F5F4
    .L_pool_06033C84:
        .4byte DAT_0604F604
    .L_pool_06033C88:
        .4byte DAT_0604F614
    .L_pool_06033C8C:
        .4byte DAT_0604F624
    .L_pool_06033C90:
        .4byte DAT_0604F630
    .L_06033C94:
        mov.l .L_pool_06033D9C, r4
        mov r13, r6
        bra .L_06033CB2
        mov r14, r5
    .L_06033C9C:
        mov.l .L_pool_06033DA0, r4
        mov r13, r6
        bra .L_06033CB2
        mov r14, r5
    .L_06033CA4:
        mov.l .L_pool_06033DA4, r4
        mov r13, r6
        bra .L_06033CB2
        mov r14, r5
    .L_06033CAC:
        mov.l .L_pool_06033DA8, r4
        mov r13, r6
        mov r14, r5
    .L_06033CB2:
        mov.l @r15+, r13
        bra FUN_06033CBE
        mov.l @r15+, r14
    .L_06033CB8:
        mov.l @r15+, r13
        rts
        mov.l @r15+, r14
}
