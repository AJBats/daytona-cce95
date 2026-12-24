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
    .global DAT_0605160A
DAT_0605160A:
    .space 0x6
    .global DAT_06051610
DAT_06051610:
    .space 0x2
    .global DAT_06051612
DAT_06051612:
    .space 0x1
    .global PAUSED_BY
PAUSED_BY:  /* the player who paused */
    .space 0x1
    .global DAT_06051614
DAT_06051614:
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
    .global DAT_0605161B
DAT_0605161B:
    .space 0x1
    .global CURRENT_PLAYER
CURRENT_PLAYER:  /* the player being run */
    .space 0x1
    .global DAT_0605161D
DAT_0605161D:
    .space 0x35
    .global DAT_06051652
DAT_06051652:
    .space 0x2
    .global DAT_06051654
DAT_06051654:
    .space 0x4
    .global DAT_06051658
DAT_06051658:
    .space 0x4
    .global DAT_0605165C
DAT_0605165C:
    .space 0x8
    .global DAT_06051664
DAT_06051664:
    .space 0x2
    .global DAT_06051666
DAT_06051666:
    .space 0x2
    .global DAT_06051668
DAT_06051668:
    .space 0x2
    .global DAT_0605166A
DAT_0605166A:
    .space 0x2
    .global DAT_0605166C
DAT_0605166C:
    .space 0xC
    .global DAT_06051678
DAT_06051678:
    .space 0x60
    .global DAT_060516D8
DAT_060516D8:
    .space 0x60
    .global DAT_06051738
DAT_06051738:
    .space 0x4
    .global DAT_0605173C
DAT_0605173C:
    .space 0x200
    .global DAT_0605193C
DAT_0605193C:
    .space 0x204
    .global DAT_06051B40
DAT_06051B40:
    .space 0x30
    .global DAT_06051B70
DAT_06051B70:
    .space 0x30
    .global DAT_06051BA0
DAT_06051BA0:
    .space 0x4
    .global DAT_06051BA4
DAT_06051BA4:
    .space 0x1
    .global DAT_06051BA5
DAT_06051BA5:
    .space 0x3
    .global PLAYER_RECORDS
PLAYER_RECORDS:  /* lap records, 0x84 bytes a player */
    .space 0x8
    .global DAT_06051BB0
DAT_06051BB0:
    .space 0x14
    .global DAT_06051BC4
DAT_06051BC4:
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
    .global DAT_06051CB5
DAT_06051CB5:
    .space 0x1
    .global DAT_06051CB6
DAT_06051CB6:
    .space 0x2
    .global RACE_CLOCK
RACE_CLOCK:  /* time left, seconds */
    .space 0x2
    .global DAT_06051CBA
DAT_06051CBA:
    .space 0x1
    .global DAT_06051CBB
DAT_06051CBB:
    .space 0x1
    .global DAT_06051CBC
DAT_06051CBC:
    .space 0x1
    .global DAT_06051CBD
DAT_06051CBD:
    .space 0x1
    .global DAT_06051CBE
DAT_06051CBE:
    .space 0x1
    .global DAT_06051CBF
DAT_06051CBF:
    .space 0x1
    .global DAT_06051CC0
DAT_06051CC0:
    .space 0x1
    .global DAT_06051CC1
DAT_06051CC1:
    .space 0x1
    .global DAT_06051CC2
DAT_06051CC2:
    .space 0x1
    .global DAT_06051CC3
DAT_06051CC3:
    .space 0x5
    .global DAT_06051CC8
DAT_06051CC8:
    .space 0x4
    .global DAT_06051CCC
DAT_06051CCC:
    .space 0x20
    .global DAT_06051CEC
DAT_06051CEC:
    .space 0x1C
    .global DAT_06051D08
DAT_06051D08:
    .space 0x4
    .global DAT_06051D0C
DAT_06051D0C:
    .space 0x4
    .global DAT_06051D10
DAT_06051D10:
    .space 0xF0
    .global DAT_06051E00
DAT_06051E00:
    .space 0xF0
    .global DAT_06051EF0
DAT_06051EF0:
    .space 0x3C
    .global DAT_06051F2C
DAT_06051F2C:
    .space 0x4
    .global DAT_06051F30
DAT_06051F30:
    .space 0x1
    .global DAT_06051F31
DAT_06051F31:
    .space 0x3
    .global DAT_06051F34
DAT_06051F34:
    .space 0x4
    .global DAT_06051F38
DAT_06051F38:
    .space 0x6
    .global DAT_06051F3E
DAT_06051F3E:
    .space 0x1
    .global DAT_06051F3F
DAT_06051F3F:
    .space 0x1
    .global DAT_06051F40
DAT_06051F40:
    .space 0x1
    .global DAT_06051F41
