# The spoken initials

In the first Daytona USA on the Saturn (DUSA) a voice says each letter as it is taken in the name entry. So it does in Ultimate.
The rest of the name entry's sounds are CCE's as they were, its opening line too ("Now list your name with the other
champions"), which DUSA has in the same words. The full stop has no recording, and taking a letter back says nothing.

- `tools/letters_convert.py` makes `DAYTONA/LETTERS.SND` from the player's own discs: the letters from DUSA's NAMD.BIN (keys 3 to
  28, 8-bit at 11, 15.6 or 22 kHz), the rest from CCE's SELECT.SND.
- **Where the room is from.** CCE's name entry has the menus' sounds, SELECT.SND, sound set 2. Over half of that is the menus'
  music (sequence bank 0 and tone bank 0), and the name entry plays its music from the CD. LETTERS.SND, sound set 8, has the
  letters there, and without one long sound that only the menus play. Everything the name entry plays is as it was.
- The name entry loads it in SELECT.SND's place, so nothing loads that did not before (`next_program`, `load_sounds`,
  `sound_area_map_8` in src/main). The menus load SELECT.SND themselves.
- `src/name/name/say_letter.s` starts the letter's song, 0-25, on the driver's control 5, so a letter cuts off the one before.
- **How loud:** as loud as CCE's opening line, by the loud half of the recordings.

To leave it out: revert its commit, nothing else depends on it.
