/* The race's variables, right after the program: 06051608-06056A57 in CCE's. The loader doesn't bring them; race_start
 * clears them (clear_race_memory, clear_more_memory). They can move and more can go in between, but what
 * stands behind a label up to the next one may be read from an earlier label too: an array's or a record's. The names
 * DAT_ say where a variable was. */
    .section .bss
    .balign 8
    .global race_ram
race_ram:
    .global PAUSED
PAUSED:  /* not 0 while the race is paused: the pause menu's step, 1 to 6 */
    .space 0x1
    .global RESTART_ASKED
RESTART_ASKED:  /* 1: race_frame restarts the race */
    .space 0x1
    .global RIVALS_ON
RIVALS_ON:  /* 1: the race has the computer's cars (one-player, or linked with them chosen) */
    .space 0x6
    .global DEBUG_SECTOR_COUNT
DEBUG_SECTOR_COUNT:  /* two-player with the free camera: how many sectors to draw, 8 from race_start */
    .space 0x2
    .global PAUSE_LINE
PAUSE_LINE:  /* the pause menu's line, 0 to 2 */
    .space 0x1
    .global PAUSED_BY
PAUSED_BY:  /* the player who paused */
    .space 0x1
    .global DEBUG_CAMERA_ON
DEBUG_CAMERA_ON:  /* 1: the pause menu's third line gave the view to the pad (RACE_STATE 11) */
    .space 0x1
    .global RACE_RESULT
RACE_RESULT:  /* race_frame returns it; 0 goes on */
    .space 0x1
    .global START_PAUSES
START_PAUSES:  /* 1 while START pauses */
    .space 0x1
    .global COURSE_OBJECTS_ON
COURSE_OBJECTS_ON:  /* 1: race_frame runs course_objects_step, which moves the things along the course */
    .space 0x1
    .global ENGINE_SOUND_ON
ENGINE_SOUND_ON:  /* 1: race_frame runs engine_sound_step */
    .space 0x1
    .global RACE_DRAW_OFF
RACE_DRAW_OFF:  /* 1: the race isn't drawn (the attract's still title) */
    .space 0x1
    .global ATTRACT_RESULT
ATTRACT_RESULT:  /* how the attract demo ended */
    .space 0x1
    .global GOAL_REACHED
GOAL_REACHED:  /* goal_step sets it; draw_ai_cars reads it and does nothing with it */
    .space 0x1
    .global CURRENT_PLAYER
CURRENT_PLAYER:  /* the player being run */
    .space 0x1
    .global PLAYERS_STARTED
PLAYERS_STARTED:  /* a bit per player whose race goes; two-player with a handicap waits for both */
    .space 0x35
    .global PAUSE_MENU_SHOWN
PAUSE_MENU_SHOWN:  /* 0 after the menu was hidden with A, B and C held */
    .space 0x2
    .global MASTER_SECTORS_FROM
MASTER_SECTORS_FROM:  /* the timer when the master CPU begins its sectors; nothing reads it */
    .space 0x4
    .global MASTER_SECTORS_TO
MASTER_SECTORS_TO:  /* the timer when it has drawn them; nothing reads it */
    .space 0x4
    .global SLAVE_SECTORS_TIME
SLAVE_SECTORS_TIME:  /* the timer when the slave CPU has drawn its sectors; nothing reads it */
    .space 0x8
    .global VIEW_SECTOR
VIEW_SECTOR:  /* camera_block's: the sector the camera is in */
    .space 0x2
    .global VIEW_BLOCK
VIEW_BLOCK:  /* camera_block's: the block the camera is in */
    .space 0x2
    .global VIEW_ROAD_DIRECTION
VIEW_ROAD_DIRECTION:  /* camera_road_direction's: the road's direction under the camera */
    .space 0x2
    .global VIEW_ALONG_ROAD
VIEW_ALONG_ROAD:  /* camera_road_direction's: 0 along the road, 1 across it, 2 back along it */
    .space 0x2
    .global SECTOR_CORNER
SECTOR_CORNER:  /* sector_corners_in_view's: the corner it looks at, x y z */
    .space 0xC
    .global VIEW_MATRIX
VIEW_MATRIX:  /* the view's matrix, 48 bytes a view */
    .space 0x60
    .global VIEW_MATRIX_FOR_SECTORS
VIEW_MATRIX_FOR_SECTORS:  /* the same again, 48 bytes a view, for sector_corners_in_view */
    .space 0x60
    .global COURSE_MODEL_LIST
COURSE_MODEL_LIST:  /* pointer into COURSE_MODELS: the course's own, one a sector */
    .space 0x4
    .global SECTORS_DRAWN
SECTORS_DRAWN:  /* a byte per sector: 1 drawn in this frame; player 1's view */
    .space 0x200
    .global SECTORS_DRAWN_2
SECTORS_DRAWN_2:  /* the same for player 2's view */
    .space 0x204
    .global VIEW_INVERSE
VIEW_INVERSE:  /* view_matrix_inverse's work: the view's matrix without the mirror */
    .space 0x30
    .global VIEW_INVERSE_2
VIEW_INVERSE_2:  /* the same for player 2's view */
    .space 0x30
    .global SECTOR_STEP
SECTOR_STEP:  /* a byte per view: 1 or -1, the way sectors are gone through */
    .space 0x4
    .global WIN_PICTURE
WIN_PICTURE:  /* 0 none; 1 or 2 the picture along the course for a lead in the race or a last lap done. Which is which is a guess */
    .space 0x1
    .global WENT_BACK
WENT_BACK:  /* 1 once a player has gone back over the start line; no differences are shown then, and the ending programs get it in 002FD729 */
    .space 0x3
    .global PLAYER_RECORDS
PLAYER_RECORDS:  /* lap records, 0x84 bytes a player */
    .space 0x8
    .global PLAYER_RECORDS_LAPS
PLAYER_RECORDS_LAPS:  /* PLAYER_RECORDS + 8: laps done */
    .space 0x14
    .global PLAYER_RECORDS_TOTAL
PLAYER_RECORDS_TOTAL:  /* PLAYER_RECORDS + 1C: the race's time */
    .space 0x68
    .global PLAYER_RECORD_2
PLAYER_RECORD_2:
    .space 0x84
    .global PLAYER_RECORD
PLAYER_RECORD:  /* pointer to the current player's */
    .space 0x4
    .global RACE_LAPS
RACE_LAPS:  /* laps in the race; 0xFFFF when it has no end */
    .space 0x1
    .global RACE_LAPS_LOW
RACE_LAPS_LOW:  /* RACE_LAPS' low byte */
    .space 0x1
    .global BLOCK_SECONDS
BLOCK_SECONDS:  /* the seconds the block under the car adds to the clock */
    .space 0x2
    .global RACE_CLOCK
RACE_CLOCK:  /* time left, seconds */
    .space 0x2
    .global CLOCK_TICKS
CLOCK_TICKS:  /* ticks of the clock's second, 0 to 29 */
    .space 0x1
    .global SECTION_SIGN_TICKS
SECTION_SIGN_TICKS:  /* ticks left of the sign for a section's end, from 60 */
    .space 0x1
    .global BEST_LAP_DONE
BEST_LAP_DONE:  /* 1: the lap just done was the player's best; the sign says so */
    .space 0x1
    .global SECTION_TIMES_SHOWN
SECTION_TIMES_SHOWN:  /* from the option 002FC39D: the time in the section is shown */
    .space 0x1
    .global TIME_DIFFERENCE_SHOWN
TIME_DIFFERENCE_SHOWN:  /* from the option 002FC39B: the difference to the best is shown */
    .space 0x1
    .global SECTION_TIMES_KEPT
SECTION_TIMES_KEPT:  /* 1 in time attack with a set number of laps: each section's time is kept in RACE_SECTION_TIMES */
    .space 0x1
    .global SECTION_SOUND
SECTION_SOUND:  /* 1: race_time_step sounds a section's end */
    .space 0x1
    .global FIRST_VOICE_DONE
