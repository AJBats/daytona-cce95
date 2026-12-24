/* state_kept: CCE's 4FC8-4FF9
 * Nothing to change: returns without carry. */
    .global state_kept
state_kept:
    or.w d0, d0
    rts
    .global state_refused
state_refused:
    ori.b #0x1, ccr
    rts
    .global state_table
state_table:
    .2byte start_song_stopped
    .2byte start_song
    .2byte start_song
    .2byte start_song
    .2byte start_song
    .2byte state_kept
    .2byte stop_song
    .2byte stop_song
    .2byte stop_song
    .2byte stop_song
    .2byte state_kept
    .2byte pause_playing
    .2byte pause_fading
    .2byte state_kept
    .2byte state_kept
    .2byte state_kept
    .2byte state_kept
    .2byte state_kept
    .2byte continue_playing
    .2byte continue_fading
