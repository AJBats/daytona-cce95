/* Names for the race's variables and the fields of its records. A name marked "guess" fits what the
 * code does with it but isn't proven; what has no name here is still a number in the code. */

/* Variables in Work RAM */
    .set PADS, main_pads  /* 12 bytes a pad: held, pressed */
    .set IS_ATTRACT, main_is_attract
    .set SOUND_ON, main_sound_on  /* 0: engine_sound_step does nothing; so in the attract, in a replay and after the goal */
    .set PAUSED, 0x06051608  /* not 0 while the race is paused: the pause menu's step, 1 to 6 */
    .set RESTART_ASKED, 0x06051609  /* 1: race_frame restarts the race */
    .set PAUSED_BY, 0x06051613  /* the player who paused */
    .set RACE_RESULT, 0x06051615  /* race_frame returns it; 0 goes on */
    .set START_PAUSES, 0x06051616  /* 1 while START pauses */
    .set COURSE_OBJECTS_ON, 0x06051617  /* 1: race_frame runs course_objects_step, which moves the things along the course */
    .set ENGINE_SOUND_ON, 0x06051618  /* 1: race_frame runs engine_sound_step */
    .set RACE_DRAW_OFF, 0x06051619  /* 1: the race isn't drawn (the attract's still title) */
    .set ATTRACT_RESULT, 0x0605161A  /* how the attract demo ended */
    .set CURRENT_PLAYER, 0x0605161C  /* the player being run */
    .set PLAYER_RECORDS, 0x06051BA8  /* lap records, 0x84 bytes a player */
    .set PLAYER_RECORD_2, 0x06051C2C
    .set PLAYER_RECORD, 0x06051CB0  /* pointer to the current player's */
    .set RACE_LAPS, 0x06051CB4  /* laps in the race; 0xFFFF when it has no end */
    .set RACE_CLOCK, 0x06051CB8  /* time left, seconds */
    .set RACE_PLACE, 0x06051F54  /* the player's place, from 1 */
    .set FADE_STATE, 0x06051F55  /* 0 none, 1 a fade runs, 2 set at once */
    .set FADE_OFFSETS, 0x06051F58  /* the colour offsets now */
    .set CAMERAS, 0x06051FAC  /* a camera per player, 0x74 bytes */
    .set CAMERA_2, 0x06052020
    .set CAMERA, 0x06052094  /* pointer to the current camera */
    .set CAMERA_CAR, 0x06052098  /* pointer to the current car */
    .set START_COUNTDOWN, 0x060520BA  /* ticks to GO */
    .set SCENE_TICKS, 0x060520C8  /* ticks into goal or ending step */
    .set GOAL_WAIT, 0x060520CA  /* ticks the goal lasts */
    .set GOAL_STEP, 0x060520CC  /* step of goal_step */
    .set ATTRACT_TICKS, 0x060520D6  /* ticks into CCE's attract; the ending uses it for its length */
    .set TITLE_FADE, 0x060520D8  /* CCE's title: crossfade left */
    .set TITLE_FADE_WAIT, 0x060520D9
    .set CARS, 0x0605224C  /* the players' cars, 0x1D8 bytes each */
    .set CAR_2, 0x06052424
    .set MIRRORED, 0x060527D8  /* a byte per player: the course is mirrored */
    .set LAST_POSITIONS, 0x060527DC  /* each car's last position with a course under it, 20 bytes a player */
    .set CONTACT_CAR, 0x06052834  /* what a contact does to the other car */
    .set GROUND_FRONT_A, 0x06052888  /* ground under a wheel, 20 bytes a player */
    .set GROUND_REAR_A, 0x060528B0
    .set GROUND_FRONT_B, 0x060528D8
    .set GROUND_REAR_B, 0x06052900
    .set AI_CAR_COUNT, 0x060529AC
    .set TWO_CARS, 0x060540B4  /* 1: in one-player, a second car runs and is drawn. car_from_autopilot moves it from a recording: the ghost */
    .set PLAYER_CONFIG, 0x060540B5  /* 6 bytes a player: key type, car, handling, gearbox, mirrored, controller id */
    .set PAD_COPIES, 0x060540F4  /* 12 bytes a player: the pad the race reads */
    .set COURSE, 0x06054920  /* 0 Three Seven, 1 Dinosaur Canyon, 2 Seaside Galaxy, 3 and 4 CCE's */
    .set IS_REPLAY, 0x06054923
    .set VIEW_MIRRORED, 0x06054925  /* not 0: draw_view flips the picture left to right; from the save byte 002FD728 at load */
    .set RACE_STATE, 0x06054926  /* a byte per player: 0 rolling start, 1 racing, 3 goal, 6 results, 8 ending */
    .set RACE_PHASE, 0x06054929  /* race_frame's: 1 or 2 load, 3 start, 4 race, 5 to 8 leaving */
    .set TWO_PLAYER, 0x0605492A  /* 1 in two-player */
    .set SECTOR_MAP, 0x06054934  /* pointer to the course's blocks */