FIRST_VOICE_DONE:  /* 1 once voice 16 has been said */
    .space 0x1
    .global RIVALS_FOR_PLACE
RIVALS_FOR_PLACE:  /* by course: how many of the computer's cars race_place counts */
    .space 0x1
    .global HANDICAP_LEFT
HANDICAP_LEFT:  /* a byte per player: 1 from the start for the one with the two-player handicap (002FD5B9), until the start line */
    .space 0x5
    .global LAST_LAP_TIME
LAST_LAP_TIME:  /* the last lap's time; nothing reads it */
    .space 0x4
    .global LAP_TIMES
LAP_TIMES:  /* the last eight laps' times */
    .space 0x20
    .global LAP_TIMES_LAST
LAP_TIMES_LAST:  /* LAP_TIMES + 20: the ninth */
    .space 0x1C
    .global RECORD_TIME
RECORD_TIME:  /* the third best time of the course and mode, for the screen */
    .space 0x4
    .global BEST_LAP_TIME
BEST_LAP_TIME:  /* the best lap to beat, stored or done since */
    .space 0x4
    .global SECTION_TIMES_TO_BEAT
SECTION_TIMES_TO_BEAT:  /* 15 laps of 4 sections: the times the difference is taken from */
    .space 0xF0
    .global RACE_SECTION_TIMES
RACE_SECTION_TIMES:  /* the same for this race */
    .space 0xF0
    .global SECTION_PASSED
SECTION_PASSED:  /* 15 laps of 4 sections, a byte each: 1 when the first of two players has passed */
    .space 0x3C
    .global TIME_DIFFERENCE
TIME_DIFFERENCE:  /* the difference shown, in 1/100 s */
    .space 0x4
    .global TIME_DIFFERENCE_AHEAD
TIME_DIFFERENCE_AHEAD:  /* which way it is */
    .space 0x1
    .global TIME_LEAD_TICKS
TIME_LEAD_TICKS:  /* ticks of the time lead's second, 0 to 29 */
    .space 0x3
    .global TIME_LEAD_LEFT
TIME_LEAD_LEFT:  /* the two-player time lead game: how long the one behind still has, in 1/100 s */
    .space 0x4
    .global TIME_LEAD_PASSED
TIME_LEAD_PASSED:  /* a byte per section: 1 when the first player has passed its end */
    .space 0x6
    .global TIME_LEAD_SECTION
TIME_LEAD_SECTION:  /* the section whose time runs, -1 none */
    .space 0x1
    .global TIME_LEAD_PLAYER
TIME_LEAD_PLAYER:  /* the player who is ahead */
    .space 0x1
    .global RACE_HAS_NO_END
RACE_HAS_NO_END:  /* 1: the mode without a number of laps (RACE_LAPS FFFF) */
    .space 0x1
    .global LAP_RECORD_DONE
LAP_RECORD_DONE:  /* 1 once a lap beat BEST_LAP_TIME: there is something to save */
    .space 0x1
    .global LAP_TIME_HELD
LAP_TIME_HELD:  /* a byte per player: ticks left of the last lap's time on the screen, from 90 */
    .space 0x2
    .global TIME_DIFFERENCE_TASK
TIME_DIFFERENCE_TASK:  /* linked race: the task that shows the difference */
    .space 0x4
    .global TIME_DIFFERENCE_TASK_ON
TIME_DIFFERENCE_TASK_ON:  /* 1 while that task runs */
    .space 0x2
    .global PLACE_LAPS
PLACE_LAPS:  /* a word per player: laps for the places, as place_lap_step counts them */
    .space 0x4
    .global PLACE_SECTOR
PLACE_SECTOR:  /* a word per player: the sector it saw last */
    .space 0x6
    .global RACE_PLACE
RACE_PLACE:  /* the player's place, from 1 */
    .space 0x1
    .global FADE_STATE
FADE_STATE:  /* 0 none, 1 a fade runs, 2 set at once */
    .space 0x1
    .global FADE_DONE
FADE_DONE:  /* fade_reset clears it; guess */
    .space 0x2
    .global FADE_OFFSETS
FADE_OFFSETS:  /* the colour offsets now */
    .space 0xC
    .global FADE_TARGETS
FADE_TARGETS:  /* the colour offsets a fade goes to */
    .space 0xC
    .global FAR_BACKGROUND_SCROLL
FAR_BACKGROUND_SCROLL:  /* NBG1's scroll, x and y, 16.16 */
    .space 0x8
    .global HUD_SCROLL
HUD_SCROLL:  /* the HUD plane's scroll, x and y, 16.16 */
    .space 0x8
    .global START_SIGN_SCROLL
START_SIGN_SCROLL:  /* NBG2's scroll during the start, from -160 */
    .space 0x2
    .global STEERING_ALLOWED
STEERING_ALLOWED:  /* a byte per player: 1 while the player drives; 0 in the start, the pit and the goal */
    .space 0x2
    .global HOOD_DAMAGE
HOOD_DAMAGE:  /* a long per player: CAR_IMPACT_SIDES as the hood shows it */
    .space 0x8
    .global HOOD_FLAG_A
HOOD_FLAG_A:  /* a byte per player, cleared with the hood; nothing reads it */
    .space 0x2
    .global HOOD_FLAG_B
HOOD_FLAG_B:  /* a byte per player, cleared with the hood; nothing reads it */
    .space 0x2
    .global CLOCK_HIDDEN
CLOCK_HIDDEN:  /* the clock's blink in its last five seconds */
    .space 0x1
    .global CLOCK_BLINK_TICKS
CLOCK_BLINK_TICKS:  /* ticks to its next change */
    .space 0x1
    .global HUD_HIDDEN
HUD_HIDDEN:  /* 1: no HUD (the attract, and a replay with it switched off) */
    .space 0x2
    .global PLACE_TICKS
PLACE_TICKS:  /* ticks since the place was last worked out, 0 to 10 */
    .space 0x1
    .global SECTION_SIGN_BLINK_TICKS
SECTION_SIGN_BLINK_TICKS:  /* ticks to the section sign's next change */
    .space 0x1
    .global SECTION_SIGN_SHOWN
SECTION_SIGN_SHOWN:  /* that sign's blink */
    .space 0x1
    .global WRONG_WAY_SIGN
WRONG_WAY_SIGN:  /* 3 bytes a player: on, ticks to its next change, its blink */
    .space 0x6
    .global PIT_SIGN_TICKS
PIT_SIGN_TICKS:  /* a byte per player: ticks to the pit sign's next change */
    .space 0x2
    .global PIT_SIGN_SHOWN
PIT_SIGN_SHOWN:  /* a byte per player: its blink */
    .space 0x2
    .global FADE_RESET_1
FADE_RESET_1:  /* only fade_reset writes it */
    .space 0x1
    .global FADE_RESET_2
FADE_RESET_2:  /* only fade_reset writes it */
    .space 0x2
    .global COLOR_OFFSET_A
COLOR_OFFSET_A:  /* the colour offset the picture has when no fade runs: red, green, blue */
    .space 0x8
    .global CAMERAS
CAMERAS:  /* a camera per player, 0x74 bytes */
    .space 0x4A
    .global CAMERAS_KEYS
CAMERAS_KEYS:  /* CAMERAS + 4A: the four view keys */
    .space 0x2A
    .global CAMERA_2
CAMERA_2:
    .space 0x74
    .global CAMERA
CAMERA:  /* pointer to the current camera */
    .space 0x4
    .global CAMERA_CAR
CAMERA_CAR:  /* pointer to the current car */
    .space 0xC
    .global VOICES_SAID
VOICES_SAID:  /* two-player: a byte per voice from 16 on, 1 once said */
    .space 0x7
    .global UNDER_ROOF
UNDER_ROOF:  /* a byte per player: a front corner of the car is under a roof */
    .space 0x2
    .global UNDER_ROOF_WAS
UNDER_ROOF_WAS:  /* the last tick's */
    .space 0x2
    .global UNDER_ROOF_CHANGED
