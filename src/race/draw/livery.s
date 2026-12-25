/* livery: ours, not in CCE
 * A manual car on DUSA's body takes the second set of palettes: its livery follows the transmission. */

    .balign 4
    /* == Ultimate: livery == */
livery_livery:
    sts.l pr, @-r15
    mov.l .L_pool_livery_relocate_at, r0
    jsr @r0
    mov.l r6, @-r15
    mov.l @r15+, r6  /* tables */
    mov r11, r0
    cmp/eq #9, r0  /* DUSA's body (of 1-11) */
    bf livery_livery_done
    mov r12, r0
    shll r0
    add r12, r0
    shll r0  /* player x 6 */
    mov.l .L_pool_livery_transmission_at, r1
    mov.b @(r0, r1), r0
    tst r0, r0
    bt livery_livery_done  /* automatic: the tables as loaded */
    mov #2, r1
    shll8 r1
    add r6, r1  /* table 16, the manual set */
    add #64, r6  /* table 2 */
    mov #104, r2  /* 13 tables of 32 bytes */
livery_copy:
    mov.l @r1+, r0
    mov.l r0, @r6
    dt r2
    bf/s livery_copy
    add #4, r6
livery_livery_done:
    lds.l @r15+, pr
    rts
    nop
    nop  /* align */
    .balign 4
.L_pool_livery_relocate_at:
    .4byte move_texture_list
.L_pool_livery_transmission_at:
    .4byte PLAYER_CONFIG_GEARBOX
    .balign 4