DAT_06051F41:
    .space 0x1
    .global DAT_06051F42
DAT_06051F42:
    .space 0x2
    .global DAT_06051F44
DAT_06051F44:
    .space 0x4
    .global DAT_06051F48
DAT_06051F48:
    .space 0x2
    .global DAT_06051F4A
DAT_06051F4A:
    .space 0x4
    .global DAT_06051F4E
DAT_06051F4E:
    .space 0x6
    .global RACE_PLACE
RACE_PLACE:  /* the player's place, from 1 */
    .space 0x1
    .global FADE_STATE
FADE_STATE:  /* 0 none, 1 a fade runs, 2 set at once */
    .space 0x1
    .global DAT_06051F56
DAT_06051F56:
    .space 0x2
    .global FADE_OFFSETS
FADE_OFFSETS:  /* the colour offsets now */
    .space 0xC
    .global DAT_06051F64
DAT_06051F64:
    .space 0xC
    .global DAT_06051F70
DAT_06051F70:
    .space 0x8
    .global DAT_06051F78
DAT_06051F78:
    .space 0x8
    .global DAT_06051F80
DAT_06051F80:
    .space 0x2
    .global DAT_06051F82
DAT_06051F82:
    .space 0x2
    .global DAT_06051F84
DAT_06051F84:
    .space 0x8
    .global DAT_06051F8C
DAT_06051F8C:
    .space 0x2
    .global DAT_06051F8E
DAT_06051F8E:
    .space 0x2
    .global DAT_06051F90
DAT_06051F90:
    .space 0x1
    .global DAT_06051F91
DAT_06051F91:
    .space 0x1
    .global DAT_06051F92
DAT_06051F92:
    .space 0x2
    .global DAT_06051F94
DAT_06051F94:
    .space 0x1
    .global DAT_06051F95
DAT_06051F95:
    .space 0x1
    .global DAT_06051F96
DAT_06051F96:
    .space 0x1
    .global DAT_06051F97
DAT_06051F97:
    .space 0x6
    .global DAT_06051F9D
DAT_06051F9D:
    .space 0x2
    .global DAT_06051F9F
DAT_06051F9F:
    .space 0x2
    .global DAT_06051FA1
DAT_06051FA1:
    .space 0x1
    .global DAT_06051FA2
DAT_06051FA2:
    .space 0x2
    .global DAT_06051FA4
DAT_06051FA4:
    .space 0x8
    .global CAMERAS
CAMERAS:  /* a camera per player, 0x74 bytes */
    .space 0x4A
    .global DAT_06051FF6
DAT_06051FF6:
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
    .global DAT_060520A4
DAT_060520A4:
    .space 0x7
    .global DAT_060520AB
DAT_060520AB:
    .space 0x2
    .global DAT_060520AD
DAT_060520AD:
    .space 0x2
    .global DAT_060520AF
DAT_060520AF:
    .space 0x3
    .global DAT_060520B2
DAT_060520B2:
    .space 0x2
    .global DAT_060520B4
DAT_060520B4:
    .space 0x4
    .global DAT_060520B8
DAT_060520B8:
    .space 0x2
    .global START_COUNTDOWN
START_COUNTDOWN:  /* ticks to GO */
    .space 0x4
    .global DAT_060520BE
DAT_060520BE:
    .space 0x2
    .global DAT_060520C0
DAT_060520C0:
    .space 0x2
    .global DAT_060520C2
DAT_060520C2:
    .space 0x4
    .global DAT_060520C6
DAT_060520C6:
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
    .global DAT_060520CD
DAT_060520CD:
    .space 0x3
    .global DAT_060520D0
DAT_060520D0:
    .space 0x1
    .global DAT_060520D1
DAT_060520D1:
    .space 0x3
    .global DAT_060520D4
DAT_060520D4:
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
    .global DAT_060520DC
DAT_060520DC:
    .space 0x4
    .global DAT_060520E0
DAT_060520E0:
    .space 0x4
    .global DAT_060520E4
DAT_060520E4:
    .space 0x4
    .global DAT_060520E8
DAT_060520E8:
    .space 0x4
    .global DAT_060520EC
DAT_060520EC:
    .space 0x4
    .global DAT_060520F0
DAT_060520F0:
    .space 0x1
    .global DAT_060520F1
DAT_060520F1:
    .space 0x1
    .global DAT_060520F2
DAT_060520F2:
    .space 0x1
    .global DAT_060520F3
DAT_060520F3:
    .space 0x1
    .global DAT_060520F4
DAT_060520F4:
    .space 0x2
    .global DAT_060520F6
DAT_060520F6:
    .space 0x50
    .global DAT_06052146
DAT_06052146:
    .space 0xF2
    .global DAT_06052238
DAT_06052238:
    .space 0x4
    .global DAT_0605223C