UNDER_ROOF_CHANGED:  /* 0, or UNDER_ROOF + 1 in the tick it changed */
    .space 0x3
    .global DEBUG_SETUP_WAS_1
DEBUG_SETUP_WAS_1:  /* only unused_debug_changed_setup has it */
    .space 0x2
    .global DEBUG_SETUP_WAS_2
DEBUG_SETUP_WAS_2:  /* only unused_debug_changed_setup has it */
    .space 0x4
    .global IN_PIT_LANE
IN_PIT_LANE:  /* a byte per player: from the pit's entry until the end of the stop */
    .space 0x2
    .global START_COUNTDOWN
START_COUNTDOWN:  /* ticks to GO */
    .space 0x4
    .global PIT_CLOCK_STOPS
PIT_CLOCK_STOPS:  /* a byte per player: 1 from the pit's entry until the repair; the clock stands */
    .space 0x2
    .global PIT_STEP
PIT_STEP:  /* a byte per player: pit_stop_step's step, 0 to 4 */
    .space 0x2
    .global PIT_TICKS
PIT_TICKS:  /* a word per player: ticks in that step */
    .space 0x4
    .global PIT_CREW_ON
PIT_CREW_ON:  /* a byte per player: the crew is there */
    .space 0x2
    .global SCENE_TICKS
SCENE_TICKS:  /* ticks into goal or ending step */
    .space 0x2
    .global GOAL_WAIT
GOAL_WAIT:  /* ticks the goal lasts */
    .space 0x2
    .global GOAL_STEP
GOAL_STEP:  /* step of goal_step */
    .space 0x1
    .global PLAYER_AHEAD
PLAYER_AHEAD:  /* which of the two players leads */
    .space 0x3
    .global SHOT_KEY
SHOT_KEY:  /* shots_step: cleared with a new shot */
    .space 0x1
    .global SHOT_NUMBER
SHOT_NUMBER:  /* how many shots have been shown */
    .space 0x3
    .global SHOT_BLOCK
SHOT_BLOCK:  /* the block the car was in when the shot began */
    .space 0x2
    .global ATTRACT_TICKS
ATTRACT_TICKS:  /* ticks into CCE's attract; the ending uses it for its length */
    .space 0x2
    .global TITLE_FADE
TITLE_FADE:  /* CCE's title: crossfade left */
    .space 0x1
    .global TITLE_FADE_WAIT
TITLE_FADE_WAIT:
    .space 0x3
    .global SHOT
SHOT:  /* pointer to the shot that runs (tuning's attract_shots, ending_shots) */
    .space 0x4
    .global SHOT_SCRIPT
SHOT_SCRIPT:  /* pointer to its camera scripts */
    .space 0x4
    .global SHOT_SCRIPTS
SHOT_SCRIPTS:  /* pointer to the scripts of the attract or the ending */
    .space 0x4
    .global SHOT_CAMERA
SHOT_CAMERA:  /* pointer to where its camera stands */
    .space 0x4
    .global SHOT_CAMERAS
SHOT_CAMERAS:  /* pointer to the cameras of the attract or the ending */
    .space 0x4
    .global SAVED_LEVEL
SAVED_LEVEL:  /* attract_settings keeps 002FC39A here; race_frame puts it back */
    .space 0x1
    .global SAVED_RACE_TYPE
SAVED_RACE_TYPE:  /* the same for 002FC234 */
    .space 0x1
    .global SAVED_COURSE
SAVED_COURSE:  /* the same for 002FC22F */
    .space 0x1
    .global SAVED_MODE
SAVED_MODE:  /* the same for 002FC233 */
    .space 0x1
    .global GOAL_LETTER_TICKS
GOAL_LETTER_TICKS:  /* ticks of the goal's letters */
    .space 0x2
    .global GOAL_LETTERS
GOAL_LETTERS:  /* the four pictures that fly over the screen at the goal, 20 bytes each; guess */
    .space 0x50
    .global GAME_OVER_LETTERS
GAME_OVER_LETTERS:  /* CCE's letters had their records from here. Nothing uses the first two bytes */
    .space 0x2
    .global LETTER_DANCE
LETTER_DANCE:  /* where the dance is, src/race/hud/game_over_letters.c */
    .space 0xF0
    .global RESULTS_STEP
RESULTS_STEP:  /* the results screen's: 0 waits, 1 fades out */
    .space 0x4
    .global REPLAY_CAMERA
REPLAY_CAMERA:  /* a replay's camera: 0, 1 trackside, 2 the car's views */
    .space 0x1
    .global HUD_ON
HUD_ON:  /* 1: times and signs are shown; a replay's button changes it */
    .space 0x3
    .global LINK_WAIT_TICKS
LINK_WAIT_TICKS:  /* ticks link_wait_other has waited, 900 at most */
    .space 0x4
    .global OTHER_CAR
OTHER_CAR:  /* linked race: pointer to the other console's car */
    .space 0x4
    .global LINK_MESSAGE_TICKS
LINK_MESSAGE_TICKS:  /* ticks of the message that the link is lost */
    .space 0x4
    .global CARS
CARS:  /* the players' cars, 0x1D8 bytes each */
    .space 0xD4
    .global CARS_ENGINE_RPM
CARS_ENGINE_RPM:  /* CARS + CAR_ENGINE_RPM */
    .space 0xA0
    .global CARS_MANUAL
CARS_MANUAL:  /* CARS + CAR_MANUAL */
    .space 0x1
    .global CARS_MANUAL_LOW
CARS_MANUAL_LOW:  /* its low byte */
    .space 0x2F
    .global CARS_SECTOR
CARS_SECTOR:  /* CARS + CAR_SECTOR */
    .space 0x26
    .global CARS_PLACE
CARS_PLACE:  /* CARS + CAR_PLACE */
    .space 0xE
    .global CAR_2
CAR_2:
    .space 0x1D8
    .global CORNER_CONTACT_1
CORNER_CONTACT_1:  /* CAR_CORNERS' records, 20 bytes a player: the first corner's */
    .space 0x28
    .global CORNER_CONTACT_2
CORNER_CONTACT_2:  /* the second's */
    .space 0x28
    .global CORNER_CONTACT_3
CORNER_CONTACT_3:  /* the third's */
    .space 0x28
    .global CORNER_CONTACT_4
CORNER_CONTACT_4:  /* the fourth's */
    .space 0x28
    .global CORNER_OTHER_1
CORNER_OTHER_1:  /* the first corner's other record */
    .space 0x28
    .global CORNER_OTHER_2
CORNER_OTHER_2:  /* the second's */
    .space 0x28
    .global CORNER_OTHER_3
CORNER_OTHER_3:  /* the third's */
    .space 0x28
    .global CORNER_OTHER_4
CORNER_OTHER_4:  /* the fourth's */
    .space 0x28
    .global KEY_CONFIGS
KEY_CONFIGS:  /* CAR_KEYS' records, 40 bytes a player */
    .space 0x50
    .global CORNER_LISTS
CORNER_LISTS:  /* CAR_CORNERS: 8 pointers a player to the records above */
    .space 0x40
    .global CARS_APART_WAS
CARS_APART_WAS:  /* how far apart the two players' cars were in the last tick */
    .space 0x4
    .global CONTACT_SOUND_WAIT_A
CONTACT_SOUND_WAIT_A:  /* a word per player: ticks until a touch on that side may sound again; guess: the right */
    .space 0x4
    .global CONTACT_SOUND_WAIT_B
CONTACT_SOUND_WAIT_B:  /* a word per player: the other side */
    .space 0x4
    .global MIRRORED
MIRRORED:  /* a byte per player: the course is mirrored */
    .space 0x4
    .global LAST_POSITIONS
LAST_POSITIONS:  /* each car's last position with a course under it, 20 bytes a player */
    .space 0x28
    .global WAY_BACK
WAY_BACK:  /* find_way_back's: where the car was, 24 bytes a player */
    .space 0x30
    .global CONTACT_CAR
