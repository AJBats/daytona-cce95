/* The block of settings, results and records that the programs hand to each other, in work RAM low. It stays when
 * the next program comes in. Every program includes this file and uses these names; b, w and l are the sizes. The
 * main program (init_all) clears it when the console starts; the backup program fills it from the save.
 * docs/ram_map.md has the whole of RAM. */
    .set SHARED, 0x002FC000

/* The last race: the race program leaves it for the name entry and the two-player results. */
    .set SHARED_RACE_TIME, SHARED + 0x000  /* l a player: the total time */
    .set SHARED_LAP_TIMES, SHARED + 0x008  /* 60 bytes a player: the times of up to 15 laps */
    .set SHARED_LAPS_DONE, SHARED + 0x080  /* w a player */
    .set SHARED_RACE_LAPS, SHARED + 0x084  /* w: the laps of the race */
    .set SHARED_PLAYER_AHEAD, SHARED + 0x086  /* b: the race's PLAYER_AHEAD at the end; result2p shows it */

/* What has been won. */
    .set SHARED_WON_SKILL_1, SHARED + 0x087  /* b, a bit a course: first in an arcade race at SKILL 1 or more */
    .set SHARED_WON_SKILL_2, SHARED + 0x088  /* b, a bit a course: at SKILL 2 */
    .set SHARED_WON_CAR_9, SHARED + 0x089  /* b, a bit a course: with car 9 */
    .set SHARED_CARS_OPEN, SHARED + 0x08A  /* b, 0 to 3: how many secret cars are open. 1 for all five courses at SKILL 1, 2 at SKILL 2, 3 with car 9 */

/* The ghosts' times. */
    .set SHARED_GHOST_TIMES, SHARED + 0x08C  /* l a course: the total time of its stored ghost */
    .set SHARED_GHOST_SECTIONS, SHARED + 0x0A0  /* 72 bytes a course: the section times of that race */
    .set SHARED_GHOST_SECTIONS_END, SHARED + 0x208
    .set SHARED_ALL_WON_SEEN, SHARED + 0x208  /* b: 1 once the win of all courses has been shown */
    .set SHARED_RACE_SECTIONS, SHARED + 0x20C  /* 4 l: the best time of each section in the last race */

/* What the menu tells the race. */
    .set SHARED_LINK_PLAYER, SHARED + 0x21C  /* b: this console's player, 0 or 1, in a linked race */
    .set SHARED_HELD_BUTTONS_CODE, SHARED + 0x21D  /* b: 1 when a certain set of buttons was held as an arcade race loaded, with a car up to 8: other sparks and spins, no drag off the road */
    .set SHARED_BACKGROUND, SHARED + 0x21E  /* b: which of the course's backgrounds, kept so that the replay has the same */
    .set SHARED_DISC_GHOST, SHARED + 0x21F  /* b: 1 when the time attack is against the disc's ghost, CSn_GST.PAD */
    .set SHARED_LINK_NO_RIVALS, SHARED + 0x220  /* b: from choose_course; race_start asks for it in a linked race */
    .set SHARED_LINK_CARS_OPEN, SHARED + 0x221  /* b: which secret cars both linked consoles have */
    .set SHARED_COURSE, SHARED + 0x22F  /* b: 0 to 4 */
    .set SHARED_CAR_1, SHARED + 0x230  /* b: player 1's car */
    .set SHARED_CAR_2, SHARED + 0x231  /* b: player 2's */
    .set SHARED_CHOSEN, SHARED + 0x232  /* b: 1 once a choice has been made; at 0 menu_frame sets course, cars and mode to 0 */
    .set SHARED_MODE, SHARED + 0x233  /* b: 0 arcade, 1 time attack, 2 two players, 3 linked, 4 linked by the modem */
    .set SHARED_ARCADE_TYPE, SHARED + 0x234  /* b: NORMAL, GRAND PRIX, ENDURANCE */
    .set SHARED_TIME_ATTACK_TYPE, SHARED + 0x235  /* b */
    .set SHARED_TWO_PLAYER_TYPE, SHARED + 0x236  /* b: 2 is the game for a time lead */
    .set SHARED_LAYOUTS, SHARED + 0x237  /* b a player: the button layout of the race */

/* The records of the course and mode at hand, copied out by load_records and back by store_records. */
    .set SHARED_TOP_RECORDS, SHARED + 0x23C  /* 20 of 12 bytes: name, car, time; time attack uses 5 */
    .set SHARED_TOP_LAP, SHARED + 0x32C  /* 24 bytes: name, car, lap time, its sections */
    .set SHARED_TOP_SECTIONS, SHARED + 0x344  /* 4 of 12 bytes: name, car, time */
    .set SHARED_NEW_RECORD, SHARED + 0x374  /* 12 bytes: the initials, the car's letters (+4), the time (+8) */
    .set SHARED_NEW_LAP, SHARED + 0x380  /* 24 bytes: the same for the best lap, then its sections */