DAT_0605223C:
    .space 0x1
    .global DAT_0605223D
DAT_0605223D:
    .space 0x3
    .global DAT_06052240
DAT_06052240:
    .space 0x4
    .global DAT_06052244
DAT_06052244:
    .space 0x4
    .global DAT_06052248
DAT_06052248:
    .space 0x4
    .global CARS
CARS:  /* the players' cars, 0x1D8 bytes each */
    .space 0xD4
    .global DAT_06052320
DAT_06052320:
    .space 0xA0
    .global DAT_060523C0
DAT_060523C0:
    .space 0x1
    .global DAT_060523C1
DAT_060523C1:
    .space 0x2F
    .global DAT_060523F0
DAT_060523F0:
    .space 0x26
    .global DAT_06052416
DAT_06052416:
    .space 0xE
    .global CAR_2
CAR_2:
    .space 0x1D8
    .global DAT_060525FC
DAT_060525FC:
    .space 0x28
    .global DAT_06052624
DAT_06052624:
    .space 0x28
    .global DAT_0605264C
DAT_0605264C:
    .space 0x28
    .global DAT_06052674
DAT_06052674:
    .space 0x28
    .global DAT_0605269C
DAT_0605269C:
    .space 0x28
    .global DAT_060526C4
DAT_060526C4:
    .space 0x28
    .global DAT_060526EC
DAT_060526EC:
    .space 0x28
    .global DAT_06052714
DAT_06052714:
    .space 0x28
    .global DAT_0605273C
DAT_0605273C:
    .space 0x50
    .global DAT_0605278C
DAT_0605278C:
    .space 0x40
    .global DAT_060527CC
DAT_060527CC:
    .space 0x4
    .global DAT_060527D0
DAT_060527D0:
    .space 0x4
    .global DAT_060527D4
DAT_060527D4:
    .space 0x4
    .global MIRRORED
MIRRORED:  /* a byte per player: the course is mirrored */
    .space 0x4
    .global LAST_POSITIONS
LAST_POSITIONS:  /* each car's last position with a course under it, 20 bytes a player */
    .space 0x28
    .global DAT_06052804
DAT_06052804:
    .space 0x30
    .global CONTACT_CAR
CONTACT_CAR:  /* what a contact does to the other car */
    .space 0x1C
    .global DAT_06052850
DAT_06052850:
    .space 0x1C
    .global DAT_0605286C
DAT_0605286C:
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
    .global DAT_06052928
DAT_06052928:
    .space 0x18
    .global DAT_06052940
DAT_06052940:
    .space 0x60
    .global DAT_060529A0
DAT_060529A0:
    .space 0x8
    .global DAT_060529A8
DAT_060529A8:
    .space 0x4
    .global AI_CAR_COUNT
AI_CAR_COUNT:
    .space 0x1
    .global DAT_060529AD
DAT_060529AD:
    .space 0x1
    .global DAT_060529AE
DAT_060529AE:
    .space 0x32
    .global DAT_060529E0
DAT_060529E0:
    .space 0x4
    .global DAT_060529E4
DAT_060529E4:
    .space 0x4
    .global DAT_060529E8
DAT_060529E8:
    .space 0x4
    .global DAT_060529EC
DAT_060529EC:
    .space 0x4
    .global DAT_060529F0
DAT_060529F0:
    .space 0x4
    .global DAT_060529F4
DAT_060529F4:
    .space 0x4
    .global DAT_060529F8
DAT_060529F8:
    .space 0x4
    .global DAT_060529FC
DAT_060529FC:
    .space 0x4
    .global DAT_06052A00
DAT_06052A00:
    .space 0x4
    .global DAT_06052A04
DAT_06052A04:
    .space 0x1
    .global DAT_06052A05
DAT_06052A05:
    .space 0x3
    .global DAT_06052A08
DAT_06052A08:
    .space 0x4
    .global DAT_06052A0C
DAT_06052A0C:
    .space 0x1
    .global DAT_06052A0D
DAT_06052A0D:
    .space 0x3
    .global DAT_06052A10
DAT_06052A10:
    .space 0x8
    .global DAT_06052A18
DAT_06052A18:
    .space 0x220
    .global DAT_06052C38
DAT_06052C38:
    .space 0x220
    .global DAT_06052E58
DAT_06052E58:
    .space 0x4
    .global DAT_06052E5C
DAT_06052E5C:
    .space 0x4
    .global DAT_06052E60
DAT_06052E60:
    .space 0x6
    .global DAT_06052E66
DAT_06052E66:
    .space 0x1
    .global DAT_06052E67
DAT_06052E67:
    .space 0x1
    .global DAT_06052E68
DAT_06052E68:
    .space 0x1
    .global DAT_06052E69
DAT_06052E69:
    .space 0xF
    .global DAT_06052E78