CONTACT_CAR:  /* what a contact does to the other car */
    .space 0x1C
    .global AI_CONTACT_A
AI_CONTACT_A:  /* ai_cars_contact's: the first car's place, speed and shape, 28 bytes */
    .space 0x1C
    .global AI_CONTACT_B
AI_CONTACT_B:  /* the second car's */
    .space 0x1C
    .global GROUND_FRONT_A
GROUND_FRONT_A:  /* ground under a wheel, 20 bytes a player */
    .space 0x28
    .global GROUND_REAR_A
GROUND_REAR_A:
    .space 0x28
    .global GROUND_FRONT_B
GROUND_FRONT_B:
    .space 0x28
    .global GROUND_REAR_B
GROUND_REAR_B:
    .space 0x28
    .global PIT_PLACE
PIT_PLACE:  /* where pit_in_step brings the car, x y z a player */
    .space 0x18
    .global ATTRACT_TASK
ATTRACT_TASK:  /* CCE's attract: its task */
    .space 0x60
    .global AI_DETAIL_TURN
AI_DETAIL_TURN:  /* a byte per level of detail: flips from car to car, to share them between the CPUs */
    .space 0x8
    .global AI_CARS_FIRST
AI_CARS_FIRST:  /* pointer to the first of the computer's cars still running */
    .space 0x4
    .global AI_CAR_COUNT
AI_CAR_COUNT:
    .space 0x1
    .global AI_CARS_DONE
AI_CARS_DONE:  /* how many of them have finished */
    .space 0x1
    .global AI_CARS_ORDER
AI_CARS_ORDER:  /* their numbers in the order they are in */
    .space 0x32
    .global AI_PATH_1
AI_PATH_1:  /* pointer into OTLINEn.BIN: its first part, 24 bytes a point */
    .space 0x4
    .global AI_POINT_SECTORS
AI_POINT_SECTORS:  /* its second: the sector of each point, a byte */
    .space 0x4
    .global AI_PATH_2
AI_PATH_2:  /* its third */
    .space 0x4
    .global AI_PATH_RUN
AI_PATH_RUN:  /* its sixth: the path ai_cars_setup writes for this race's level */
    .space 0x4
    .global AI_PATH_3
AI_PATH_3:  /* its fifth */
    .space 0x4
    .global AI_PATH_4
AI_PATH_4:  /* its fourth; nothing reads the pointer */
    .space 0x4
    .global LAP_SECTORS
LAP_SECTORS:  /* sectors in the lap, from 1 */
    .space 0x4
    .global AI_GROUND_SECTORS
AI_GROUND_SECTORS:  /* two words: the sectors where a computer's car changes to the other part of the ground's list */
    .space 0x4
    .global AI_STEER_LIMITS
AI_STEER_LIMITS:  /* pointer to the level's table of ai_steer_step */
    .space 0x4
    .global AI_PLACE_WAS
AI_PLACE_WAS:  /* the player's place when ai_car_sounds last looked */
    .space 0x1
    .global AI_DRAW_ALL
AI_DRAW_ALL:  /* IS_REPLAY at the start: 1 draws the cars that are far from the player too */
    .space 0x3
    .global AI_SOUND_CAR
AI_SOUND_CAR:  /* linked race: pointer to this console's car */
    .space 0x4
    .global AI_LEVEL
AI_LEVEL:  /* the level: 002FC39A, 1 in a linked race */
    .space 0x1
    .global AI_RACE_TYPE
AI_RACE_TYPE:  /* the race type: 002FC234, 0 in a linked race */
    .space 0x3
    .global AI_CARS_DRAWN
AI_CARS_DRAWN:  /* how many cars were drawn at each of 3 details, 3 bytes a CPU: sectors_to_draw draws fewer sectors the more there are */
    .space 0x8
    .global PUFFS
PUFFS:  /* player 1's eight dust puffs, 68 bytes each */
    .space 0x220
    .global PUFFS_2
PUFFS_2:  /* player 2's */
    .space 0x220
    .global COURSE_TICKS
COURSE_TICKS:  /* ticks since the race began: everything that turns or blinks goes by it */
    .space 0x4
    .global COURSE_OBJECT_TICKS
COURSE_OBJECT_TICKS:  /* course_objects_step's own count of the ticks it ran */
    .space 0x4
    .global SLOT_MACHINE
SLOT_MACHINE:  /* Three Seven's: three reels, reels stopped, 1 the 777 has been paid, 1 the stop has sounded, the reels' 256ths */
    .space 0xA
    .global COURSE_0_WHEEL_SECTOR
COURSE_0_WHEEL_SECTOR:  /* the sector of Three Seven's turning wheel */
    .space 0x1
    .global COURSE_0_SPINNER_SECTOR
COURSE_0_SPINNER_SECTOR:  /* the sector of its other turning thing */
    .space 0x1
    .global COURSE_PICTURE_TICKS
COURSE_PICTURE_TICKS:  /* course_picture_step's, 0 to 11 */
    .space 0x1
    .global COURSE_1_WHEEL_SECTORS
COURSE_1_WHEEL_SECTORS:  /* a byte for each of Dinosaur Canyon's 14 turning things */
    .space 0xF
    .global STATUE
STATUE:  /* Seaside Galaxy's statue: x y z, its angles about x and y, sector; at +14 its step, 1 on its head, 1 a player was near */
    .space 0x10
    .global STATUE_SECTOR
STATUE_SECTOR:  /* STATUE + 10: its sector */
    .space 0x8
    .global TRAIN_PLACE
TRAIN_PLACE:  /* where the train of course 3 (0 to 719) or 4 (0 to 359) is */
    .space 0x4
    .global BIG_WHEEL
BIG_WHEEL:  /* course 3's big wheel: x y z, angle, speed */
    .space 0x10
    .global BIG_WHEEL_SECTOR
BIG_WHEEL_SECTOR:  /* BIG_WHEEL + 10: its sector */
    .space 0x4
    .global COURSE_3_BIRDS
COURSE_3_BIRDS:  /* course 3's 16 things that course_3_bird draws, 28 bytes each */
    .space 0x1C0
    .global COURSE_3_BIRD_TICKS
COURSE_3_BIRD_TICKS:  /* ticks to the next of them */
    .space 0x4
    .global BALLOONS
BALLOONS:  /* course 4's seven things in the air, 12 bytes each */
    .space 0x54
    .global COURSE_RANDOM
COURSE_RANDOM:  /* course_objects_step's random number, from 12345678 */
    .space 0x4
/* From here to TWO_CARS the variables stand apart, at 06066000: they leave room for the program's code. Nothing reaches
 * them from a label outside, or what stands outside from one of theirs. */
    .section .far, "aw", @nobits
    .global race_far_ram
race_far_ram:
    .global LOOSE_THINGS
LOOSE_THINGS:  /* what a car can knock over, 40 bytes each, 35 at most */
    .space 0x578
    .global LOOSE_THING_COUNT
LOOSE_THING_COUNT:  /* how many the course has */
    .space 0x2
    .global LOOSE_THING_HITS
LOOSE_THING_HITS:  /* counts hits, to pick one of the ways to fly */
    .space 0x2
    .global LOOSE_THINGS_SET
LOOSE_THINGS_SET:  /* 1 once they have been turned to the slope they stand on */
    .space 0x4
    .global COURSE_2_ANIMALS
COURSE_2_ANIMALS:  /* Seaside Galaxy's 24 animals, 40 bytes each: 4 on the ground, 20 in the air */
    .space 0x3C0
    .global COURSE_2_FLOCK
COURSE_2_FLOCK:  /* its flock's 20, 40 bytes each */
    .space 0x320
    .global COURSE_2_FLOCK_TICKS
COURSE_2_FLOCK_TICKS:  /* ticks of the flock's way */
    .space 0x2
    .global COURSE_2_FLOCK_COUNT
COURSE_2_FLOCK_COUNT:  /* how many of them to draw */
    .space 0x2
    .global COURSE_2_ANIMALS_NEAR