/* A player's car: 0x1D8 bytes, the first at CARS. l, w, b: its size. The computer's cars differ. */
    .set CAR_X, 0x0  /* l: position, 16.16 */
    .set CAR_Y, 0x4  /* l: height */
    .set CAR_Z, 0x8  /* l */
    .set CAR_PITCH, 0xC  /* w: 65536 to the turn, as every angle */
    .set CAR_YAW, 0xE  /* w: the heading as drawn: CAR_HEADING, cut to 16 bits */
    .set CAR_ROLL, 0x10  /* w: car_on_ground sets it from the heights of the two sides */
    .set CAR_PLAYER, 0x12  /* b: 0 or 1 */
    .set CAR_WHEEL_STEER, 0x14  /* w: front wheels against the body: -CAR_WHEEL_ANGLE / 8 */
    .set CAR_FRONT_WHEEL_TURN, 0x16  /* w: how far round the front wheels are */
    .set CAR_REAR_WHEEL_TURN, 0x18  /* w */
    .set CAR_SPEED, 0x24  /* l: distance per tick */
    .set CAR_DISTANCE, 0x2C  /* l: sum of km/h, tick by tick */
    .set CAR_EVENTS, 0x30  /* l: event flags, for sounds and effects */
    .set CAR_KMH, 0x34  /* l: CAR_SPEED x 108 / 65536, 344 at most */
    .set CAR_TRAVEL, 0x38  /* l: direction of travel */
    .set CAR_HEADING, 0x3C  /* l: direction the body points */
    .set CAR_TRAVEL_OFFSET, 0x40  /* l: CAR_TRAVEL less CAR_HEADING, as turn_car sets it: the slide */
    .set CAR_HEADING_STEP, 0x44  /* l: what the tick turned CAR_HEADING by */
    .set CAR_ROAD_DIR, 0x48  /* l: direction of the road under the car */
    .set CAR_SURFACE_1, 0x4C  /* l: surface flags under each wheel; 1 and 2 front, 3 and 4 rear */
    .set CAR_SURFACE_2, 0x50  /* l */
    .set CAR_SURFACE_3, 0x54  /* l */
    .set CAR_SURFACE_4, 0x58  /* l */
    .set CAR_MODE, 0x5C  /* l: which tick runs (car_tick); 0 setup, 9 the starting grid */
    .set CAR_STRAIGHT_TICKS, 0x60  /* l: ticks spent along the road */
    .set CAR_FRONT_SLIP, 0x64  /* l: slip angle at the front wheels; DUSA +0x58 */
    .set CAR_REAR_SLIP, 0x68  /* l: slip angle at the rear wheels */
    .set CAR_FRONT_GRIP, 0x6C  /* l: how much of the force asked of the front tyres they give: 1.0 within CAR_FRONT_LIMIT, limit over force past it */
    .set CAR_REAR_GRIP, 0x70  /* l: the same at the rear, less the wheelspin */
    .set CAR_TORQUE_CURVE, 0x74  /* l: pointer, by rpm / 128 */
    .set CAR_STEER_RAW, 0x78  /* l */
    .set CAR_STEER, 0x7C  /* l: -127..127 */
    .set CAR_THROTTLE, 0x80  /* l: 0..255 */
    .set CAR_GAS_PRESSED, 0x84  /* l */
    .set CAR_THROTTLE_RAW, 0x88  /* l: 56 at rest; full from 184 on, up to 188 */
    .set CAR_THROTTLE_SCALED, 0x8C  /* l */
    .set CAR_BRAKE, 0x90  /* l: 0..255; the gearbox puts it at 255 when the engine is at its rpm limit */
    .set CAR_BRAKE_PRESSED, 0x94  /* l */
    .set CAR_BRAKE_RAW, 0x98  /* l: 56 at rest */
    .set CAR_BRAKE_SCALED, 0x9C  /* l */
    .set CAR_WHEELSPIN_RPM, 0xA0  /* l: extra rpm while the wheels spin */
    .set CAR_DOWNSHIFT_RPM, 0xA4  /* l: the rpm a manual downshift holds, falling */
    .set CAR_WHEEL_ANGLE, 0xAC  /* l: front wheels, 256 x the steering */
    .set CAR_SPIN_OUT, 0xB0  /* l: ticks of spin-out left */
    .set CAR_FLIP, 0xB4  /* l: ticks of flip left */
    .set CAR_SHIFT_TIMER, 0xB8  /* l: above 0 after an upshift, below 0 after a downshift */
    .set CAR_SLIP_CAP_LOSS, 0xBC  /* l: taken off the force in tyre_forces, from the table at 002DD65C by CAR_SLIP_CAP_TICKS */
    .set CAR_RPM_OVER, 0xC0  /* l: rpm past the limit */
    .set CAR_DRIVE_FORCE, 0xC4  /* l: the engine's, at the rear wheels */
    .set CAR_FRONT_BRAKE, 0xC8  /* l: brake force */
    .set CAR_REAR_BRAKE, 0xCC  /* l */
    .set CAR_RPM, 0xD0  /* l: from the speed and the gear */
    .set CAR_ENGINE_RPM, 0xD4  /* l: the rpm shown and heard: moves toward CAR_RPM + CAR_WHEELSPIN_RPM in steps by the gear */
    .set CAR_SLOPE_FORCE, 0xD8  /* l: by the sine of the pitch, twice as much downhill as uphill */
    .set CAR_DRAG, 0xDC  /* l: air, slipstream and off-road */
    .set CAR_ROLL_SIN, 0xE0  /* l: of CAR_ROLL */
    .set CAR_ROLL_COS, 0xE4  /* l */
    .set CAR_FRONT_LATERAL, 0xE8  /* l: lateral force */
    .set CAR_REAR_LATERAL, 0xEC  /* l */
    .set CAR_ACCEL, 0xF0  /* l: added to CAR_SPEED each tick */
    .set CAR_FRONT_LIMIT, 0xF4  /* l: grip limit */
    .set CAR_REAR_LIMIT, 0xF8  /* l */
    .set CAR_REAR_SIDE_FORCE, 0xFC  /* l: lateral force and roll together, at the rear axle; nothing reads it */
    .set CAR_WHEELSPIN, 0x100  /* l: taken off the rear grip; below 0 none */
    .set CAR_SLIDE_RATE, 0x104  /* l: what the tick changed CAR_REAR_SLIP by */
    .set CAR_MOVE_X, 0x108  /* l: what the tick moved it by */
    .set CAR_MOVE_Z, 0x10C  /* l */
    .set CAR_IMPACT_DIR, 0x110  /* l: direction of travel after an impact */
    .set CAR_IMPACT_TURN, 0x114  /* l: how much the impact turns the body, 1/22 of it a tick */
    .set CAR_LEFT_PRESSED, 0x118  /* l */
    .set CAR_RIGHT_PRESSED, 0x11C  /* l */
    .set CAR_SCRAPE_SIDES, 0x124  /* l: which sides have scraped, bits 0x40 front 0x80 0x100 rear 0x200 */
    .set CAR_IMPACT_SIDES, 0x128  /* l */
    .set CAR_CAMERA_YAW, 0x134  /* l */
    .set CAR_SPIN_MARGIN, 0x144  /* l: the gear's threshold over drive / grip; below 1 the wheels spin */
    .set CAR_SNAP_LIMIT, 0x148  /* l: per car: the high-speed grip loss's threshold */
    .set CAR_FRONT_MASS, 0x14C  /* l: per car: turn_car asks for lateral force = this x speed x change of direction */
    .set CAR_REAR_MASS, 0x150  /* l */
    .set CAR_COURSE_BLOCK, 0x154  /* l: pointer to the course record the car is on */
    .set CAR_MOVE_SCALE, 0x158  /* l: 1.0, more for the car behind in two-player */
    .set CAR_KEYS, 0x15C  /* l: pointer to the player's key config */
    .set CAR_CORNERS, 0x160  /* l: pointer to 8 pointers: each corner's contact record, then its other one (docs/two_player.md calls this the key config; the code uses 0x15C for that) */
    .set CAR_TYPE, 0x168  /* w: 0 Hornet; the tables have 14 */
    .set CAR_CONTROLLER, 0x16A  /* w: 0 pad, 1 wheel, 2 analog pad */
    .set CAR_FRONT_GAIN, 0x16C  /* w: per car: the angle of front grip x limit x this over speed squared is how far the front end turns the car: CAR_WHEEL_STEER + CAR_FRONT_SLIP - CAR_REAR_SLIP */
    .set CAR_REAR_GAIN, 0x16E  /* w: guess: the same for the rear end, which turns the slide back, by 2/3 of CAR_REAR_SLIP a tick at most */
    .set CAR_IMPACT_TICKS, 0x170  /* w: ticks of wall impact left */
    .set CAR_IMPACT_TICKS_WAS, 0x172  /* w: the last tick's */
    .set CAR_MANUAL, 0x174  /* w: 0 automatic */
    .set CAR_WHEELSPIN_TIMER, 0x176  /* w: since the wheels last began to spin, 15 down; CAR_WHEELSPIN is the spin itself. For the sound and the high-speed grip loss */
    .set CAR_BRAKE_LOCK_TIMER, 0x178  /* w: started when braking takes most of the rear grip */
    .set CAR_GEAR, 0x17A  /* w: 0 to 3 */
    .set CAR_GEAR_WANTED, 0x17C  /* w */
    .set CAR_SLIP_CAP_TICKS, 0x17E  /* w: started when slide_step holds CAR_REAR_SLIP at its limit; counts down */
    .set CAR_TOW_TIMER, 0x180  /* w: slipstream: 0.45 of the air drag while it runs */
    .set CAR_GRIP_TIMER_1, 0x182  /* w: grip_events: caps the drive */
    .set CAR_GRIP_TIMER_2, 0x184  /* w: grip_events: ends the snap */
    .set CAR_GRIP_TIMER_3, 0x186  /* w: grip_events: meant to scale the rear limit by 1.067, but stores half a long and garbles it; nothing starts it. The same in DUSA */
    .set CAR_GRIP_TIMER_4, 0x188  /* w: grip_events: holds the rear limit at its most */
    .set CAR_BOG_TIMER, 0x18A  /* w: a start with too much gas: halves the rear limit */
    .set CAR_FAST_START_TIMER, 0x18C  /* w: a start with the brake and middling gas: CAR_DRIVE_FORCE pushes twice */
    .set CAR_SNAP_TICKS, 0x18E  /* w: high-speed grip loss, counting down */
    .set CAR_SCRAPE_TICKS, 0x190  /* w: touching a wall or a car */
    .set CAR_BLOCK_NUMBER, 0x192  /* w: from CAR_COURSE_BLOCK */
    .set CAR_BLOCK_DIR, 0x194  /* w: the block's direction, 65536 to the turn */
    .set CAR_SECTOR, 0x1A4  /* w: which sector of the lap it is in, from 0 (coarser than CAR_BLOCK_NUMBER) */
    .set CAR_MODE_STEP, 0x1A8  /* w: step of a mode that goes through some, 0 to 6 in pit_in_step */
    .set CAR_SPIN_THRESHOLDS, 0x1B2  /* w: four words, by gear */
    .set CAR_LAPS, 0x1BA  /* w: laps done */
    .set CAR_SOUND_TIMER, 0x1BC  /* w: ticks before the event loop may sound again */
    .set CAR_MOVED_BY_WALL, 0x1C0  /* b: set when the wall contact moved the car, so its corners are looked up again */
    .set CAR_FLIPS, 0x1C2  /* b: flips so far, 15 at most; the more, the slower an impact that flips it. repair_car clears it */
    .set CAR_WALL_KIND, 0x1C5  /* b: which speed factor a wall impact has */
    .set CAR_GRASS_KIND, 0x1C6  /* b: which off-road drag */
    .set CAR_ACCEL_KIND, 0x1C7  /* b: which factor makes CAR_ACCEL of the force; conformance.md calls it scrub */
    .set CAR_NO_LOW_SPIN, 0x1C8  /* b: set: no wheelspin starts below 4th */
    .set CAR_HANDLING, 0x1C9  /* b: HANDLING: 0 SLOW, 1 NORMAL, 2 QUICK */
    .set CAR_PLACE, 0x1CA  /* b: place in the race, from 1; in two-player too, where RACE_PLACE stays 0 */
    .set CAR_SLIDE_KIND, 0x1CB  /* b: 2 DUSA's; 1 slow grip limits; 0 also a lagged slide */