DAT_06052E78:
    .space 0x10
    .global DAT_06052E88
DAT_06052E88:
    .space 0x8
    .global DAT_06052E90
DAT_06052E90:
    .space 0x4
    .global DAT_06052E94
DAT_06052E94:
    .space 0x10
    .global DAT_06052EA4
DAT_06052EA4:
    .space 0x4
    .global DAT_06052EA8
DAT_06052EA8:
    .space 0x1C0
    .global DAT_06053068
DAT_06053068:
    .space 0x4
    .global DAT_0605306C
DAT_0605306C:
    .space 0x54
    .global DAT_060530C0
DAT_060530C0:
    .space 0x4
    .global DAT_060530C4
DAT_060530C4:
    .space 0x578
    .global DAT_0605363C
DAT_0605363C:
    .space 0x2
    .global DAT_0605363E
DAT_0605363E:
    .space 0x2
    .global DAT_06053640
DAT_06053640:
    .space 0x4
    .global DAT_06053644
DAT_06053644:
    .space 0x3C0
    .global DAT_06053A04
DAT_06053A04:
    .space 0x320
    .global DAT_06053D24
DAT_06053D24:
    .space 0x2
    .global DAT_06053D26
DAT_06053D26:
    .space 0x2
    .global DAT_06053D28
DAT_06053D28:
    .space 0x1
    .global DAT_06053D29
DAT_06053D29:
    .space 0x3
    .global DAT_06053D2C
DAT_06053D2C:
    .space 0xC0
    .global DAT_06053DEC
DAT_06053DEC:
    .space 0x258
    .global DAT_06054044
DAT_06054044:
    .space 0x70
    .global TWO_CARS
TWO_CARS:  /* 1: in one-player, a second car runs and is drawn. car_from_autopilot moves it from a recording: the ghost */
    .space 0x1
    .global PLAYER_CONFIG
PLAYER_CONFIG:  /* 6 bytes a player: key type, car, handling, gearbox, mirrored, controller id */
    .space 0x1
    .global DAT_060540B6
DAT_060540B6:
    .space 0x2
    .global DAT_060540B8
DAT_060540B8:
    .space 0x2
    .global DAT_060540BA
DAT_060540BA:
    .space 0x1
    .global DAT_060540BB
DAT_060540BB:
    .space 0x9
    .global DAT_060540C4
DAT_060540C4:
    .space 0x4
    .global DAT_060540C8
DAT_060540C8:
    .space 0x4
    .global DAT_060540CC
DAT_060540CC:
    .space 0x4
    .global DAT_060540D0
DAT_060540D0:
    .space 0x18
    .global DAT_060540E8
DAT_060540E8:
    .space 0xC
    .global PAD_COPIES
PAD_COPIES:  /* 12 bytes a player: the pad the race reads */
    .space 0xA
    .global DAT_060540FE
DAT_060540FE:
    .space 0x2
    .global DAT_06054100
DAT_06054100:
    .space 0xC
    .global DAT_0605410C
DAT_0605410C:
    .space 0x400
    .global DAT_0605450C
DAT_0605450C:
    .space 0x3C0
    .global DAT_060548CC
DAT_060548CC:
    .space 0x40
    .global DAT_0605490C
DAT_0605490C:
    .space 0x4
    .global DAT_06054910
DAT_06054910:
    .space 0x4
    .global DAT_06054914
DAT_06054914:
    .space 0x4
    .global DAT_06054918
DAT_06054918:
    .space 0x4
    .global DAT_0605491C
DAT_0605491C:
    .space 0x4
    .global COURSE
COURSE:  /* 0 Three Seven, 1 Dinosaur Canyon, 2 Seaside Galaxy, 3 and 4 CCE's */
    .space 0x1
    .global DAT_06054921
DAT_06054921:
    .space 0x1
    .global DAT_06054922
DAT_06054922:
    .space 0x1
    .global IS_REPLAY
IS_REPLAY:
    .space 0x1
    .global DAT_06054924
DAT_06054924:
    .space 0x1
    .global VIEW_MIRRORED
VIEW_MIRRORED:  /* not 0: draw_view flips the picture left to right; from the save byte 002FD728 at load */
    .space 0x1
    .global RACE_STATE
RACE_STATE:  /* a byte per player: 0 rolling start, 1 racing, 3 goal, 6 results, 8 ending */
    .space 0x1
    .global DAT_06054927
DAT_06054927:
    .space 0x1
    .global DAT_06054928
DAT_06054928:
    .space 0x1
    .global RACE_PHASE
RACE_PHASE:  /* race_frame's: 1 or 2 load, 3 start, 4 race, 5 to 8 leaving */
    .space 0x1
    .global TWO_PLAYER
TWO_PLAYER:  /* 1 in two-player */
    .space 0x1
    .global DAT_0605492B
