ifeq ($(OS),Windows_NT)
PY      := .venv/Scripts/python.exe
else
PY      := .venv/bin/python
endif
ER      := external_resources
DUSA    := $(ER)/Daytona USA (USA)/Daytona USA (USA) (Track 01).bin
CCE_CUE := $(ER)/Daytona USA - Circuit Edition (Japan)/Daytona USA - Circuit Edition (Japan).cue
DUSA_CUE := $(ER)/Daytona USA (USA)/Daytona USA (USA).cue
# The disc's options, the choices the disc builder's Configure offers (docs/options.md):
#   MUSIC=95        Daytona USA '95's The King of Speed, Let's Go Away and Sky High, with
#                   their goals and endings, in tracks 23-31 (the default)
#   MUSIC=original  CCE's arcade originals there, as on CCE's own disc
# A disc built with other than the defaults goes in its own folders, build/disc_music_original.
MUSIC ?= 95
ifeq ($(filter 95 original,$(MUSIC)),)
$(error MUSIC is 95 or original, not $(MUSIC))
endif
# DUSA's tracks on our disc, our slot=DUSA's track (docs/music.md): Pounding Pavement's
# goal, Victory Lane at the name entry and Pounding Pavement '95, in place of CCE's
# American Dream, Sunset on the DAYTONA Beach and Crash & Burrn (19, 21, 22); the attract
# song, the credits jingle and Pounding Pavement's ending after CCE's tracks (32-34); with
# MUSIC=95 the '95 songs (23-25), goals (26-28) and endings (29-31) in place of CCE's
# arcade originals.
DUSA_TRACKS := 19=13 20=18 21=19 22=9 32=3 33=2 34=17
ifeq ($(MUSIC),95)
DUSA_TRACKS += 23=6 24=7 25=8 26=10 27=11 28=12 29=14 30=15 31=16
endif
# CCE's own staff roll song, Crash & Burrn, whose place (22) Pounding Pavement '95 took: after them all.
CCE_TRACKS := 35=cce22
CCE     := $(ER)/Daytona USA - Circuit Edition (Japan)/Daytona USA - Circuit Edition (Japan) (Track 01).bin

# The programs are built side by side, each into a folder of its own; a recipe's steps still go in order.
MAKEFLAGS += -j4

.PHONY: all extract disc check main race menu name backup result2p ending tuning sound test test-long driving-test clean-disc attract-vis release-patch release release-zip stickviz moved moved-others probe-cce

all: disc

extract: extracted/dusa/MANIFEST.txt extracted/cce/MANIFEST.txt

extracted/dusa/MANIFEST.txt:
	$(PY) tools/extract.py "$(DUSA)" extracted/dusa

extracted/cce/MANIFEST.txt:
	$(PY) tools/extract.py "$(CCE)" extracted/cce