/* A player's camera: 0x74 bytes, the first at CAMERAS */
    .set CAM_AT_X, 0x0  /* l */
    .set CAM_AT_Y, 0x4  /* l */
    .set CAM_AT_Z, 0x8  /* l */
    .set CAM_PITCH, 0xC  /* w */
    .set CAM_YAW, 0xE  /* w */
    .set CAM_ROLL, 0x10  /* w */
    .set CAM_OFFSET_X, 0x14  /* l */
    .set CAM_OFFSET_Y, 0x18  /* l */
    .set CAM_OFFSET_Z, 0x1C  /* l */
    .set CAM_VIEW, 0x2C  /* b */
    .set CAM_VIEW_WANTED, 0x2D  /* b */
    .set CAM_CHANGING, 0x2E  /* b */
    .set CAM_CHANGE_TICKS, 0x2F  /* b */
    .set CAM_VIEW_PITCH, 0x32  /* w */
    .set CAM_SCRIPT_KEY, 0x3C  /* w */
    .set CAM_SCRIPT_TICKS, 0x3E  /* w */
    .set CAM_SCRIPT_DONE, 0x40  /* w */
    .set CAM_VIEW_KEYS, 0x4A  /* w */

/* A player's key config, 40 bytes: where its pad's input is, then the bit of each action */
    .set KEYS_PRESSED_PTR, 0x0
    .set KEYS_HELD_PTR, 0x4
    .set KEYS_STICK_PTR, 0x8
    .set KEYS_GAS_TRIGGER_PTR, 0xC
    .set KEYS_BRAKE_TRIGGER_PTR, 0x10
    .set KEYS_SHIFT_UP, 0x14
    .set KEYS_SHIFT_DOWN, 0x16
    .set KEYS_GAS, 0x18
    .set KEYS_BRAKE, 0x1A
    .set KEYS_GEAR_1, 0x1C
    .set KEYS_GEAR_2, 0x1E
    .set KEYS_GEAR_3, 0x20
    .set KEYS_GEAR_4, 0x22
    .set KEYS_RIGHT, 0x24
    .set KEYS_LEFT, 0x26
