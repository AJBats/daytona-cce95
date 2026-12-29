# The spoken initials

In the first Daytona USA on the Saturn (DUSA) a voice says each letter as it is taken in the name entry. So it does in Ultimate,
and the opening line ("Now list your name with the other champions") is DUSA's too: CCE has the same words in another take.

- `tools/letters_convert.py` makes `DAYTONA/LETTERS.SND` from the player's own discs: the opening line and the letters from
  DUSA's NAMD.BIN (keys 0 and 3 to 28, 8-bit), the rest from CCE's SELECT.SND.
- **Where the room is from.** CCE's name entry has the menus' sounds, SELECT.SND, sound set 2. Over half of that is the menus'
  music (sequence bank 0 and tone bank 0), and the name entry plays its music from the CD. LETTERS.SND, sound set 8, has the
  letters there, and is without a long sound that only the menus play and CCE's opening line.
- The name entry loads it in SELECT.SND's place, so nothing loads that did not before (`next_program`, `load_sounds`,
  `sound_area_map_8` in src/main). The menus load SELECT.SND themselves.
- `src/name/name/say_letter.s` starts the letter's song, 0-25, on the driver's control 5, so a letter cuts off the one before.
- CCE's chime for a letter taken was louder than the voice, and DUSA has none there: the voice is in its place. The full stop
  has no recording and keeps the chime. Taking a letter back sounds as in CCE.

## As DUSA plays them

Read from the sound chip in DUSA's name entry, and measured in recordings of both games (Mednafen) against the CD track that
plays in both, which is as loud in the two.

| | DUSA | Ultimate |
|---|---|---|
| speed | 16,398 Hz (pitch byte E6) or 23,191 Hz (F0) | 16,387 and 23,191 Hz |
| the voice against its recording | x 25.0 to 26.7 | x 24.5 to 25.1 |
| said again | 0.29 s later, 13 level steps (4.9 dB) softer | 0.286 s, 4.9 dB softer |
| reverb | its effect program's input 1, 18 dB under the voice | the same program, 18 dB under |
| loudness of A and B, echo included | 913, 846 | 877, 806 |

A key's pitch byte in NAMD.BIN has a fine tuning beside it; without it the letters are 5% slow. The reverb's wait is 10 ms where
DUSA's is 20, since CCE's effects have half the memory. DUSA also puts the CD's music through its effects; Ultimate doesn't.

To leave it all out: revert the commits that changed `tools/letters_convert.py`, nothing else depends on them.