DAT_0605492B:
    .space 0x1
    .global DAT_0605492C
DAT_0605492C:
    .space 0x1
    .global DAT_0605492D
DAT_0605492D:
    .space 0x1
    .global DAT_0605492E
DAT_0605492E:
    .space 0x2
    .global DAT_06054930
DAT_06054930:
    .space 0x2
    .global DAT_06054932
DAT_06054932:
    .space 0x2
    .global SECTOR_MAP
SECTOR_MAP:  /* pointer to the course's blocks */
    .space 0x4
    .global DAT_06054938
DAT_06054938:
    .space 0x4
    .global DAT_0605493C
DAT_0605493C:
    .space 0x2
    .global DAT_0605493E
DAT_0605493E:
    .space 0x2
    .global DAT_06054940
DAT_06054940:
    .space 0x2A4
    .global DAT_06054BE4
DAT_06054BE4:
    .space 0x4
    .global DAT_06054BE8
DAT_06054BE8:
    .space 0x4
    .global DAT_06054BEC
DAT_06054BEC:
    .space 0x4
    .global DAT_06054BF0
DAT_06054BF0:
    .space 0x4
    .global DAT_06054BF4
DAT_06054BF4:
    .space 0x4
    .global DAT_06054BF8
DAT_06054BF8:
    .space 0x4
    .global DAT_06054BFC
DAT_06054BFC:
    .space 0x4
    .global DAT_06054C00
DAT_06054C00:
    .space 0x4
    .global DAT_06054C04
DAT_06054C04:
    .space 0x4
    .global DAT_06054C08
DAT_06054C08:
    .space 0x4
    .global DAT_06054C0C
DAT_06054C0C:
    .space 0x4
    .global DAT_06054C10
DAT_06054C10:
    .space 0x4
    .global DAT_06054C14
DAT_06054C14:
    .space 0x4
    .global DAT_06054C18
DAT_06054C18:
    .space 0x4
    .global DAT_06054C1C
DAT_06054C1C:
    .space 0x4
    .global DAT_06054C20
DAT_06054C20:
    .space 0x4
    .global DAT_06054C24
DAT_06054C24:
    .space 0x4
    .global DAT_06054C28
DAT_06054C28:
    .space 0x8
    .global DAT_06054C30
DAT_06054C30:
    .space 0x4
    .global DAT_06054C34
DAT_06054C34:
    .space 0x4
    .global DAT_06054C38
DAT_06054C38:
    .space 0x4
    .global DAT_06054C3C
DAT_06054C3C:
    .space 0x4
    .global DAT_06054C40
DAT_06054C40:
    .space 0x4
    .global DAT_06054C44
DAT_06054C44:
    .space 0x20C
    .global DAT_06054E50
DAT_06054E50:
    .space 0x4
    .global DAT_06054E54
DAT_06054E54:
    .space 0x4
    .global DAT_06054E58
DAT_06054E58:
    .space 0x4
    .global DAT_06054E5C
DAT_06054E5C:
    .space 0x4
    .global DAT_06054E60
DAT_06054E60:
    .space 0x4
    .global DAT_06054E64
DAT_06054E64:
    .space 0x4
    .global DAT_06054E68
DAT_06054E68:
    .space 0x4
    .global DAT_06054E6C
DAT_06054E6C:
    .space 0x4
    .global DAT_06054E70
DAT_06054E70:
    .space 0x4
    .global DAT_06054E74
DAT_06054E74:
    .space 0x4
    .global DAT_06054E78
DAT_06054E78:
    .space 0x4
    .global DAT_06054E7C
DAT_06054E7C:
    .space 0x4
    .global DAT_06054E80
DAT_06054E80:
    .space 0x4
    .global DAT_06054E84
DAT_06054E84:
    .space 0x4
    .global DAT_06054E88
DAT_06054E88:
    .space 0x4
    .global DAT_06054E8C
DAT_06054E8C:
    .space 0x4
    .global DAT_06054E90
DAT_06054E90:
    .space 0x4
    .global DAT_06054E94
DAT_06054E94:
    .space 0x4
    .global DAT_06054E98
DAT_06054E98:
    .space 0x4
    .global DAT_06054E9C
DAT_06054E9C:
    .space 0x4
    .global DAT_06054EA0
DAT_06054EA0:
    .space 0x4
    .global DAT_06054EA4
DAT_06054EA4:
    .space 0x4
    .global DAT_06054EA8
DAT_06054EA8:
    .space 0x4
    .global DAT_06054EAC
DAT_06054EAC:
    .space 0x4
    .global DAT_06054EB0
DAT_06054EB0:
    .space 0x4
    .global DAT_06054EB4
DAT_06054EB4:
    .space 0x4
    .global DAT_06054EB8