COURSE_2_ANIMALS_NEAR:  /* 1 when a car is near the animals */
    .space 0x1
    .global COURSE_2_FLOCK_NEAR
COURSE_2_FLOCK_NEAR:  /* 1 when a car is near the flock */
    .space 0x3
    .global PIT_CREW_PLACES
PIT_CREW_PLACES:  /* six places round the car, 16 bytes each, a player */
    .space 0xC0
    .global PIT_CREW
PIT_CREW:  /* three men, 100 bytes each, a player */
    .space 0x258
    .global START_LIGHTS
START_LIGHTS:  /* the start lights, 56 bytes a player */
    .space 0x70
    .balign 4
    .global AI_GLASS_PICTURE
AI_GLASS_PICTURE:  /* the first of the 16 pictures of the computer's cars' windows: CCE's WHEEL_PICTURE, or DUSA's clouds */
    .space 0x4
    .global race_far_ram_end
race_far_ram_end:
/* The course's models stand behind them, on their own: only clear_more_memory clears them, as in CCE. Nothing else
 * reaches them from a label outside, or what stands outside from one of theirs. */
    .global race_model_ram
race_model_ram:
    .global COURSE_MODELS
COURSE_MODELS:  /* where each model of the loaded course lies, by its number in the CSn files (docs/ram_map.md) */
    .space 0x2A4
    .global COURSE_MODEL_A9
COURSE_MODEL_A9:
    .space 0x4
    .global COURSE_MODEL_AA
COURSE_MODEL_AA:
    .space 0x4
    .global COURSE_MODEL_AB
COURSE_MODEL_AB:
    .space 0x4
    .global COURSE_MODEL_AC
COURSE_MODEL_AC:
    .space 0x4
    .global COURSE_MODEL_AD
COURSE_MODEL_AD:
    .space 0x4
    .global COURSE_MODEL_AE
COURSE_MODEL_AE:
    .space 0x4
    .global COURSE_MODEL_AF
COURSE_MODEL_AF:
    .space 0x4
    .global COURSE_MODEL_B0
COURSE_MODEL_B0:
    .space 0x4
    .global COURSE_MODEL_B1
COURSE_MODEL_B1:
    .space 0x4
    .global COURSE_MODEL_B2
COURSE_MODEL_B2:
    .space 0x4
    .global COURSE_MODEL_B3
COURSE_MODEL_B3:
    .space 0x4
    .global COURSE_MODEL_B4
COURSE_MODEL_B4:
    .space 0x4
    .global COURSE_MODEL_B5
COURSE_MODEL_B5:
    .space 0x4
    .global COURSE_MODEL_B6
COURSE_MODEL_B6:
    .space 0x4
    .global COURSE_MODEL_B7
COURSE_MODEL_B7:
    .space 0x4
    .global COURSE_MODEL_B8
COURSE_MODEL_B8:
    .space 0x4
    .global COURSE_MODEL_B9
COURSE_MODEL_B9:
    .space 0x4
    .global COURSE_MODEL_BA
COURSE_MODEL_BA:
    .space 0x8
    .global COURSE_MODEL_BC
COURSE_MODEL_BC:
    .space 0x4
    .global COURSE_MODEL_BD
COURSE_MODEL_BD:
    .space 0x4
    .global COURSE_MODEL_BE
COURSE_MODEL_BE:
    .space 0x4
    .global COURSE_MODEL_BF
COURSE_MODEL_BF:
    .space 0x4
    .global COURSE_MODEL_C0
COURSE_MODEL_C0:
    .space 0x4
    .global COURSE_MODEL_C1
COURSE_MODEL_C1:
    .space 0x20C
    .global COURSE_MODEL_144
COURSE_MODEL_144:
    .space 0x4
    .global COURSE_MODEL_145
COURSE_MODEL_145:
    .space 0x4
    .global COURSE_MODEL_146
COURSE_MODEL_146:
    .space 0x4
    .global COURSE_MODEL_147
COURSE_MODEL_147:
    .space 0x4
    .global COURSE_MODEL_148
COURSE_MODEL_148:
    .space 0x4
    .global COURSE_MODEL_149
COURSE_MODEL_149:
    .space 0x4
    .global COURSE_MODEL_14A
COURSE_MODEL_14A:
    .space 0x4
    .global COURSE_MODEL_14B
COURSE_MODEL_14B:
    .space 0x4
    .global COURSE_MODEL_14C
COURSE_MODEL_14C:
    .space 0x4
    .global COURSE_MODEL_14D
COURSE_MODEL_14D:
    .space 0x4
    .global COURSE_MODEL_14E
COURSE_MODEL_14E:
    .space 0x4
    .global COURSE_MODEL_14F
COURSE_MODEL_14F:
    .space 0x4
    .global COURSE_MODEL_150
COURSE_MODEL_150:
    .space 0x4
    .global COURSE_MODEL_151
COURSE_MODEL_151:
    .space 0x4
    .global COURSE_MODEL_152
COURSE_MODEL_152:
    .space 0x4
    .global COURSE_MODEL_153
COURSE_MODEL_153:
    .space 0x4
    .global COURSE_MODEL_154
COURSE_MODEL_154:
    .space 0x4
    .global COURSE_MODEL_155
COURSE_MODEL_155:
    .space 0x4
    .global COURSE_MODEL_156
COURSE_MODEL_156:
    .space 0x4
    .global COURSE_MODEL_157
COURSE_MODEL_157:
    .space 0x4
    .global COURSE_MODEL_158
COURSE_MODEL_158:
    .space 0x4
    .global COURSE_MODEL_159
COURSE_MODEL_159:
    .space 0x4
    .global COURSE_MODEL_15A
COURSE_MODEL_15A:
    .space 0x4
    .global COURSE_MODEL_15B
COURSE_MODEL_15B:
    .space 0x4
    .global COURSE_MODEL_15C
COURSE_MODEL_15C:
    .space 0x4
    .global COURSE_MODEL_15D
COURSE_MODEL_15D:
    .space 0x4
    .global COURSE_MODEL_15E
COURSE_MODEL_15E:
    .space 0x4
    .global COURSE_MODEL_15F
COURSE_MODEL_15F:
    .space 0x4
    .global COURSE_MODEL_160
COURSE_MODEL_160:
    .space 0x4
    .global COURSE_MODEL_161
COURSE_MODEL_161:
    .space 0x4
    .global COURSE_MODEL_162
COURSE_MODEL_162:
    .space 0x4
    .global COURSE_MODEL_163
COURSE_MODEL_163:
    .space 0x4
    .global COURSE_MODEL_164
COURSE_MODEL_164:
    .space 0x4
    .global COURSE_MODEL_165
COURSE_MODEL_165:
    .space 0x4
    .global COURSE_MODEL_166
COURSE_MODEL_166:
    .space 0x4
    .global COURSE_MODEL_167
COURSE_MODEL_167:
    .space 0x4
    .global COURSE_MODEL_168
COURSE_MODEL_168:
    .space 0x4
    .global COURSE_MODEL_169
COURSE_MODEL_169:
    .space 0x4
    .global COURSE_MODEL_16A
COURSE_MODEL_16A:
    .space 0x4
    .global COURSE_MODEL_16B
COURSE_MODEL_16B:
    .space 0x4
    .global COURSE_MODEL_16C
COURSE_MODEL_16C:
    .space 0x4
    .global COURSE_MODEL_16D
COURSE_MODEL_16D:
    .space 0x4
    .global COURSE_MODEL_16E
COURSE_MODEL_16E:
    .space 0x4
    .global COURSE_MODEL_16F
COURSE_MODEL_16F:
    .space 0x4
    .global COURSE_MODEL_170
COURSE_MODEL_170:
    .space 0x4
    .global COURSE_MODEL_171
COURSE_MODEL_171:
    .space 0x4
    .global COURSE_MODEL_172
COURSE_MODEL_172:
    .space 0x4
    .global COURSE_MODEL_173
COURSE_MODEL_173:
    .space 0x4
    .global COURSE_MODEL_174
