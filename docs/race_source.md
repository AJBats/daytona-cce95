# The race program's source

`src/race` is the race program (DAYTONA/RACE.BIN) as source: Circuit Edition's, disassembled, with our
changes written into it. `make disc` builds it (`make race` builds it alone, to build/race/race.bin) and
puts it on the disc; nothing of CCE's RACE.BIN is used. The menu and the main program are
built the same way (docs/menu_source.md, docs/main_source.md). The other programs are still CCE's files with patches/*.patch applied.

- `src/race/race.s` lists the files in the order they go into the program. A file holds a function or
  a block of data.
- A file is named and filed by subject: `src/race/car/slide_step.s`. The few nobody has worked out are
  in `src/race/asm`, named for the address they had in CCE (FUN_ code, DAT_ data).
- `src/race/ram.s` has the variables, and `src/race/names.s` the names of the fields of a car, a camera and a key config.
- Everything but `ai/arcade_ai.c` is plain SH-2 assembly for the GNU assembler. race.s includes the other files, so they
  assemble as one and share their labels. tools/build_race.py compiles the C to assembly first (build/race/arcade_ai.s), and race.s
  includes that too. Addresses inside the program are labels, so code can grow,
  shrink and move.
- A table of 16-bit jump offsets counts from the `.L_base_` label after the jump that uses it.
- `== Ultimate: <change> ==` marks where one of our changes starts; code after it up to the function's
  end can be CCE's again. The change's notes are at the top of the first file it is in, and its labels
  start with its name (`reflection_reflect_tick`). A bare change's name in a note, such as "(steering_choice)",
  means that change; the table below says where it is.
- Our code has files of its own or is written where it runs. There are no code caves in this program: a
  function that needs room takes it, and what follows moves.
- The notes on our changes give CCE's addresses, for looking a place up in CCE's own program. In ours, code
  has moved: the build's `build/race/race.elf` has the addresses.

The disassembly comes from saturn-daytona-cce-re, which stays the reference for the game's other
programs. The first build from source was the same, byte for byte, as the patched RACE.BIN before it
(SHA-1 c3647619c06915914f847f4e2285cd0a2d9cbc16).

## Names

A name says what the code does, read from the code itself. Nothing was taken from older notes. For
what our changes touch, a second reader who saw only the bare code agreed or the two were settled
from the assembly, and the driving model's names were tested against the running game. For the rest
a second reader read 74 picked at random: no name was wrong, two descriptions were and are corrected,
and two names became guesses. The
first line of a named file has the address CCE had it at, and the lines after it say what it does.

- A file or a line of names.s that says "guess" has a name that fits but isn't proven. No name at all
  (FUN_, DAT_, a bare number) means nobody has worked it out. Leave it so until someone has.
- A name that starts with `unused_` is code nothing in the race program calls, or only such code does. What is left of it is kept on
  purpose (Limits, below).
- A file whose first line says "ours, not in CCE" is code we wrote. The other files are CCE's functions, some
  with changes of ours in them.
- A constant a function loads from the list after it has a label that says what it is:
  `mov.w .L_CAR_REAR_SLIP_06035BF8, r3` puts CAR_REAR_SLIP's offset in r3. `.L_pool_` and `.L_wpool_` labels
  hold plain numbers, or something with no name.
- In the code, a car's offset is written as a name (`CAR_REAR_SLIP`) only where following the code shows
  that the register holds a player's car; the same for CAM_ and KEYS_. A bare offset next to them is
  one this couldn't show, or a field with no name yet. The computer's cars have a layout of their own.
- A wrong name does harm, and the build can't catch one: the bytes are the same whatever it's called.
  To change one, read the code first, and change names.s or the file's name, label and first lines.

## Limits

- **race_frame stays the first file.** The main program enters the race at 06028000. Everything else can move.
- **It can grow by 8,888 bytes.** The first 5,392 are free in one piece behind the program, 060500F8 to 06051607, and move
  nothing. Then come its variables (src/race/ram.s), at labels: past those bytes they move up with the code, 3,496 bytes at
  most, to 06057800, where the drawing library's contexts are. The build stops past that. The tables at the end of the
  program, from DAT_0604E138.s on, stand right behind the code and move with it (src/race/race.ld).
- **The code nothing can reach is out:** 94 functions, in `src/unused/race`, which no program includes. `tools/dead_code.py`
  finds such files in every program and says why it keeps the others that look unused: the link cable, the modem, debugging
  and features cut from the game.
- **Variables can be added** in ram.s, between two that are there or at the end. Those with a name were worked out; `DAT_` says only
  where CCE had one. What follows a label up to the next may be part of a bigger record that starts at an earlier one, so don't
  put anything in the middle of a group that isn't understood. race_start clears them all.
- **The driving test needs the variables at CCE's addresses,** so it stops with a message once the code has grown past those 5,392 bytes.
- **Labels that code outside the program uses have to stay:** tools/race_syms.py lists them.
- **Patches to RACE.BIN still work** on top of the build: MUSIC=original, STAFF_ROLL and AUTOTEST use them.
  Their lines give the address CCE had the place at, and tools/race_syms.py's PATCHED says which label it is now.
  They stop the build if what they expect isn't there.
- **Tools that stop a running race at one of its instructions use the addresses from before code moved:**
  hotpatch.py (and what uses it), stepwise.py, corner_lab.py, soundlab.py. attract_vis.py reads a table that way.
  They need a build from before the caves went, or new addresses from build/race/race.elf.

## Checking

- `make driving-test` proves that the whole program still does what it did before anything moved, then drives
  both (docs/driving_proof.md). Run it after every change that isn't meant to change the game.
- `tools/check_moves.py` tested moving code before the caves went. Its addresses are that build's, so it doesn't
  work on this one.
