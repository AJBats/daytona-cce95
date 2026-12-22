# The race program's source

`src/race` is the race program (DAYTONA/RACE.BIN) as source: Circuit Edition's, disassembled, with our
changes written into it. `make disc` builds it (`make race` builds it alone, to build/race/race.bin) and
puts it on the disc; nothing of CCE's RACE.BIN is used. The other programs are still CCE's files with
patches/*.patch applied.

- `src/race/race.s` lists the files in the order they go into the program. A file holds a function or
  a block of data, named for the address it had in CCE.
- Everything is plain SH-2 assembly for the GNU assembler. race.s includes the other files, so they
  assemble as one and share their labels. Addresses inside the program are labels, so code can grow,
  shrink and move.
- A table of 16-bit jump offsets counts from the `.L_base_` label after the jump that uses it.
- `== Ultimate: <change> ==` marks where one of our changes starts; code after it up to the function's
  end can be CCE's again. The change's notes are at the top of the first file it is in, and its labels
  start with its name (`reflection_reflect_tick`).

The disassembly comes from saturn-daytona-cce-re, which stays the reference for the game's other
programs. The first build from source was the same, byte for byte, as the patched RACE.BIN before it
(SHA-1 c3647619c06915914f847f4e2285cd0a2d9cbc16).

## Limits

- **06028000-0602980F stays put.** The main program enters it by address.
- **The program can't grow past 06051608.** CCE's variables start there, and the source still names
  them by number. CCE's dead code and the caves our patches lived in are still there: room for about
  4 KB.
- **060353EA's branch to `steering_choice_gains_hook`** is 4 bytes from its limit. The assembler stops
  with an error if they move further apart.
- **Labels that code outside the program uses have to stay:** tools/race_syms.py lists them.
- **Patches to RACE.BIN still work, by address,** on top of the build: MUSIC=original, STAFF_ROLL and
  AUTOTEST use them. They stop the build if what they expect has moved.
- Tools that watch or poke a running race (ghost_trace.py, hotpatch.py, attract_vis.py) use fixed
  addresses.

## Checking

- `tools/check_moves.py` pads functions apart in eight ways and checks every live instruction and
  pointer. With `--fit` its builds can boot: `make disc RACE=build/moves/fit0.bin` makes
  build/disc_race with every function past 0602980F at a new address.
- `tools/race_compare.py` plays two discs in Mednafen and compares the races tick for tick.

tools/cave_check.py checks the patched programs, not this one.

## Where each patch went

Elsewhere in docs/, src/ and tools/, `patches/<change>.s` or `.patch` for one of these means the change
in src/race. The old files are in git before the commit that removed them.

| Change | Files in src/race/asm |
|---|---|
| ai_split | FUN_06028000, FUN_0603E340, FUN_0603E394, FUN_0603E60C |
| attract | FUN_06028000, FUN_06028DCA, FUN_060291E0, FUN_0603C796, FUN_0603C96C, FUN_0603CD32, FUN_0603E340, FUN_0603E394, FUN_0603E4A4 |
| attract_choice | FUN_060291E0 |
| bgm_tables | FUN_06030BA4, FUN_06030E44, FUN_06031848, FUN_060322A0, FUN_0603C994 |
| brake_pedal | FUN_0603704A, FUN_0604D580, FUN_0604D6B8 |
| bucket_scan | FUN_0603E60C, FUN_06047748, FUN_06047866 |
| camera | FUN_06028000, FUN_06030090, FUN_0603043A, FUN_060308C0, FUN_06034D32, FUN_06035EE8, FUN_06037E28, FUN_0603C338, FUN_0603C796, FUN_0603C994, FUN_06045368, FUN_060453B8, FUN_060455E2, FUN_060479D6 |
| car_choice | FUN_0603344E, FUN_0603C6A0, FUN_0603C994, FUN_06040280 |
| car_contact | FUN_06035904, FUN_06035EE8, FUN_0603A784, FUN_0603AB66, FUN_0603AF00 |
| car_job | FUN_06029A78, FUN_0603E4A4, FUN_0603E60C |
| car_rescale | FUN_0604CF44 |
| car_traits | FUN_06035B30, FUN_06035EE8, FUN_06035F48 |
| course_list | FUN_06029A78, FUN_0602A118, FUN_0603E3E8, FUN_06043C20 |
| course_split | FUN_0602A2FC |
| crash_inputs | FUN_06037E28 |
| edit_keys | FUN_0602FB94, FUN_06034F3C, FUN_0603631C |
| endurance | FUN_060291E0, FUN_0603C994 |
| gearbox | FUN_06039952, FUN_0604D83C, FUN_0604D94C |
| grid_pedals | FUN_06036EB4, FUN_06036F40, FUN_060374F2, FUN_06037592 |
| grip_filter | FUN_060354A0, FUN_06035624, FUN_06036FDE |
| grip_recovery | FUN_06035750 |
| ground_pitch | FUN_060386D8, FUN_06038A82, FUN_0603C304 |
| high_speed_grip_loss | FUN_06035F48 |
| hoods | FUN_06033B62, FUN_06033BD6 |
| hornet_rear_stiffness | FUN_0604CF44 |
| hornet_yaw_gain | FUN_0604CF44 |
| kmh_cap | FUN_0604D6B8 |
| lateral_force_filter | FUN_06035C98 |
| line_direction | FUN_06046E0E, FUN_06047588 |
| livery | FUN_0603C994, FUN_06040280 |
| music_tracks | FUN_060291E0 |
| near_clip | FUN_0603344E, FUN_060463E4 |
| reflection | FUN_06028000, FUN_0603C46C, FUN_0603C796, FUN_0603C994, FUN_0603E60C |
| road_direction | FUN_06036BB8, FUN_0603C338, FUN_0603C46C |
| rotation_atan | FUN_06032918, FUN_06035F48 |
| rotation_clamp | FUN_06035F48, FUN_0603C46C |
| sector_fallback | FUN_06029E90, FUN_0603C6A0 |
| slide_rate | FUN_06035F48 |
| slip_limit | FUN_06035F48 |
| slipstream | FUN_0604DC40, FUN_0604DEEC |
| spin_rates | FUN_06039DCC, FUN_0604D6B8, FUN_0604D780 |
| start_signal | FUN_0602F036, FUN_0602F054, FUN_0602F072, FUN_06030DEE, FUN_060431C6, FUN_060431F8 |
| steer_deadzone | FUN_0604D580 |
| steer_hold | FUN_06032918, FUN_06036DA6, FUN_0603C46C |
| steering | FUN_060370A0 |
| steering_choice | FUN_060352E8, FUN_0603631C, FUN_06036DA6, FUN_06036EB4 |
| stick | FUN_06037364 |
| straightening | FUN_06035C98 |
| surfaces | FUN_06030D20, FUN_06035624, FUN_06036BB8, FUN_060405F8, FUN_0604DC40 |
| throttle | FUN_06032918 |
| title | FUN_06028DCA, FUN_0602F564, FUN_0602F7C0, FUN_06031DFA |
| trigger_pedals | FUN_0603631C, FUN_0603740E, FUN_06037442 |
| tyre_sound | FUN_06030AFA, FUN_06030BA4, FUN_06039014 |
| vdp1x | FUN_06028DCA, FUN_06036FDE, FUN_0603E3E8, FUN_06045A2C, FUN_06045A7E, FUN_06045B74 |
| wall | FUN_06036790, FUN_06037654, FUN_06037BF8, FUN_06037D74, DAT_0604E114 |
| wheel | FUN_060352E8, FUN_06035F48, FUN_0603631C, FUN_06037200, FUN_0604D380, FUN_0604D780 |
| wheel_filter | FUN_06032918, FUN_0604D780 |
| wheelspin | FUN_06035B30, FUN_06035C58 |
| wheelspin_thresholds | FUN_0604CF44 |