COURSE_MODEL_174:
    .space 0x4
    .global COURSE_MODEL_175
COURSE_MODEL_175:
    .space 0x4
    .global COURSE_MODEL_176
COURSE_MODEL_176:
    .space 0x4
    .global COURSE_MODEL_177
COURSE_MODEL_177:
    .space 0x4
    .global COURSE_MODEL_178
COURSE_MODEL_178:
    .space 0x4
    .global COURSE_MODEL_179
COURSE_MODEL_179:
    .space 0x4
    .global COURSE_MODEL_17A
COURSE_MODEL_17A:
    .space 0x4
    .global COURSE_MODEL_17B
COURSE_MODEL_17B:
    .space 0x4
    .global COURSE_MODEL_17C
COURSE_MODEL_17C:
    .space 0x4
    .global COURSE_MODEL_17D
COURSE_MODEL_17D:
    .space 0x4
    .global COURSE_MODEL_17E
COURSE_MODEL_17E:
    .space 0x4
    .global COURSE_MODEL_17F
COURSE_MODEL_17F:
    .space 0x4
    .global COURSE_MODEL_180
COURSE_MODEL_180:
    .space 0x4
    .global COURSE_MODEL_181
COURSE_MODEL_181:
    .space 0x4
    .global COURSE_MODEL_182
COURSE_MODEL_182:
    .space 0x4
    .global COURSE_MODEL_183
COURSE_MODEL_183:
    .space 0x4
    .global COURSE_MODEL_184
COURSE_MODEL_184:
    .space 0x418
    .global COURSE_MODEL_28A
COURSE_MODEL_28A:
    .space 0x4
    .global COURSE_MODEL_28B
COURSE_MODEL_28B:
    .space 0x4
    .global COURSE_MODEL_28C
COURSE_MODEL_28C:
    .space 0x4
    .global COURSE_MODEL_28D
COURSE_MODEL_28D:
    .space 0x268
    .global COURSE_MODEL_327
COURSE_MODEL_327:
    .space 0x4
    .global COURSE_MODEL_328
COURSE_MODEL_328:
    .space 0x4
    .global COURSE_MODEL_329
COURSE_MODEL_329:
    .space 0x4
    .global COURSE_MODEL_32A
COURSE_MODEL_32A:
    .space 0x200
    .global COURSE_MODEL_3AA
COURSE_MODEL_3AA:
    .space 0x4
    .global COURSE_MODEL_3AB
COURSE_MODEL_3AB:
    .space 0x4
    .global COURSE_MODEL_3AC
COURSE_MODEL_3AC:
    .space 0x4
    .global COURSE_MODEL_3AD
COURSE_MODEL_3AD:
    .space 0x2A4
    .global COURSE_MODEL_456
COURSE_MODEL_456:
    .space 0x4
    .global COURSE_MODEL_457
COURSE_MODEL_457:
    .space 0x4
    .global COURSE_MODEL_458
COURSE_MODEL_458:
    .space 0x4
    .global COURSE_MODEL_459
COURSE_MODEL_459:
    .space 0x20C
    .global COURSE_MODEL_4DC
COURSE_MODEL_4DC:
    .space 0x4
    .global COURSE_MODEL_4DD
COURSE_MODEL_4DD:
    .space 0x4
    .global COURSE_MODEL_4DE
COURSE_MODEL_4DE:
    .space 0x4
    .global COURSE_MODEL_4DF
COURSE_MODEL_4DF:
    .space 0x418
    .global COURSE_MODEL_5E5
COURSE_MODEL_5E5:
    .space 0x4
    .global COURSE_MODEL_5E6
COURSE_MODEL_5E6:
    .space 0x4
    .global COURSE_MODEL_5E7
COURSE_MODEL_5E7:
    .space 0x4
    .global COURSE_MODEL_5E8
COURSE_MODEL_5E8:
    .space 0x268
    .global COURSE_MODEL_682
COURSE_MODEL_682:
    .space 0x4
    .global COURSE_MODEL_683
COURSE_MODEL_683:
    .space 0x4
    .global COURSE_MODEL_684
COURSE_MODEL_684:
    .space 0x4
    .global COURSE_MODEL_685
COURSE_MODEL_685:
    .space 0x200
    .global COURSE_MODEL_705
COURSE_MODEL_705:
    .space 0x1C
    .global COURSE_MODEL_70C
COURSE_MODEL_70C:
    .space 0x4
    .global COURSE_MODEL_70D
COURSE_MODEL_70D:
    .space 0x4
    .balign 4
    .global race_model_ram_end
race_model_ram_end:
    .section .bss
    .global TWO_CARS
TWO_CARS:  /* 1: in one-player, a second car runs and is drawn. car_from_autopilot moves it from a recording: the ghost */
    .space 0x1
    .global PLAYER_CONFIG
PLAYER_CONFIG:  /* 6 bytes a player: key type, car, handling, gearbox, mirrored, controller id */
    .space 0x1
    .global PLAYER_CONFIG_CAR
PLAYER_CONFIG_CAR:  /* PLAYER_CONFIG + 1: the car */
    .space 0x2
    .global PLAYER_CONFIG_GEARBOX
PLAYER_CONFIG_GEARBOX:  /* PLAYER_CONFIG + 3: the gearbox */
    .space 0x2
    .global PLAYER_CONFIG_PAD
PLAYER_CONFIG_PAD:  /* PLAYER_CONFIG + 5: the controller's id */
    .space 0x1
    .global PLAYER_CONFIG_2
PLAYER_CONFIG_2:  /* player 2's */
    .space 0x9
    .global RECORDING
RECORDING:  /* pointer to the next byte of the recording at 00200000; 0 when it is full */
    .space 0x4
    .global GHOST_RECORDING
GHOST_RECORDING:  /* pointer to the ghost's recording */
    .space 0x4
    .global GHOST_NEXT
GHOST_NEXT:  /* pointer to its next byte */
    .space 0x4
    .global PAD_WAS
PAD_WAS:  /* a player's pad as last recorded, 12 bytes each */
    .space 0x18
    .global GHOST_PAD_WAS
GHOST_PAD_WAS:  /* the ghost's, 12 bytes */
    .space 0xC
    .global PAD_COPIES
PAD_COPIES:  /* 12 bytes a player: the pad the race reads */
    .space 0xA
    .global PAD_COPIES_LAST
PAD_COPIES_LAST:  /* PAD_COPIES + A */
    .space 0x2
    .global PAD_COPIES_2
PAD_COPIES_2:  /* player 2's; the ghost's in time attack */
    .space 0xC
    .global MASTER_MATRICES
MASTER_MATRICES:  /* the master CPU's stack of matrices, 48 bytes each */
    .space 0x400
    .global SLAVE_MATRICES
SLAVE_MATRICES:  /* the slave CPU's */
    .space 0x3C0
    .global SLAVE_MODEL_JOBS
SLAVE_MODEL_JOBS:  /* only unused_draw_model_on_slave had it: the first 0x20 of its 0x40 bytes */
    .space 0x20
    .global COACH
COACH:  /* ours, in the last 0x20 of them: what the coach has to remember (sound/coach.c) */
    .space 0x20
    .global VDP1_LIST_ENDS
VDP1_LIST_ENDS:  /* two pointers: the end of this frame's list and of the last one's */
    .space 0x4
    .global VDP1_NEXT
VDP1_NEXT:  /* pointer to where the next VDP1 command goes */
    .space 0x4
    .global VDP1_IS_SPLIT
VDP1_IS_SPLIT:  /* 1: the list is for two views */
    .space 0x4
    .global MODEL_SPACE
MODEL_SPACE:  /* where the next model file is unpacked, from 06069000 */
    .space 0x4
    .global TEXTURE_SPACE
TEXTURE_SPACE:  /* where the next texture file is unpacked, from 25C10100 */
    .space 0x4
    .global COURSE