- `tools/race_compare.py` plays two discs in Mednafen and compares the races tick for tick.

tools/cave_check.py checks the patched programs, not this one.

## Where each patch went

Elsewhere in docs/, src/ and tools/, `patches/<change>.s` or `.patch` for one of these means the change
in src/race. The old files are in git before the commit that removed them.

| Change | Files under src/race |
|---|---|
| arcade_ai (docs/arcade_ai.md) | ai/arcade_ai.c, ai/arcade_ai_calls, ai/ai_cars_place, ai/ai_cars_setup, ai/ai_cars_step, ai/ai_speed_step, car/one_player_cars_step, race/race_records_setup |
| ai_split | ai/ai_cars_master, ai/ai_cars_slave, ai/ai_split, race/race_frame |
| attract | ai/ai_cars_master, ai/ai_cars_slave, attract/attract_fade, attract/hold_ai_cars, attract/slave_draw, draw/draw_ai_cars, race/race_frame, race/race_load, race/race_start |
| attract_choice | race/race_start |
| bgm_tables | race/ending_tick, race/goal_step, race/unused_debug_changed_setup, sound/bgm_tables, sound/play_goal_music |
| brake_pedal | car/kmh_and_wheel_turn, car/scale_controls, input/brake_button |
| bucket_scan | draw/bucket_scan, draw/link_buckets, draw/link_buckets_slave |
| camera | camera/camera_lens, camera/camera_pick, camera/camera_script_step, camera/chase_camera, camera/chase_camera_step, camera/ending_camera, camera/framing_setup, camera/replay_camera, camera/rolling_start_camera, camera/script_blend, car/car_camera_yaw, car/player_car_tick, draw/render_context_slave, draw/render_setup_one_player, draw/render_start_both, draw/vdp1_setup_one_player, race/first_car_tick, race/race_frame |
| car_choice | draw/car_choice, draw/load_player_car |
| car_contact | car/car_contact_faster, car/car_contact_slower, car/car_contact_two_player, car/contact_decay, car/tyre_forces |
| car_job | draw/car_job, draw/draw_ai_cars, draw/draw_view |
| car_rescale | math/double_multiply_special |
| car_traits | car/slide_step, car/wheelspin_step |
| course_list | course/course_list_choice, course/course_list_draw, course/draw_sector_list, draw/draw_view |
| course_split | course/split_sector_list |
| crash_inputs | car/player_car_tick |
| edit_keys | camera/camera_setup, car/car_setup, input/edit_layout |
| endurance | race/endurance_entry, race/race_start |
| gearbox | car/gearbox_automatic, car/gearbox_manual, car/grid_revs |
| grid_pedals | input/gear_buttons, input/grid_gear_buttons, input/grid_input_analog_pad, input/grid_pedals |
| grip_filter | car/grip_filter, car/surface_grip, car/tyre_grip_limits |
| grip_recovery | car/grip_events |
| ground_pitch | car/car_course_position, car/car_on_ground, car/ground_pitch |
| high_speed_grip_loss | car/slide_step, car/wheel_grip_loss (the wheel's) |
| hoods | draw/load_hood_picture, draw/load_hood_picture_two_player |
| hornet_rear_stiffness | math/double_multiply_special |
| hornet_yaw_gain | math/double_multiply_special |
| kmh_cap | car/kmh_and_wheel_turn |
| lateral_force_filter | car/turn_car |
| line_direction | draw/guard_band_clip, draw/polygon_first_corner |
| livery | draw/livery, draw/load_player_car |
| music_tracks | race/race_start |
| near_clip | draw/model_transform, draw/near_clip |
| reflection | draw/window_reflection, race/race_frame |
| road_direction | car/corner_contact, car/road_direction |
| rotation_atan | car/rotation_atan, car/slide_step |
| rotation_clamp | car/slide_step |
| sector_fallback | course/sector_lookup, course/split_sectors_by_cost, draw/draw_course_two_player |
| slide_rate | car/slide_step |
| slip_limit | car/slide_step |
| slipstream | car/offroad_drag, car/two_player_catch_up |
| spin_rates | car/front_wheel_angle_step, car/kmh_and_wheel_turn, car/spin_out_step |
| start_signal | hud/start_board_task_a, hud/start_board_task_b, hud/start_board_wait, hud/start_lights_place, race/start_lights_draw, race/start_lights_init |
| steer_deadzone | car/scale_controls |
| steer_hold | input/input_analog_pad, input/steer_hold |
| steering | input/steer_dpad |
| steering_choice | car/car_tick, car/steering_choice, input/grid_input_analog_pad, input/input_analog_pad |
| stick | input/steer_stick |
| straightening | car/turn_car |
| surfaces | car/corner_contact, car/offroad_drag, car/surface_grip, draw/draw_player_car, sound/tunnel_echo_step |
| throttle | input/throttle |
| title | attract/cce_attract_tick, attract/title, race/race_load |
| trigger_pedals | input/brake_trigger, input/gas_trigger, input/trigger_pedals |
| tyre_sound | sound/car_tyre_sound, sound/engine_sound_step, sound/play_goal_music |
| vdp1x | draw/list_copy, draw/model_quad, draw/model_triangle, draw/polygon_quad, draw/vdp1x_block, race/race_load |
| wall | asm/DAT_0604E138, car/car_hits_wall, car/count_scrape_ticks, car/move_car, car/wall_impact_all_corners |
| wheel | car/car_drive_tick, car/car_tick, car/front_wheel_angle_step, car/slide_step, car/wheel_gains, car/wheel_grip_loss, input/steer_wheel |
| wheel_filter | car/front_wheel_angle_step |
| wheelspin | car/start_wheelspin_timer, car/wheelspin_step |
| wheelspin_thresholds | math/double_multiply_special |