DAT_06054EB8:
    .space 0x4
    .global DAT_06054EBC
DAT_06054EBC:
    .space 0x4
    .global DAT_06054EC0
DAT_06054EC0:
    .space 0x4
    .global DAT_06054EC4
DAT_06054EC4:
    .space 0x4
    .global DAT_06054EC8
DAT_06054EC8:
    .space 0x4
    .global DAT_06054ECC
DAT_06054ECC:
    .space 0x4
    .global DAT_06054ED0
DAT_06054ED0:
    .space 0x4
    .global DAT_06054ED4
DAT_06054ED4:
    .space 0x4
    .global DAT_06054ED8
DAT_06054ED8:
    .space 0x4
    .global DAT_06054EDC
DAT_06054EDC:
    .space 0x4
    .global DAT_06054EE0
DAT_06054EE0:
    .space 0x4
    .global DAT_06054EE4
DAT_06054EE4:
    .space 0x4
    .global DAT_06054EE8
DAT_06054EE8:
    .space 0x4
    .global DAT_06054EEC
DAT_06054EEC:
    .space 0x4
    .global DAT_06054EF0
DAT_06054EF0:
    .space 0x4
    .global DAT_06054EF4
DAT_06054EF4:
    .space 0x4
    .global DAT_06054EF8
DAT_06054EF8:
    .space 0x4
    .global DAT_06054EFC
DAT_06054EFC:
    .space 0x4
    .global DAT_06054F00
DAT_06054F00:
    .space 0x4
    .global DAT_06054F04
DAT_06054F04:
    .space 0x4
    .global DAT_06054F08
DAT_06054F08:
    .space 0x4
    .global DAT_06054F0C
DAT_06054F0C:
    .space 0x4
    .global DAT_06054F10
DAT_06054F10:
    .space 0x4
    .global DAT_06054F14
DAT_06054F14:
    .space 0x4
    .global DAT_06054F18
DAT_06054F18:
    .space 0x4
    .global DAT_06054F1C
DAT_06054F1C:
    .space 0x4
    .global DAT_06054F20
DAT_06054F20:
    .space 0x4
    .global DAT_06054F24
DAT_06054F24:
    .space 0x4
    .global DAT_06054F28
DAT_06054F28:
    .space 0x4
    .global DAT_06054F2C
DAT_06054F2C:
    .space 0x4
    .global DAT_06054F30
DAT_06054F30:
    .space 0x4
    .global DAT_06054F34
DAT_06054F34:
    .space 0x4
    .global DAT_06054F38
DAT_06054F38:
    .space 0x4
    .global DAT_06054F3C
DAT_06054F3C:
    .space 0x4
    .global DAT_06054F40
DAT_06054F40:
    .space 0x4
    .global DAT_06054F44
DAT_06054F44:
    .space 0x4
    .global DAT_06054F48
DAT_06054F48:
    .space 0x4
    .global DAT_06054F4C
DAT_06054F4C:
    .space 0x4
    .global DAT_06054F50
DAT_06054F50:
    .space 0x418
    .global DAT_06055368
DAT_06055368:
    .space 0x4
    .global DAT_0605536C
DAT_0605536C:
    .space 0x4
    .global DAT_06055370
DAT_06055370:
    .space 0x4
    .global DAT_06055374
DAT_06055374:
    .space 0x268
    .global DAT_060555DC
DAT_060555DC:
    .space 0x4
    .global DAT_060555E0
DAT_060555E0:
    .space 0x4
    .global DAT_060555E4
DAT_060555E4:
    .space 0x4
    .global DAT_060555E8
DAT_060555E8:
    .space 0x200
    .global DAT_060557E8
DAT_060557E8:
    .space 0x4
    .global DAT_060557EC
DAT_060557EC:
    .space 0x4
    .global DAT_060557F0
DAT_060557F0:
    .space 0x4
    .global DAT_060557F4
DAT_060557F4:
    .space 0x2A4
    .global DAT_06055A98
DAT_06055A98:
    .space 0x4
    .global DAT_06055A9C
DAT_06055A9C:
    .space 0x4
    .global DAT_06055AA0
DAT_06055AA0:
    .space 0x4
    .global DAT_06055AA4
DAT_06055AA4:
    .space 0x20C
    .global DAT_06055CB0
DAT_06055CB0:
    .space 0x4
    .global DAT_06055CB4
DAT_06055CB4:
    .space 0x4
    .global DAT_06055CB8
DAT_06055CB8:
    .space 0x4
    .global DAT_06055CBC
DAT_06055CBC:
    .space 0x418
    .global DAT_060560D4
DAT_060560D4:
    .space 0x4
    .global DAT_060560D8
DAT_060560D8:
    .space 0x4
    .global DAT_060560DC
DAT_060560DC:
    .space 0x4
    .global DAT_060560E0
