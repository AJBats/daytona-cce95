# The link cable, on two emulators

Link Battle can be played on this PC between two Mednafens. It was, on 2026-12-25, from the menu through a race on Three
Seven Speedway to the result and back to the menu.

## How to

- **The emulator** is `tools/mednafen/mednafen_link.exe` (the fork's branch `link`). Two that are started with the same name
  in `MDFN_LINK` find each other. `MDFN_LINK_LOG=<file>` writes each character that crosses the cable.
- Each needs its own `MEDNAFEN_HOME` and `MEDNAFEN_ALLOWMULTI=1`, and `--automation <folder>` (it has no fast link). Step both
  by the same number of frames at a time.
- Don't pass `-cd.image_memcache 0`: this Mednafen can then crash with C0000374, a heap error of its own.
- In the menu, go to LINK BATTLE on both and press C on one, then on the other. Player 1 chooses the course.

## What to expect of a comparison

**Within one race, zero.** Both consoles have every car in the same place on every tick, with the ghost fix (caa33d1) in:
three races of 1,200 ticks. A difference between them is a fault. Without that fix they drift apart, in every race tried
(OPEN_ISSUES.md, "The two consoles of a link race drifted apart"). Compare tick by tick, not by reading both at the same
frame: the consoles aren't at the same point of a tick then. The flags for sounds and effects (CAR_EVENTS) do differ on
a few ticks.

**Between two runs,** the same disc with the same presses on the same frames gives the same race, tick for tick (two
pairs of runs). If the START presses fall a few frames apart it is another race, so don't compare those.

## When both emulators stop answering

**Seen** when a race's load hung on one console (the sound CPU's crash, OPEN_ISSUES.md): about 10 s later neither
emulator finished its next frame_advance. This is the emulators' link, not the game. Each waits when it is more than about
48 microseconds ahead of the other. Here the two consoles' frames ended one TV line (63.5 microseconds) apart, so one
stood at the end of its frame, paused, and the other waited for it.

**Way out:** give the paused one another frame_advance. The other finishes at once. Stepping both one after the other
can meet this; it isn't the standstill at start-up below, where frames go on.

## Open: it can stand still at start-up

**Seen** on the disc of af8eb72, with two linked emulators, in each of three runs that were looked at. The game stands on
the "Daytona USA is a trademark" screen on both consoles, for good.

**Recipe:** two linked emulators, no cartridge, fresh saves. Run 1500 frames with nothing pressed. Then on both, again and
again: START for 6 frames, nothing for 40. It stands from the count 17Eh of frame_count on.

**It didn't happen**
- on that disc when the first press came at frame 2600 or 2607;
- on that disc in one emulator alone, with the same presses, or first at 1510, or with 31 frames between;
- on the disc without the dead code, in five linked starts, first presses at 1500 (twice), 1507, 1520 and 2600. That
  is no fix: its programs are shorter and load sooner, so the presses fall elsewhere.

**What is known:** the main CPU waits in wait_frame (src/main) for the VBlank-in interrupt, with SR 0, so it would take it.
The BIOS's copy of the interrupt mask (06000348) is FFFFFF7C: VBlank-in and out are allowed. The interrupt's vector leads to
the crash screen's hook, as it should. The crash screen counts its standstill in that same interrupt, so it doesn't show.
Four characters or fewer had crossed the cable.

**What isn't:** who loses the interrupt. It may be the game, by a write to the mask's register that skips the copy, or the
emulator's link. The register itself wasn't read. It was never tried on a Saturn.
