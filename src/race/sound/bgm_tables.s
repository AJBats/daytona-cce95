/* bgm_tables: ours, not in CCE
 * The race's music by BGM choice. */

/* Ultimate, bgm_tables:
 * The race's music by BGM choice, 13 choices (docs/music.md).
 *
 * The BGM choice (Options > Sound, a byte per course at 002FC3A2) indexes
 * five tables of RACE.BIN: the song (06030B7C, from 0604F3BC), the goal
 * jingle (06030BA4, 0604F3C5) and the ending (06030C24, 0604F3CE), CD track
 * numbers, a 0 taking the course's own entry (the Medley's); a word each for
 * the goal (060318B4, 0604F49C) and for the ending scene's length in ticks
 * (06032278, 0604F4B6). They held CCE's 9 choices, packed tight. Now 13, in
 * the cave after patches/camera.s's replay selectors:
 *   0-5   CCE's: the three remixes, The Noisy Roars of Wilderness, Pounding
 *         Pavement (remix), the Medley (as before, so a beta save's CCE
 *         choices stay theirs)
 *   6-8   The King of Speed, Let's Go Away, Sky High in the version the
 *         disc carries (tracks 23-25, goals 26-28, endings 29-31): '95's,
 *         or CCE's arcade originals when the disc is built with MUSIC=original
 *         (the builder's choice, docs/options.md)
 *   9-11  the same: beta 2's choices of CCE's originals, kept so its saves
 *         play the disc's version
 *   12    Pounding Pavement '95 (22, goal 19, ending 34)
 * The goal word is the originals' 150 for all of them. The ending scene
 * runs about 30 ticks a second of its song: DUSA's endings run 33.4, 37.1,
 * 36.3 and 36.3 s; CCE's originals' 33 s take CCE's 990, which
 * patches/options/music_original.patch puts in 6-11.
 * Cave: the unreferenced function at 0603C994, after the replay selectors.
 */

    .balign 4
    /* == Ultimate: bgm_tables == */
bgm_tables_bgm_songs:
    .byte 0x02, 0x03, 0x04, 0x05, 0x06, 0x07
    .byte 0x17, 0x18, 0x19
    .byte 0x17, 0x18, 0x19
    .byte 0x16
bgm_tables_bgm_goals:
    .byte 0x08, 0x09, 0x0A, 0x0B, 0x0C, 0x00
    .byte 0x1A, 0x1B, 0x1C
    .byte 0x1A, 0x1B, 0x1C
    .byte 0x13
bgm_tables_bgm_endings:
    .byte 0x0D, 0x0E, 0x0F, 0x10, 0x11, 0x00
    .byte 0x1D, 0x1E, 0x1F
    .byte 0x1D, 0x1E, 0x1F
    .byte 0x22
    .byte 0x00
.L_wpool_bgm_tables_bgm_goal_words:
    .2byte 0x0078
    .2byte 0x0096
    .2byte 0x0078
    .2byte 0x00D2
    .2byte 0x00B4
    .2byte 0x0078
    .2byte 0x0096
    .2byte 0x0096
    .2byte 0x0096
    .2byte 0x0096
    .2byte 0x0096
    .2byte 0x0096
    .2byte 0x0096
.L_wpool_bgm_tables_bgm_ending_ticks:
    .2byte 0x0474
    .2byte 0x03DE
    .2byte 0x03DE
    .2byte 0x03FC
    .2byte 0x03C0
    .2byte 0x04B0
    .2byte 0x03E8  /* Rolling Start */
    .2byte 0x0456  /* The Dream of Daytona */
    .2byte 0x0442  /* Can You Fly? */
    .2byte 0x03E8
    .2byte 0x0456
    .2byte 0x0442
    .2byte 0x0442  /* Pounding Pavement (reprise) */
    .balign 4