DAT_060560E0:
    .space 0x268
    .global DAT_06056348
DAT_06056348:
    .space 0x4
    .global DAT_0605634C
DAT_0605634C:
    .space 0x4
    .global DAT_06056350
DAT_06056350:
    .space 0x4
    .global DAT_06056354
DAT_06056354:
    .space 0x200
    .global DAT_06056554
DAT_06056554:
    .space 0x1C
    .global DAT_06056570
DAT_06056570:
    .space 0x4
    .global DAT_06056574
DAT_06056574:
    .space 0x4
    .global DAT_06056578
DAT_06056578:
    .space 0x40
    .global DAT_060565B8
DAT_060565B8:
    .space 0x4
    .global DAT_060565BC
DAT_060565BC:
    .space 0x8
    .global DAT_060565C4
DAT_060565C4:
    .space 0x4
    .global DAT_060565C8
DAT_060565C8:
    .space 0x2
    .global DAT_060565CA
DAT_060565CA:
    .space 0x6
    .global DAT_060565D0
DAT_060565D0:
    .space 0x4
    .global DAT_060565D4
DAT_060565D4:
    .space 0x4
    .global DAT_060565D8
DAT_060565D8:
    .space 0x4
    .global DAT_060565DC
DAT_060565DC:
    .space 0x4
    .global DAT_060565E0
DAT_060565E0:
    .space 0x4
    .global DAT_060565E4
DAT_060565E4:
    .space 0x4
    .global DAT_060565E8
DAT_060565E8:
    .space 0x4
    .global DAT_060565EC
DAT_060565EC:
    .space 0x4
    .global DAT_060565F0
DAT_060565F0:
    .space 0x4
    .global DAT_060565F4
DAT_060565F4:
    .space 0x4
    .global DAT_060565F8
DAT_060565F8:
    .space 0x4
    .global DAT_060565FC
DAT_060565FC:
    .space 0x4
    .global DAT_06056600
DAT_06056600:
    .space 0x4
    .global DAT_06056604
DAT_06056604:
    .space 0x4
    .global DAT_06056608
DAT_06056608:
    .space 0x4
    .global DAT_0605660C
DAT_0605660C:
    .space 0x4
    .global DAT_06056610
DAT_06056610:
    .space 0x8
    .global DAT_06056618
DAT_06056618:
    .space 0x4
    .global DAT_0605661C
DAT_0605661C:
    .space 0x4
    .global DAT_06056620
DAT_06056620:
    .space 0x4
    .global DAT_06056624
DAT_06056624:
    .space 0x4
    .global DAT_06056628
DAT_06056628:
    .space 0x4
    .global DAT_0605662C
DAT_0605662C:
    .space 0x4
    .global DAT_06056630
DAT_06056630:
    .space 0x4
    .global DAT_06056634
DAT_06056634:
    .space 0x4
    .global DAT_06056638
DAT_06056638:
    .space 0x4
    .global DAT_0605663C
DAT_0605663C:
    .space 0x4
    .global DAT_06056640
DAT_06056640:
    .space 0x4
    .global DAT_06056644
DAT_06056644:
    .space 0x4
    .global DAT_06056648
DAT_06056648:
    .space 0x4
    .global DAT_0605664C
DAT_0605664C:
    .space 0x4
    .global DAT_06056650
DAT_06056650:
    .space 0x4
    .global DAT_06056654
DAT_06056654:
    .space 0x4
    .global DAT_06056658
DAT_06056658:
    .space 0x4
    .global DAT_0605665C
DAT_0605665C:
    .space 0x10
    .global DAT_0605666C
DAT_0605666C:
    .space 0x4
    .global DAT_06056670
DAT_06056670:
    .space 0x4
    .global DAT_06056674
DAT_06056674:
    .space 0x4
    .global DAT_06056678
DAT_06056678:
    .space 0x4
    .global DAT_0605667C
DAT_0605667C:
    .space 0x4
    .global DAT_06056680
DAT_06056680:
    .space 0x4
    .global DAT_06056684
DAT_06056684:
    .space 0x4
    .global DAT_06056688
DAT_06056688:
    .space 0x14
    .global DAT_0605669C
DAT_0605669C:
    .space 0x4
    .global DAT_060566A0
DAT_060566A0:
    .space 0x4
    .global DAT_060566A4
DAT_060566A4:
    .space 0x4
    .global DAT_060566A8
DAT_060566A8:
    .space 0x4
    .global DAT_060566AC
DAT_060566AC:
    .space 0x4
    .global DAT_060566B0
DAT_060566B0:
    .space 0x4
    .global DAT_060566B4
DAT_060566B4:
    .space 0x4
    .global DAT_060566B8
DAT_060566B8:
    .space 0x10
    .global DAT_060566C8
