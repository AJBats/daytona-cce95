/* play_sound: CCE's 0600795A-060079E7
 * Plays sound r6 of bank r5; r4 is added to the control where the table gives a low one. Skips a
 * coach line while one speaks. Nothing when sound_on is 0. */
    .global play_sound
play_sound:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r5, r13
    mov.l .L_sound_on_060079DC, r2
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.b @r2, r3
    tst r3, r3
    bt/s .L_060079C8
    mov r6, r12
    extu.b r13, r6
    mov.l .L_song_controls_by_bank_060079E0, r3
    extu.b r12, r7
    mov.l .L_sound_set_060079E4, r2
    shll2 r6
    mov.b @r2, r5
    add r3, r6
    extu.b r5, r0
    cmp/eq #0x2, r0
    bt/s .L_0600798A
    mov r0, r5
    mov r5, r0
    cmp/eq #0x8, r0  /* the name entry's, with set 2's controls */
    bt .L_0600798A
    cmp/eq #0x7, r0
    bf .L_0600798E
.L_0600798A:
    bra .L_06007990
    mov.l @(8, r6), r14
.L_0600798E:
    mov.l @r6, r14
.L_06007990:
    add r7, r14
    mov #0x6, r2
    mov.b @r14, r14
    extu.b r14, r3
    cmp/ge r2, r3
    bt .L_060079AE
    lds.l @r15+, pr
    add r4, r14
    mov r12, r6
    mov r13, r5
    mov.l @r15+, r12
    mov r14, r4
    mov.l @r15+, r13
    bra start_song
    mov.l @r15+, r14
.L_060079AE:
    bsr coach_speaking
    nop
    extu.b r0, r0
    tst r0, r0
    bf .L_060079C8
    lds.l @r15+, pr
    mov r12, r6
    mov.l @r15+, r12
    mov r13, r5
    mov.l @r15+, r13
    mov r14, r4
    bra start_song
    mov.l @r15+, r14
.L_060079C8:
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_060079D2:
    .2byte 0x0080
    .balign 4
.L_pool_060079D4:
    .4byte SOUND_WAITING
.L_sound_value_groups_060079D8:
    .4byte sound_value_groups
.L_sound_on_060079DC:
    .4byte sound_on
.L_song_controls_by_bank_060079E0:
    .4byte song_controls_by_bank
.L_sound_set_060079E4:
    .4byte sound_set
