/* unused_song_error_84: CCE's 5446-5457
 * Notes error 84 for a sequence. Nothing leads to it. */
    .global unused_song_error_84
unused_song_error_84:
    move.b #0x84, 0x3(a6)
    bra.w song_refused
    .global song_refused
song_refused:
    bsr.w report_error
    bra.w state_refused