COURSE:  /* 0 Three Seven, 1 Dinosaur Canyon, 2 Seaside Galaxy, 3 and 4 CCE's */
    .space 0x1
    .global COURSE_OBJECTS_LOADED
COURSE_OBJECTS_LOADED:  /* race_load sets it to 1; everything about the moving things asks for it */
    .space 0x1
    .global CARS_PLAYED
CARS_PLAYED:  /* how many players' cars there are, 1 or 2 */
    .space 0x1
    .global IS_REPLAY
IS_REPLAY:
    .space 0x1
    .global AUTOPILOT_ON
AUTOPILOT_ON:  /* 1 in the attract and the ending: no pad is read or recorded */
    .space 0x1
    .global VIEW_MIRRORED
VIEW_MIRRORED:  /* not 0: draw_view flips the picture left to right; from the save byte 002FD728 at load */
    .space 0x1
    .global RACE_STATE
RACE_STATE:  /* a byte per player: 0 rolling start, 1 racing, 3 goal, 6 results, 8 ending */
    .space 0x1
    .global PAUSE_LEFT
PAUSE_LEFT:  /* only pause_step writes it: 0 when the race is left */
    .space 0x1
    .global BACKGROUND_CHOICE
BACKGROUND_CHOICE:  /* the far background: 0 the course's, 1 to 5 by a button held while loading */
    .space 0x1
    .global RACE_PHASE
RACE_PHASE:  /* race_frame's: 1 or 2 load, 3 start, 4 race, 5 to 8 leaving */
    .space 0x1
    .global TWO_PLAYER
TWO_PLAYER:  /* 1 in two-player */
    .space 0x1
    .global LINK_CHECKED
LINK_CHECKED:  /* 1: race_frame looks whether the link still stands */
    .space 0x1
    .global LINK_MESSAGE_LOADED
LINK_MESSAGE_LOADED:  /* 1: XBERR.BIN is at 002BB000 */
    .space 0x1
    .global LAPS_COUNT
LAPS_COUNT:  /* always 1: race_frame ends the race at the last lap */
    .space 0x1
    .global START_IS_SHOWN
START_IS_SHOWN:  /* always 1: race_start goes through the start */
    .space 0x2
    .global SECTOR_MASK
SECTOR_MASK:  /* the course's highest sector; sectors are counted round with it */
    .space 0x2
    .global SECTOR_MAX
SECTOR_MAX:  /* how many entries the sector map has, less 1 */
    .space 0x2
    .global SECTOR_MAP
SECTOR_MAP:  /* pointer to the course's blocks */
    .space 0x4
    .global COURSE_ORIGIN
COURSE_ORIGIN:  /* two words: what block_at adds to a place's x and z */
    .space 0x4
    .global LINK_GEARBOXES
LINK_GEARBOXES:  /* linked race: a byte per console, bits 0 and 1 of what it sent; the gearbox and the handling */
    .space 0x2
    .global LINK_PAD_TYPES
LINK_PAD_TYPES:  /* linked race: a byte per console: the key type */
    .space 0x2
    .global PLAYER_CAR_MODELS
PLAYER_CAR_MODELS:  /* 8 pointers to models a player: body, wheels and more */
    .space 0x40
    .global AI_CARS_WITH_BODY
AI_CARS_WITH_BODY:  /* the computer's cars from this number on use the first body */
    .space 0x4
    .global PLAYER_WHEEL_TEXTURES
PLAYER_WHEEL_TEXTURES:  /* a pointer per player to the texture record of the car's windows (not its wheels), whose picture scrolls */
    .space 0x8
    .global AI_WHEEL_TEXTURE
AI_WHEEL_TEXTURE:  /* the same for the computer's cars */
    .space 0x4
    .global WHEEL_PICTURE
WHEEL_PICTURE:  /* the first of the windows' 16 pictures, 2 rows apart in one of 62 rows */
    .space 0x2
    .global SHARED_CAR_PICTURES
SHARED_CAR_PICTURES:  /* three pictures that course_objects_step goes through, for a texture of the cars' shared models */
    .space 0x6
    .global CAR_MODELS
CAR_MODELS:  /* the same for the cars */
    .space 0x4
    .global CAR_MODEL_1
CAR_MODEL_1:
    .space 0x4
    .global CAR_MODEL_2
CAR_MODEL_2:
    .space 0x4
    .global CAR_MODEL_3
CAR_MODEL_3:
    .space 0x4
    .global CAR_MODEL_4
CAR_MODEL_4:
    .space 0x4
    .global CAR_MODEL_5
CAR_MODEL_5:
    .space 0x4
    .global CAR_MODEL_6
CAR_MODEL_6:
    .space 0x4
    .global CAR_MODEL_7
CAR_MODEL_7:
    .space 0x4
    .global CAR_MODEL_8
CAR_MODEL_8:
    .space 0x4
    .global CAR_MODEL_9
CAR_MODEL_9:
    .space 0x4
    .global CAR_MODEL_A
CAR_MODEL_A:
    .space 0x4
    .global CAR_MODEL_B
CAR_MODEL_B:
    .space 0x4
    .global CAR_MODEL_C
CAR_MODEL_C:
    .space 0x4
    .global CAR_MODEL_D
CAR_MODEL_D:
    .space 0x4
    .global CAR_MODEL_E
CAR_MODEL_E:
    .space 0x4
    .global CAR_MODEL_F
CAR_MODEL_F:
    .space 0x4
    .global CAR_MODEL_10
CAR_MODEL_10:
    .space 0x8
    .global CAR_MODEL_12
CAR_MODEL_12:
    .space 0x4
    .global CAR_MODEL_13
CAR_MODEL_13:
    .space 0x4
    .global CAR_MODEL_14
CAR_MODEL_14:
    .space 0x4
    .global CAR_MODEL_15
CAR_MODEL_15:
    .space 0x4
    .global CAR_MODEL_16
CAR_MODEL_16:
    .space 0x4
    .global CAR_MODEL_17
CAR_MODEL_17:
    .space 0x4
    .global CAR_MODEL_18
CAR_MODEL_18:
    .space 0x4
    .global CAR_MODEL_19
CAR_MODEL_19:
    .space 0x4
    .global CAR_MODEL_1A
CAR_MODEL_1A:
    .space 0x4
    .global CAR_MODEL_1B
CAR_MODEL_1B:
    .space 0x4
    .global CAR_MODEL_1C
CAR_MODEL_1C:
    .space 0x4
    .global CAR_MODEL_1D
CAR_MODEL_1D:
    .space 0x4
    .global CAR_MODEL_1E
CAR_MODEL_1E:
    .space 0x4
    .global CAR_MODEL_1F
CAR_MODEL_1F:
    .space 0x4
    .global CAR_MODEL_20
CAR_MODEL_20:
    .space 0x4
    .global CAR_MODEL_21
CAR_MODEL_21:
    .space 0x4
    .global CAR_MODEL_22
CAR_MODEL_22:
    .space 0x4
    .global CAR_MODEL_23
CAR_MODEL_23:
    .space 0x10
    .global CAR_MODEL_27
CAR_MODEL_27:
    .space 0x4
    .global CAR_MODEL_28
CAR_MODEL_28:
    .space 0x4
    .global CAR_MODEL_29
CAR_MODEL_29:
    .space 0x4
    .global CAR_MODEL_2A
CAR_MODEL_2A:
    .space 0x4
    .global CAR_MODEL_2B
CAR_MODEL_2B:
    .space 0x4
    .global CAR_MODEL_2C
CAR_MODEL_2C:
    .space 0x4
    .global CAR_MODEL_2D
CAR_MODEL_2D:
    .space 0x4
    .global CAR_MODEL_2E
CAR_MODEL_2E:
    .space 0x14
    .global CAR_MODEL_33
CAR_MODEL_33:
    .space 0x4
    .global CAR_MODEL_34
CAR_MODEL_34:
    .space 0x4
    .global CAR_MODEL_35
CAR_MODEL_35:
    .space 0x4
    .global CAR_MODEL_36
CAR_MODEL_36:
    .space 0x4
    .global CAR_MODEL_37
