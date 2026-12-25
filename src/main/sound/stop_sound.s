/* stop_sound: CCE's 060079E8-06007A07
 * Stops the sound that play_sound started with the same r4, r5, r6. */
    .global stop_sound
stop_sound:
    mov.l r14, @-r15
    extu.b r5, r0
    mov.l .L_song_controls_by_bank_06007AD8, r1
    mov #0x6, r2
    shll2 r0
    extu.b r6, r14
    mov.l @(r0, r1), r3
    add r3, r14
    mov.b @r14, r14
    extu.b r14, r3
    cmp/ge r2, r3
    bt .L_06007A02
    add r4, r14
.L_06007A02:
    mov r14, r4
    bra stop_song
    mov.l @r15+, r14
