/* say_letter: not CCE's. Speaks the letter about to be taken, front_letter, as DUSA does: song 0-25 of sequence
 * bank 0 of LETTERS.SND (docs/spoken_initials.md), in place of CCE's chime. The full stop has no recording and keeps
 * the chime. r11: main_play_sound. Control 5: this program's other sounds play on 1, 3 and 4. */
say_letter:
    mov.l .L_front_letter_say_letter, r1
    mov #0x1A, r2
    mov.b @r1, r6
    extu.b r6, r6
    cmp/hs r2, r6
    bt .L_chime
    mov.l .L_sound_on_say_letter, r1
    mov.b @r1, r2
    tst r2, r2
    bt .L_say_nothing
    mov.l .L_start_song_say_letter, r3
    mov #0x0, r5
    jmp @r3
    mov #0x5, r4
.L_chime:
    mov #0x3, r6
    mov #0x1, r5
    jmp @r11
    mov #0x0, r4
.L_say_nothing:
    rts
    nop
    .balign 4
.L_front_letter_say_letter:
    .4byte front_letter
.L_sound_on_say_letter:
    .4byte main_sound_on
.L_start_song_say_letter:
    .4byte main_start_song