PATCHES := $(sort $(wildcard patches/*.patch))

# The disc and the files it is built from. make disc PROBE=1 builds a test disc
# instead, in build/disc_probe: src/main/main/vdp1_late.s tints the picture red
# while the frame on screen was cut short (VDP1 out of time).
FILES := build/cce_files
DISC_OUT := build/disc
ART := build/art
ifdef PROBE
MAIN := build/main_probe/main.bin
FILES := build/cce_files_probe
DISC_OUT := build/disc_probe
endif
# make disc STAFF_ROLL=1 builds a test disc in build/disc_staffroll: any 1st
# place in a 1P Arcade race goes on to CCE's staff roll, as the win that
# completes all five courses does (patches/probe/staff_roll.s, GitHub #13).
ifdef STAFF_ROLL
PATCHES += patches/probe/staff_roll.patch
FILES := build/cce_files_staffroll
DISC_OUT := build/disc_staffroll
endif
# make disc AUTOTEST=1 builds a disc that plays itself, in build/disc_autotest,
# for a Saturn nobody holds: src/autotest.c in the crash screen's place wins a
# Desert City race, sees the staff roll, and races again (GitHub #13).
ifdef AUTOTEST
PATCHES += patches/probe/staff_roll.patch patches/probe/place_first.patch
FILES := build/cce_files_autotest
DISC_OUT := build/disc_autotest
endif
export AUTOTEST
# make disc BOT=1 builds a disc for the driving bot (docs/bot.md), in build/disc_bot:
# src/bot/loader.c in the crash screen's place loads DAYTONA/BOT.BIN (tools/bot_build.py)
# into the 4 MB extended RAM cart, which plays the game from the pad.
ifdef BOT
FILES := build/cce_files_bot
DISC_OUT := build/disc_bot
endif
export BOT
# make disc CRASH_TEST=illegal (or freeze) builds a disc that crashes itself a
# minute after boot, in build/disc_crashtest, to see the crash screen on a
# Saturn: an illegal instruction, or the main loop standing still (src/crash.c).
ifdef CRASH_TEST
FILES := build/cce_files_crashtest
DISC_OUT := build/disc_crashtest
endif
export CRASH_TEST
# make disc TRACE=1 builds a disc that times each stage of a race tick on both CPUs (docs/cpu_trace.md), in
# build/disc_trace: src/trace/trace.s in the crash screen's place, everything else at its usual address.
ifdef TRACE
FILES := build/cce_files_trace
DISC_OUT := build/disc_trace
endif
# make disc REPLAY=1 builds a disc that races by itself from boot and shows how long both CPUs took (docs/replay.md),
# in build/disc_replay: src/replay, tools/replay_build.py.
ifdef REPLAY
FILES := build/cce_files_replay
DISC_OUT := build/disc_replay
endif
# make disc FULL=1 builds a disc with as many files as the game can find, in build/disc_full, for tools/files_test.py.
ifdef FULL
FILES := build/cce_files_full
DISC_OUT := build/disc_full
endif
# make disc ARCADE=1 builds the disc of a player who gave the disc builder the arcade's ROM too, in build/disc_arcade: the
# coach has lines that only the arcade's has (tools/arcade_voices.py). Without it their file is blank and nothing reads it.
ARCADE_ROM := $(ER)/daytona.zip
ifdef ARCADE
FILES := build/cce_files_arcade
DISC_OUT := build/disc_arcade
endif
# The race program (DAYTONA/RACE.BIN) is built from src/race (docs/race_source.md).
# make disc RACE=<race.bin> takes another build of it (tools/check_moves.py's, with its
# .elf beside it), in build/disc_race.
# A make run by another (release-patch) has it too, as our own.
RACE ?= build/race/race.bin
ifneq ($(RACE),build/race/race.bin)
FILES := build/cce_files_race
DISC_OUT := build/disc_race
endif
export RACE
# The menu (DAYTONA/SLCT.BIN) is built from src/menu.
MENU ?= build/menu/menu.bin
export MENU
# The main program (DAYTONA/0) is built from src/main.
MAIN ?= build/main/main.bin
export MAIN
# The name entry (DAYTONA/NAME.BIN), the backup memory check (DAYTONA/BKUP.BIN), the two-player result
# (DAYTONA/RESULT2P.BIN) and the staff roll (DAYTONA/ENDING.BIN) are built from src/name, src/backup,
# src/result2p and src/ending.
NAME_BIN ?= build/name/name.bin
export NAME_BIN
BACKUP_BIN ?= build/backup/backup.bin
export BACKUP_BIN
RESULT2P_BIN ?= build/result2p/result2p.bin
export RESULT2P_BIN
ENDING_BIN ?= build/ending/ending.bin
export ENDING_BIN
# The race's tables (DAYTONA/CMVDATA.BIN: what the cars drive by, camera shots, pictures of the records) are
# built from src/tuning, and the sound CPU's program (DAYTONA/SDDRVS.TSK) from src/sound.
TUNING ?= build/tuning/tuning.bin
export TUNING
SOUND := build/sound/sound.bin
ifneq ($(MUSIC),95)
PATCHES += patches/options/music_$(MUSIC).patch
FILES := $(FILES)_music_$(MUSIC)
DISC_OUT := $(DISC_OUT)_music_$(MUSIC)
endif

# Our image: the game's programs from src/ (main, race, menu, name, backup, result2p, ending, tuning, sound), byte patches for the
# test discs and the options that have one (patches/probe, patches/options), course quads turned for VDP1 (tools/turn_quads.py) and turned or cut
# as the race draws them (tools/vdp1x.py, a block of SCREEN.BIN), the
# two-player window reflection in another (tools/race_block.py), the player car
# rebuilt from DUSA's (tools/car_convert.py), the computer's cars a second time in DUSA's paint (tools/drone_paint.py), its
# car-select picture rendered from it (tools/car_art.py, tools/car_pictures.py),
# DUSA's engine and tyre sounds in the 1P race sound files (tools/engine_convert.py),
# DUSA's ground (or ground made DUSA's way) under every course (tools/col_convert.py), its
# crowded squares cut for a short search (tools/ground_split.py),
# and DUSA's title, camera work and cars in the attract (tools/build_attract.py,
# tools/title_convert.py), with CCE's own attract as a choice in Options and
# the BGM list with DUSA's '95 songs (tools/options_sound.py), the songs' names for the course
# select (tools/song_pictures.py), the KEY CONFIG page's
# STEERING row (tools/options_keys.py), the ULTIMATE SETTINGS page (tools/options_ultimate.py), DUSA's title on the main menu's press-start
# page too (tools/menu_title.py), ULTIMATE in place of CIRCUIT EDITION under
# the main menu's logo (tools/menu_subtitle.py), the name entry's pictures of the cars
# on DUSA's body (tools/name_art.py, tools/name_pictures.py) and their hoods in the in-car
# view (tools/hoods.py), the backup-memory messages in English
# (tools/backup_messages.py), the save files named for the release
# (tools/save_name.py), and the crash screen (tools/crash.py,
# DAYTONA/CRASH.BIN).
# The cars' art takes minutes and what it is drawn from rarely changes:
# tools/cached.py writes back what a step made last time, in any worktree,
# while nothing it reads has changed. The steps that put code beside the art
# (car_pictures.py, name_pictures.py) are apart from it, and quick.
# tools/steps.py runs them all in one process, for starting Python 27 times took longer than most.
# No test runs here, so none holds a disc up: they are in make check.
# First, tools/housekeep.py has what old tests left cleared in the background, and tools/disk_cap.py stops the build when
# Daytona is near its 50 GB on this PC (docs/disk.md).
disc: extract build/attract/dusa_cars.npz build/attract/course_vis.npz $(MAIN) $(RACE) $(MENU) $(NAME_BIN) $(BACKUP_BIN) $(RESULT2P_BIN) $(ENDING_BIN) $(TUNING) $(SOUND)
	@$(PY) tools/steps.py tools/housekeep.py --if-due \
		+ tools/disk_cap.py --check \
		+ tools/apply_patches.py extracted/cce $(FILES) --base DAYTONA/0=$(MAIN) --base DAYTONA/RACE.BIN=$(RACE) --base DAYTONA/SLCT.BIN=$(MENU) --base DAYTONA/NAME.BIN=$(NAME_BIN) --base DAYTONA/BKUP.BIN=$(BACKUP_BIN) --base DAYTONA/RESULT2P.BIN=$(RESULT2P_BIN) --base DAYTONA/ENDING.BIN=$(ENDING_BIN) --base DAYTONA/CMVDATA.BIN=$(TUNING) --base DAYTONA/SDDRVS.TSK=$(SOUND) $(PATCHES) \
		+ tools/race_syms.py $(FILES) \
		+ tools/turn_quads.py extracted/cce $(FILES) \
		+ tools/vdp1x.py extracted/cce $(FILES) \
		+ tools/race_block.py extracted/cce $(FILES) \
		+ tools/crash.py $(FILES) \
		$(if $(BOT),+ tools/bot_build.py $(FILES)) \
		+ tools/cached.py tools/car_convert.py extracted/dusa extracted/cce $(FILES) \
		+ tools/cached.py tools/drone_paint.py extracted/dusa extracted/cce $(FILES) \
		+ tools/cached.py tools/car_art.py extracted/dusa extracted/cce $(ART) \
		+ tools/car_pictures.py $(ART) extracted/cce $(FILES) \
		+ tools/cached.py tools/engine_convert.py extracted/dusa extracted/cce $(FILES) \
		+ tools/letters_convert.py extracted/dusa extracted/cce $(FILES) \
		+ tools/arcade_voices.py $(FILES) $(if $(ARCADE),"$(ARCADE_ROM)") \
		+ tools/place_voices.py extracted/cce $(FILES) \
		+ tools/cached.py tools/col_convert.py extracted/dusa extracted/cce $(FILES) \
		+ tools/cached.py tools/ground_split.py $(FILES) \
		+ tools/build_attract.py extracted/dusa build/attract $(FILES) \
		+ tools/title_convert.py extracted/dusa extracted/cce $(FILES) build/attract/attract.bin build/attract/cars.blk \
		+ tools/options_sound.py extracted/cce $(FILES) $(MUSIC) \
		+ tools/song_pictures.py extracted/cce $(FILES) $(MUSIC) \
		+ tools/options_keys.py extracted/cce $(FILES) \
		+ tools/options_ultimate.py extracted/cce $(FILES) \
		+ tools/menu_title.py extracted/dusa extracted/cce $(FILES) \
		+ tools/cached.py tools/menu_subtitle.py extracted/cce $(FILES) \
		+ tools/cached.py tools/name_art.py extracted/dusa extracted/cce $(ART) \
		+ tools/name_pictures.py $(ART) extracted/cce $(FILES) \
		+ tools/cached.py tools/hoods.py extracted/dusa extracted/cce $(FILES) \
		+ tools/backup_messages.py extracted/cce $(FILES) \
		+ tools/save_name.py $(FILES) \
		$(if $(TRACE),+ tools/cpu_trace_build.py $(FILES)) \
		$(if $(REPLAY),+ tools/replay_build.py $(FILES)) \
		$(if $(FULL),+ tools/files_test.py fill $(FILES)) \
		+ tools/mkdisc.py "$(CCE_CUE)" $(FILES) $(DISC_OUT) --from "$(DUSA_CUE)" $(DUSA_TRACKS) $(CCE_TRACKS)

# What can be checked once the disc is there, without an emulator: CCE's live code reaches no bytes
# we changed (a literal pool under new code, or a cave something still calls or points at), and the
# race's table of bodies agrees with the liveries. make release runs it before it packs a disc.
check:
	$(PY) tools/cave_check.py check extracted/cce $(FILES)
	$(PY) tools/car_convert.py --check

# A disc with everything in our programs moved, in build/disc_moved (tools/move_prog.py): if the source
# had an address wrong, it would show there. The main program and the race's tables go first, for the others to find them.
MOVED := MAIN=build/main_moved/main.bin RACE=build/race_moved/race.bin MENU=build/menu_moved/menu.bin \
	NAME_BIN=build/name_moved/name.bin BACKUP_BIN=build/backup_moved/backup.bin \
	RESULT2P_BIN=build/result2p_moved/result2p.bin ENDING_BIN=build/ending_moved/ending.bin \
	TUNING=build/tuning_moved/tuning.bin
moved:
	$(PY) tools/move_prog.py main --most 8
	$(PY) tools/move_prog.py tuning
	$(MAKE) moved-others $(MOVED)
	$(MAKE) disc $(MOVED) FILES=build/cce_files_moved DISC_OUT=build/disc_moved

moved-others:
	$(PY) tools/move_prog.py race --most 4
	$(PY) tools/move_prog.py menu
	$(PY) tools/move_prog.py name
	$(PY) tools/move_prog.py backup
	$(PY) tools/move_prog.py result2p --most 28
	$(PY) tools/move_prog.py ending

race: build/race/race.bin

build/race/race.bin: $(MAIN) $(TUNING) tools/build_race.py tools/main_syms.py tools/tuning_syms.py $(wildcard src/race/*.* src/race/*/*.s src/race/*/*.c src/race/*/*.h)
	$(PY) tools/build_race.py

tuning: $(TUNING)

build/tuning/tuning.bin: tools/build_prog.py src/overlay.ld $(wildcard src/tuning/*.s)
	$(PY) tools/build_prog.py tuning

sound: $(SOUND)

build/sound/sound.bin: tools/build_sound.py tools/m68k_as.py $(wildcard src/sound/*.s src/sound/*/*.s)
	$(PY) tools/build_sound.py

menu: $(MENU)

build/menu/menu.bin: $(MAIN) tools/build_prog.py tools/main_syms.py src/overlay.ld $(wildcard src/menu/*.s src/menu/*/*.s)
	$(PY) tools/build_prog.py menu

main: $(MAIN)

build/main_probe/main.bin: tools/build_prog.py src/overlay.ld $(wildcard src/main/*.s src/main/*/*.s)
	$(PY) tools/build_prog.py main --define VDP1_LATE --out build/main_probe

build/main/main.bin: tools/build_prog.py src/overlay.ld $(wildcard src/main/*.s src/main/*/*.s)
	$(PY) tools/build_prog.py main

name: $(NAME_BIN)

build/name/name.bin: $(MAIN) tools/build_prog.py tools/main_syms.py src/overlay.ld $(wildcard src/name/*.s src/name/*/*.s)
	$(PY) tools/build_prog.py name

backup: $(BACKUP_BIN)

build/backup/backup.bin: $(MAIN) tools/build_prog.py tools/main_syms.py src/overlay.ld $(wildcard src/backup/*.s src/backup/*/*.s)
	$(PY) tools/build_prog.py backup

result2p: $(RESULT2P_BIN)

build/result2p/result2p.bin: $(MAIN) tools/build_prog.py tools/main_syms.py src/overlay.ld $(wildcard src/result2p/*.s src/result2p/*/*.s)
	$(PY) tools/build_prog.py result2p

ending: $(ENDING_BIN)

build/ending/ending.bin: $(MAIN) tools/build_prog.py tools/main_syms.py src/overlay.ld $(wildcard src/ending/*.s src/ending/*/*.s)
	$(PY) tools/build_prog.py ending

# DUSA's attract cars, recorded once from DUSA running in the debugger (about a minute); a new worktree has them
# from the main checkout, and the blocks below too
build/attract/dusa_cars.npz:
	$(PY) tools/recordings.py $@ || $(PY) tools/attract_record.py $@

build/attract/course_vis.npz:
	$(PY) tools/recordings.py $@ || echo "$@: none recorded, so the attract draws CCE's own choice of blocks (make attract-vis)"

# The course blocks on screen through DUSA's demos (tools/attract_vis.py), recorded
# from a disc built with CCE's own choice of blocks (COURSE_LISTS=0), then the disc
# again with them (several minutes). Again when the attract's camera changes.
export COURSE_LISTS
attract-vis:
	$(MAKE) disc COURSE_LISTS=0
	$(PY) tools/attract_vis.py build/attract/course_vis.npz
	$(MAKE) disc

# Every test that needs no emulator, side by side, with the time each took (tools/test_all.py): under 10 minutes. No build
# waits for it. Needs make disc once, for its files.
test: $(RACE)
	$(PY) tools/test_all.py $(RACE) --files $(FILES) --cce "$(CCE)"

# The ones that play a disc in Mednafen for as long as it takes, on Prime (docs/prime.md):
# make test-long CUE=<disc .cue>
test-long:
	$(PY) tools/test_all.py --long "$(or $(CUE),$(DISC_OUT)/cce.cue)"

# The driving is exactly what it was before src/race's cleanups: proven, and driven
# (docs/driving_proof.md). Needs make disc once, for the files it checks beside the race program.
driving-test: $(RACE)
	$(PY) tools/driving_test.py $(RACE) --files $(FILES)

# Stick Lab (stickviz/main.cpp): a program of its own on a disc of its own, to feel and
# see the d-pad, CCE stick and new stick steering paths, and (START) the button, CCE
# trigger and new trigger pedal paths, on the Saturn with a 3D Control Pad:
# build/stickviz/disc/stickviz.cue. Its header is CCE's (tools/mkiso.py).
stickviz:
	$(PY) stickviz/build.py build/stickviz
	$(PY) tools/mkiso.py "$(CCE)" build/stickviz/disc stickviz --title "STICK LAB" --load 06004000 0MAIN.BIN=build/stickviz/0MAIN.BIN

# Unmodified CCE with only the VDP1 probe (patches/probe/vdp1_late.s): its own frames
# cut short turn red too, to compare with ours. build/disc_vprobe
probe-cce: extract
	$(PY) tools/apply_patches.py extracted/cce build/cce_files_vprobe patches/probe/vdp1_late.patch
	$(PY) tools/mkdisc.py "$(CCE_CUE)" build/cce_files_vprobe build/disc_vprobe

# The disc builder players download (patcher/): the built disc as changes to the two
# discs it's made from (tools/make_release_patch.py), with each other choice of the
# disc's options as a disc of its own and its changes from the default one, then the
# builder with that inside. The builder also takes rips of DUSA's other regions found
# here (zips, file names without spaces).
DUSA_DUMPS ?= $(wildcard external_resources/dusa_dumps/*.zip)
release-patch:
	$(MAKE) disc MUSIC=95
	$(MAKE) check MUSIC=95
	$(MAKE) disc MUSIC=original
	$(MAKE) check MUSIC=original
	$(MAKE) disc MUSIC=95 ARCADE=1
	$(MAKE) check MUSIC=95 ARCADE=1
	$(PY) tools/make_release_patch.py "$(CCE_CUE)" "$(DUSA_CUE)" build/disc build/release/ultimate.patch $(foreach z,$(DUSA_DUMPS),"$(z)") --option music=95 original:build/disc_music_original --arcade build/disc_arcade

# Windows's builder (Tauri) and Linux's (one static file; its cargo config sets the target)
release: release-patch
	$(PY) tools/disk_cap.py --main-only
	cargo build --release --manifest-path patcher/src-tauri/Cargo.toml
	cd patcher/linux && cargo build --release

# The downloads for GitHub's Releases, named for the version in patcher/src-tauri/Cargo.toml
# (keep tauri.conf.json's and patcher/linux/Cargo.toml's the same): a zip of the Windows
# builder and patcher/README.txt, a tar.gz of the Linux one and patcher/README-linux.txt
release-zip: release
	$(PY) tools/release_zip.py patcher/src-tauri/target/release/daytona-ultimate.exe patcher/README.txt patcher/src-tauri/Cargo.toml build/release
	$(PY) tools/release_linux.py patcher/linux/target/x86_64-unknown-linux-musl/release/daytona-usa-ultimate-builder patcher/README-linux.txt patcher/linux/Cargo.toml patcher/src-tauri/Cargo.toml build/release