CAR_MODEL_37:
    .space 0x4
    .global CAR_MODEL_38
CAR_MODEL_38:
    .space 0x4
    .global CAR_MODEL_39
CAR_MODEL_39:
    .space 0x4
    .global CAR_MODEL_3A
CAR_MODEL_3A:
    .space 0x10
    .global CAR_MODEL_3E
CAR_MODEL_3E:
    .space 0x4
    .global CAR_MODEL_3F
CAR_MODEL_3F:
    .space 0x1D4
    .global CAR_MODEL_B4
CAR_MODEL_B4:
    .space 0x4
    .global CAR_MODEL_B5
CAR_MODEL_B5:
    .space 0x4
    .global CAR_MODEL_B6
CAR_MODEL_B6:
    .space 0x4
    .global CAR_MODEL_B7
CAR_MODEL_B7:
    .space 0x4
    .global CAR_MODEL_B8
CAR_MODEL_B8:
    .space 0x4
    .global CAR_MODEL_B9
CAR_MODEL_B9:
    .space 0x4
    .global CAR_MODEL_BA
CAR_MODEL_BA:
    .space 0x4
    .global CAR_MODEL_BB
CAR_MODEL_BB:
    .space 0x4
    .global CAR_MODEL_BC
CAR_MODEL_BC:
    .space 0x4
    .global BOARD_DIGITS
BOARD_DIGITS:  /* the order board's 10 places: pointers to their texture records */
    .space 0x28
    .global BOARD_DIGIT_PICTURES
BOARD_DIGIT_PICTURES:  /* the pictures of the digits 0 to 9 */
    .space 0x14
    .global COURSE_0_BLINK_PICTURES
COURSE_0_BLINK_PICTURES:  /* four pictures of Three Seven that course_objects_step goes through */
    .space 0x8
    .global SLOT_PICTURE
SLOT_PICTURE:  /* the first of the slot machine's pictures */
    .space 0x2
    .global COURSE_1_PICTURES
COURSE_1_PICTURES:  /* two texture records that one place of course 1 to 4 changes between */
    .space 0x10
    .global COURSE_1_MOVING_PICTURES
COURSE_1_MOVING_PICTURES:  /* four sets of ten pictures that Dinosaur Canyon goes through */
    .space 0x50
    .global COURSE_PICTURES
COURSE_PICTURES:  /* six pictures that course_picture_step goes through */
    .space 0xC
    .global WIN_PICTURES
WIN_PICTURES:  /* the pictures for WIN_PICTURE */
    .space 0xC
    .global WIN_PICTURES_2
WIN_PICTURES_2:  /* those for 2 */
    .space 0xE
    .global OBJECT_MODELS
OBJECT_MODELS:  /* the same for the things along the course */
    .space 0x4
    .global OBJECT_MODEL_1
OBJECT_MODEL_1:
    .space 0x4
    .global OBJECT_MODEL_2
OBJECT_MODEL_2:
    .space 0x4
    .global OBJECT_MODEL_3
OBJECT_MODEL_3:
    .space 0x4
    .global OBJECT_MODEL_4
OBJECT_MODEL_4:
    .space 0x4
    .global OBJECT_MODEL_5
OBJECT_MODEL_5:
    .space 0x4
    .global OBJECT_MODEL_6
OBJECT_MODEL_6:
    .space 0x4
    .global OBJECT_MODEL_7
OBJECT_MODEL_7:
    .space 0x4
    .global OBJECT_MODEL_8
OBJECT_MODEL_8:
    .space 0x4
    .global OBJECT_MODEL_9
OBJECT_MODEL_9:
    .space 0x4
    .global OBJECT_MODEL_A
OBJECT_MODEL_A:
    .space 0x4
    .global OBJECT_MODEL_B
OBJECT_MODEL_B:
    .space 0x4
    .global OBJECT_MODEL_C
OBJECT_MODEL_C:
    .space 0x4
    .global OBJECT_MODEL_D
OBJECT_MODEL_D:
    .space 0x4
    .global OBJECT_MODEL_E
OBJECT_MODEL_E:
    .space 0x4
    .global OBJECT_MODEL_F
OBJECT_MODEL_F:
    .space 0x4
    .global OBJECT_MODEL_10
OBJECT_MODEL_10:
    .space 0x4
    .global OBJECT_MODEL_11
OBJECT_MODEL_11:
    .space 0x4
    .global OBJECT_MODEL_12
OBJECT_MODEL_12:
    .space 0x4
    .global OBJECT_MODEL_13
OBJECT_MODEL_13:
    .space 0x4
    .global OBJECT_MODEL_14
OBJECT_MODEL_14:
    .space 0x4
    .global OBJECT_MODEL_15
OBJECT_MODEL_15:
    .space 0x4
    .global OBJECT_MODEL_16
OBJECT_MODEL_16:
    .space 0x4
    .global OBJECT_MODEL_17
OBJECT_MODEL_17:
    .space 0x4
    .global OBJECT_MODEL_18
OBJECT_MODEL_18:
    .space 0x4
    .global OBJECT_MODEL_19
OBJECT_MODEL_19:
    .space 0xC
    .global OBJECT_MODEL_1C
OBJECT_MODEL_1C:
    .space 0x4
    .global OBJECT_MODEL_1D
OBJECT_MODEL_1D:
    .space 0x4
    .global OBJECT_MODEL_1E
OBJECT_MODEL_1E:
    .space 0x4
    .global OBJECT_MODEL_1F
OBJECT_MODEL_1F:
    .space 0x4
    .global OBJECT_MODEL_20
OBJECT_MODEL_20:
    .space 0x4
    .global OBJECT_MODEL_21
OBJECT_MODEL_21:
    .space 0x4
    .global OBJECT_MODEL_22
OBJECT_MODEL_22:
    .space 0x4
    .global OBJECT_MODEL_23
OBJECT_MODEL_23:
    .space 0x4
    .global OBJECT_MODEL_24
OBJECT_MODEL_24:
    .space 0x18
    .global OBJECT_MODEL_2A
OBJECT_MODEL_2A:
    .space 0x4
    .global OBJECT_MODEL_2B
OBJECT_MODEL_2B:
    .space 0x4
    .global OBJECT_MODEL_2C
OBJECT_MODEL_2C:
    .space 0x4
    .global OBJECT_MODEL_2D
OBJECT_MODEL_2D:
    .space 0x4
    .global OBJECT_MODEL_2E
OBJECT_MODEL_2E:
    .space 0x4
    .global OBJECT_MODEL_2F
OBJECT_MODEL_2F:
    .space 0x4
    .global OBJECT_MODEL_30
OBJECT_MODEL_30:
    .space 0x4
    .global OBJECT_MODEL_31
OBJECT_MODEL_31:
    .space 0x4
    .global TWEEN_SEEN
TWEEN_SEEN:  /* ours, src/race/race/tween.s: the first camera, the players' cars and the second camera before this step, 20 bytes each */
    .space 0x50
    .global TWEEN_BEFORE
TWEEN_BEFORE:  /* the same before the step before it; right behind TWEEN_SEEN */
    .space 0x50
    .global TWEEN_OWN
TWEEN_OWN:  /* their own places while the view is drawn. With two players the cameras' as they were drawn, after it */
    .space 0x50
    .global TWEEN_CAMERA_AWAY
TWEEN_CAMERA_AWAY:  /* 1: the camera isn't in its own place */
    .space 0x1
    .global TWEEN_AI_STEPPED
TWEEN_AI_STEPPED:  /* 1: the computer's cars have been noted and stepped since this step began */
    .space 0x1
    .global TWEEN_AI_NEW
TWEEN_AI_NEW:  /* right behind it. 1: they were in the step before this one, so their notes are of their last step */
    .space 0x2
    .global TWEEN_AI_SEEN
TWEEN_AI_SEEN:  /* the angles of the computer's cars before their last step, 8 bytes each */
    .space 0x13C
    .global race_ram_end
race_ram_end:
    .text