DAT_060566C8:
    .space 0x4
    .global DAT_060566CC
DAT_060566CC:
    .space 0x1D4
    .global DAT_060568A0
DAT_060568A0:
    .space 0x4
    .global DAT_060568A4
DAT_060568A4:
    .space 0x4
    .global DAT_060568A8
DAT_060568A8:
    .space 0x4
    .global DAT_060568AC
DAT_060568AC:
    .space 0x4
    .global DAT_060568B0
DAT_060568B0:
    .space 0x4
    .global DAT_060568B4
DAT_060568B4:
    .space 0x4
    .global DAT_060568B8
DAT_060568B8:
    .space 0x4
    .global DAT_060568BC
DAT_060568BC:
    .space 0x4
    .global DAT_060568C0
DAT_060568C0:
    .space 0x4
    .global DAT_060568C4
DAT_060568C4:
    .space 0x28
    .global DAT_060568EC
DAT_060568EC:
    .space 0x14
    .global DAT_06056900
DAT_06056900:
    .space 0x8
    .global DAT_06056908
DAT_06056908:
    .space 0x2
    .global DAT_0605690A
DAT_0605690A:
    .space 0x10
    .global DAT_0605691A
DAT_0605691A:
    .space 0x50
    .global DAT_0605696A
DAT_0605696A:
    .space 0xC
    .global DAT_06056976
DAT_06056976:
    .space 0xC
    .global DAT_06056982
DAT_06056982:
    .space 0xE
    .global DAT_06056990
DAT_06056990:
    .space 0x4
    .global DAT_06056994
DAT_06056994:
    .space 0x4
    .global DAT_06056998
DAT_06056998:
    .space 0x4
    .global DAT_0605699C
DAT_0605699C:
    .space 0x4
    .global DAT_060569A0
DAT_060569A0:
    .space 0x4
    .global DAT_060569A4
DAT_060569A4:
    .space 0x4
    .global DAT_060569A8
DAT_060569A8:
    .space 0x4
    .global DAT_060569AC
DAT_060569AC:
    .space 0x4
    .global DAT_060569B0
DAT_060569B0:
    .space 0x4
    .global DAT_060569B4
DAT_060569B4:
    .space 0x4
    .global DAT_060569B8
DAT_060569B8:
    .space 0x4
    .global DAT_060569BC
DAT_060569BC:
    .space 0x4
    .global DAT_060569C0
DAT_060569C0:
    .space 0x4
    .global DAT_060569C4
DAT_060569C4:
    .space 0x4
    .global DAT_060569C8
DAT_060569C8:
    .space 0x4
    .global DAT_060569CC
DAT_060569CC:
    .space 0x4
    .global DAT_060569D0
DAT_060569D0:
    .space 0x4
    .global DAT_060569D4
DAT_060569D4:
    .space 0x4
    .global DAT_060569D8
DAT_060569D8:
    .space 0x4
    .global DAT_060569DC
DAT_060569DC:
    .space 0x4
    .global DAT_060569E0
DAT_060569E0:
    .space 0x4
    .global DAT_060569E4
DAT_060569E4:
    .space 0x4
    .global DAT_060569E8
DAT_060569E8:
    .space 0x4
    .global DAT_060569EC
DAT_060569EC:
    .space 0x4
    .global DAT_060569F0
DAT_060569F0:
    .space 0x4
    .global DAT_060569F4
DAT_060569F4:
    .space 0xC
    .global DAT_06056A00
DAT_06056A00:
    .space 0x4
    .global DAT_06056A04
DAT_06056A04:
    .space 0x4
    .global DAT_06056A08
DAT_06056A08:
    .space 0x4
    .global DAT_06056A0C
DAT_06056A0C:
    .space 0x4
    .global DAT_06056A10
DAT_06056A10:
    .space 0x4
    .global DAT_06056A14
DAT_06056A14:
    .space 0x4
    .global DAT_06056A18
DAT_06056A18:
    .space 0x4
    .global DAT_06056A1C
DAT_06056A1C:
    .space 0x4
    .global DAT_06056A20
DAT_06056A20:
    .space 0x18
    .global DAT_06056A38
DAT_06056A38:
    .space 0x4
    .global DAT_06056A3C
DAT_06056A3C:
    .space 0x4
    .global DAT_06056A40
DAT_06056A40:
    .space 0x4
    .global DAT_06056A44
DAT_06056A44:
    .space 0x4
    .global DAT_06056A48
DAT_06056A48:
    .space 0x4
    .global DAT_06056A4C
DAT_06056A4C:
    .space 0x4
    .global DAT_06056A50
DAT_06056A50:
    .space 0x4
    .global DAT_06056A54
DAT_06056A54:
    .space 0x4
    .global race_ram_end
race_ram_end:
    .text