/* The options, as the save has them (docs/options.md). */
    .set SHARED_HANDLING_1, SHARED + 0x398  /* b */
    .set SHARED_HANDLING_2, SHARED + 0x399  /* b */
    .set SHARED_SKILL, SHARED + 0x39A  /* b */
    .set SHARED_DIFFERENCES, SHARED + 0x39B  /* b: differences are shown, in the arcade mode; with the next one a byte a mode */
    .set SHARED_DIFFERENCES_ATTACK, SHARED + 0x39C  /* b: in time attack */
    .set SHARED_SECTIONS_SHOWN, SHARED + 0x39D  /* b: section times are shown, in the arcade mode; a byte a mode */
    .set SHARED_SECTIONS_SHOWN_ATTACK, SHARED + 0x39E  /* b: in time attack */
    .set SHARED_GHOST_CAR, SHARED + 0x39F  /* b: how the ghost shows; 6 is off */
    .set SHARED_SOUND_OUTPUT, SHARED + 0x3A0  /* b: save_output_setting clears bit 9 of the console's settings for 0 and sets it for 1: stereo and mono */
    .set SHARED_MUSIC_VOLUME, SHARED + 0x3A1  /* b: 0 to 7, for set_cd_volume */
    .set SHARED_SONGS, SHARED + 0x3A2  /* b a course: its song */
    .set SHARED_GEARBOX_1, SHARED + 0x3A7  /* b */
    .set SHARED_GEARBOX_2, SHARED + 0x3A8  /* b */
    .set SHARED_LIVERIES, SHARED + 0x3A9  /* b a player: car_choice */
    .set SHARED_ATTRACT, SHARED + 0x3AB  /* b: 0 the original attract, 1 CCE's */

/* All records. */
    .set SHARED_ARCADE_RECORDS, SHARED + 0x3AC  /* 5 courses x 3 types x 20 records of 12 bytes */
    .set SHARED_ATTACK_RECORDS, SHARED + 0x11BC  /* 5 courses x 5 records of 12 bytes */
    .set SHARED_LAP_RECORDS, SHARED + 0x12E8  /* by mode, then course: 24 bytes */
    .set SHARED_SECTION_RECORDS, SHARED + 0x13D8  /* by mode, then course: 4 of 12 bytes */
    .set SHARED_RECORDS_END, SHARED + 0x15B8

/* More from the menu. */
    .set SHARED_LEAD_SECONDS, SHARED + 0x15B8  /* b: the seconds of the time lead game */
    .set SHARED_HANDICAP, SHARED + 0x15B9  /* b: its sign says whose */
    .set SHARED_CATCH_UP, SHARED + 0x15BA  /* b */
    .set SHARED_LOGOS_SEEN, SHARED + 0x15BB  /* b: check_frame sets it when it is done; the logos can then be hurried */
    .set SHARED_NEW_PLACE, SHARED + 0x15BC  /* b: the new record's place in the list; 20 and more: none */
    .set SHARED_NEW_LAP_IS, SHARED + 0x15BD  /* b: 1 when the best lap is a record */
    .set SHARED_CAME_FROM, SHARED + 0x15BE  /* b: where the menu opens: 0 the title, 1 the chosen mode's page, 2 the records, 3 the title again */
    .set SHARED_LAST_SECTIONS, SHARED + 0x15C0  /* 72 bytes a course: the section times of the last race there */
    .set SHARED_LAST_SECTIONS_END, SHARED + 0x1728
    .set SHARED_MIRRORED, SHARED + 0x1728  /* b: 1 when the course is mirrored */
    .set SHARED_WENT_BACK, SHARED + 0x1729  /* b: the race's WENT_BACK */
    .set SHARED_SAVE_FLAGS, SHARED + 0x172A  /* b, what will be saved: bit 0 records to the cartridge, 1 ghosts, 2 records to the console */
    .set SHARED_LAYOUTS_BY_PAD, SHARED + 0x172B  /* b, 3 a player: the layout for each kind of pad */
    .set SHARED_MENU_PLAYER, SHARED + 0x1731  /* b: link_player's answer: which player this console is, for what the menu draws */

/* The save's extra part, 64 bytes (docs/backup.md, src/main/load/ext_pack.s). */
    .set SHARED_STEERING, SHARED + 0x1740  /* b a player: the steering model */
    .set SHARED_EDIT_LAYOUTS, SHARED + 0x1742  /* 5 bytes x 3 kinds of pad x 2 players: the EDIT layout's buttons */
    .set SHARED_COACH, SHARED + 0x1760  /* b: 0 DUSA's coach, 1 CCE's */
    .set SHARED_DRONES, SHARED + 0x1761  /* b: 0 CCE's drone liveries, 1 DUSA's */
    .set SHARED_SPEED_UNIT, SHARED + 0x1762  /* b: 0 km/h, 1 mph */
    .set SHARED_ATTRACT_RANDOM, SHARED + 0x1763  /* b: 1 when next_program picks SHARED_ATTRACT anew for each demo */

/* The end of what init_all clears: the file library has filled the list below by then. */
    .set SHARED_END, SHARED + 0x1780

/* The disc's directory for the file library (init_files): 432 entries of 24 bytes, up to the end of work RAM low. */
    .set DISC_DIRECTORY, 0x002FD780
