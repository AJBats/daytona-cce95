# The race program's source

`src/race` is the race program (DAYTONA/RACE.BIN) as source: Circuit Edition's, disassembled, with our
changes written into it. `make disc` builds it (`make race` builds it alone, to build/race/race.bin) and
puts it on the disc; nothing of CCE's RACE.BIN is used. The other programs are still CCE's files with
patches/*.patch applied.

- `src/race/race.s` lists the files in the order they go into the program. A file holds a function or
  a block of data.
- A file is named and filed by subject: `src/race/car/slide_step.s`. The few nobody has worked out are
  in `src/race/asm`, named for the address they had in CCE (FUN_ code, DAT_ data).
- `src/race/names.s` has the names of variables and of the fields of a car, a camera and a key config.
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

## Names

A name says what the code does, read from the code itself. Nothing was taken from older notes. For
what our changes touch, a second reader who saw only the bare code agreed or the two were settled
from the assembly, and the driving model's names were tested against the running game. For the rest
a second reader read 74 picked at random: no name was wrong, two descriptions were and are corrected,
and two names became guesses. The
first line of a named file has the address CCE had it at, and the lines after it say what it does.

- A file or a line of names.s that says "guess" has a name that fits but isn't proven. No name at all
  (FUN_, DAT_, a bare number) means nobody has worked it out. Leave it so until someone has.
- A name that starts with `unused_` is code nothing in the race program calls, or only such code does.
- `unused_0603C994` and the like are CCE functions nothing runs, whose space holds code of ours.
- A constant a function loads from the list after it has a label that says what it is:
  `mov.w .L_CAR_REAR_SLIP_06035BF8, r3` puts CAR_REAR_SLIP's offset in r3. `.L_pool_` and `.L_wpool_` labels
  hold plain numbers, or something with no name.
- In the code, a car's offset is written as a name (`CAR_REAR_SLIP`) only where following the code shows
  that the register holds a player's car; the same for CAM_ and KEYS_. A bare offset next to them is
  one this couldn't show, or a field with no name yet. The computer's cars have a layout of their own.
- A wrong name does harm, and the build can't catch one: the bytes are the same whatever it's called.
  To change one, read the code first, and change names.s or the file's name, label and first lines.

## Limits

- **06028000-0602980F stays put.** The main program enters it by address.
- **The program can't grow past 06051608.** CCE's variables start there, at fixed
  addresses (src/race/names.s has the ones with names). CCE's dead code and the caves our patches lived in are still there: room for about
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

| Change | Files under src/race |
|---|---|
| ai_split | race/race_frame, ai/ai_cars_master, ai/ai_cars_slave, draw/unused_slave_ai_draw |
| attract | race/race_frame, race/race_load, race/race_start, unused/unused_0603C796, unused/unused_0603C96C, unused/unused_0603CD32, ai/ai_cars_master, ai/ai_cars_slave, draw/draw_ai_cars |
| attract_choice | race/race_start |
| bgm_tables | sound/play_goal_music, race/unused_debug_changed_setup, race/goal_step, race/ending_tick, unused/unused_0603C994 |
| brake_pedal | input/brake_button, car/scale_controls, car/kmh_and_wheel_turn |
| bucket_scan | draw/unused_slave_ai_draw, draw/link_buckets, draw/link_buckets_slave |
| camera | race/race_frame, camera/chase_camera_step, camera/rolling_start_camera, camera/camera_script_step, race/first_car_tick, car/car_camera_yaw, car/player_car_tick, unused/unused_0603C304, unused/unused_0603C796, unused/unused_0603C994, draw/render_setup_one_player, draw/render_context_slave, draw/render_start_both, draw/vdp1_setup_one_player |
| car_choice | draw/unused_0603344E, unused/unused_0603C6A0, unused/unused_0603C994, draw/load_player_car |
| car_contact | car/tyre_forces, car/car_camera_yaw, car/car_contact_faster, car/car_contact_slower, car/car_contact_two_player |
| car_job | draw/draw_view, draw/draw_ai_cars, draw/unused_slave_ai_draw |
| car_rescale | math/double_multiply_special |
| car_traits | car/wheelspin_step, car/car_camera_yaw, car/slide_step |
| course_list | draw/draw_view, course/draw_sector_list, unused/unused_0603E3E8, unused/unused_06043C20 |
| course_split | course/split_sector_list |
| crash_inputs | car/player_car_tick |
| edit_keys | camera/camera_setup, car/car_setup, car/unused_analog_slide_step |
| endurance | race/race_start, unused/unused_0603C994 |
| gearbox | car/grid_revs, car/gearbox_automatic, car/gearbox_manual |
| grid_pedals | input/grid_input_analog_pad, input/gear_buttons, input/grid_gear_buttons, input/grid_pedals |
| grip_filter | car/tyre_grip_limits, car/surface_grip, input/unused_throttle_button |
| grip_recovery | car/grip_events |
| ground_pitch | car/car_on_ground, car/car_course_position, unused/unused_0603C304 |
| high_speed_grip_loss | car/slide_step |
| hoods | draw/load_hood_picture, draw/load_hood_picture_two_player |
| hornet_rear_stiffness | math/double_multiply_special |
| hornet_yaw_gain | math/double_multiply_special |
| kmh_cap | car/kmh_and_wheel_turn |
| lateral_force_filter | car/turn_car |
| line_direction | draw/guard_band_clip, draw/polygon_first_corner |
| livery | unused/unused_0603C994, draw/load_player_car |
| music_tracks | race/race_start |
| near_clip | draw/unused_0603344E, draw/model_transform |
| reflection | race/race_frame, unused/unused_0603C304, unused/unused_0603C796, unused/unused_0603C994, draw/unused_slave_ai_draw |
| road_direction | car/corner_contact, unused/unused_0603C304 |
| rotation_atan | input/unused_06032918, car/slide_step |
| rotation_clamp | car/slide_step, unused/unused_0603C304 |
| sector_fallback | course/split_sectors_by_cost, unused/unused_0603C6A0 |
| slide_rate | car/slide_step |
| slip_limit | car/slide_step |
| slipstream | car/offroad_drag, car/two_player_catch_up |
| spin_rates | car/spin_out_step, car/kmh_and_wheel_turn, car/front_wheel_angle_step |
| start_signal | hud/start_board_task_a, hud/start_board_task_b, hud/start_board_wait, hud/start_lights_place, race/start_lights_init, race/start_lights_draw |
| steer_deadzone | car/scale_controls |
| steer_hold | input/unused_06032918, input/input_analog_pad, unused/unused_0603C304 |
| steering | input/steer_dpad |
| steering_choice | car/car_tick, car/unused_analog_slide_step, input/input_analog_pad, input/grid_input_analog_pad |
| stick | input/steer_stick |
| straightening | car/turn_car |
| surfaces | sound/tunnel_echo_step, car/surface_grip, car/corner_contact, draw/draw_player_car, car/offroad_drag |
| throttle | input/unused_06032918 |
| title | race/race_load, attract/unused_cce_title_start, attract/unused_cce_title_blink, attract/cce_attract_tick |
| trigger_pedals | car/unused_analog_slide_step, input/gas_trigger, input/brake_trigger |
| tyre_sound | sound/engine_sound_step, sound/play_goal_music, sound/car_tyre_sound |
| vdp1x | race/race_load, input/unused_throttle_button, unused/unused_0603E3E8, draw/model_quad, draw/model_triangle, draw/polygon_quad |
| wall | car/move_car, car/car_hits_wall, car/wall_impact_all_corners, car/count_scrape_ticks, DAT_0604E114 |
| wheel | car/car_tick, car/slide_step, car/unused_analog_slide_step, input/steer_wheel, car/car_drive_tick, car/front_wheel_angle_step |
| wheel_filter | input/unused_06032918, car/front_wheel_angle_step |
| wheelspin | car/wheelspin_step, car/start_wheelspin_timer |
| wheelspin_thresholds | math/double_multiply_special |
