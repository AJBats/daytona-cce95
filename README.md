# Daytona USA Ultimate

<p align="center"><img src="patcher/ui/art/ultimate.jpg" alt="Daytona USA Ultimate cover" width="480"></p>

This is a mod of Daytona USA Circuit Edition for the Sega Saturn. It keeps
Circuit Edition's five courses and two-player mode, and swaps in the
handling, car, road surface and sounds from the original Saturn Daytona USA.

**This is a beta.** The mod is complete and you can play all of it, but some
parts haven't had much testing. The [beta notes](#beta-notes) say which.

**Beta 2.1** fixes beta 2's trouble booting on a MiSTer, a Fenrir ODE or a
burned CD: the disc is short enough again. To make room, it carries one
version of The King of Speed, Let's Go Away and Sky High, and you choose
which in the disc builder.

**Known issue:**
- **On a Saroo, a soft reset (A+B+C+Start) freezes on a blue screen.** Please turn
  the Saturn off and on instead.
- **Wolf and MAX cars on Automatic Transmission cannot shift into 4th gear** For now, avoid this car selection until Beta 3 which will contain the planned fix.

No game data is included. You build the disc yourself from your own copies
of both games, using the disc builder described under
[Getting it](#getting-it).

## What's different

### Handling and camera

The car drives just like it does in Daytona USA, and the camera follows it
the same way! Watch all three games take turn 3 of Three Seven Speedway
with the exact same button presses, from the same spot at the same speed.
Ultimate slides through on Daytona USA's line, while Circuit Edition's car
runs wide and smacks the wall.

![The same inputs through turn 3: Circuit Edition, Ultimate and Daytona USA](docs/readme/handling.webp)

### Cars

All eight cars now race with the classic Daytona USA body! The Hornet keeps
its original paint, and the other seven get brand new liveries in the
Daytona USA style, inspired by their Circuit Edition looks. Pick automatic
or manual and you get a different paint job, for 14 new liveries in all!
You'll see them in car select, on the name entry screen and from the in-car
view too.

![Car select: Circuit Edition's cars above, Ultimate's below](docs/readme/cars.png)

### Road physics

No more rocking through the banked turns! This one isn't about the road you
see, which is Circuit Edition's and untouched. It's about the invisible
data underneath it that tells the driving model how banked the road is
under the car. Circuit Edition cut that data into small patches that don't
line up, and the car rocks back and forth as it crosses them. Ultimate
feeds the driving model the same data Daytona USA uses on the three
original courses, and data built the same way for Circuit Edition's two
extra courses. Same track, same graphics, but you'll feel it in the
banking!

![Turn 1's physics data in both games, and how far the car leans on it](docs/readme/road_surface.png)

### Engine and tire sounds

It sounds like Daytona USA too! The engine and the tire squeal are the ones
you remember from the original. Hear them through turn 3 again, with the
music, crowd and announcer muted so nothing gets in the way. Circuit
Edition goes first, then Ultimate, then Daytona USA. Turn your sound on for
this one!

https://github.com/user-attachments/assets/2fed5d19-1d48-43ca-b55b-60a1d5fdcb87

### Attract mode and title screen

Daytona USA's title screen is back, and so is its attract mode! Leave the
game alone and the original demo plays, song and camera work included,
across all three of Daytona USA's courses. You can switch back to Circuit
Edition's attract mode any time with Options > Ultimate Settings, or have the
game pick one at random each time.

https://github.com/user-attachments/assets/d05e6607-a084-4dff-b7e8-08b329be97cb

![The title screen: Circuit Edition's and Ultimate's](docs/readme/title.png)

### Circuit Edition's cars are still there

In car select, press left or right on any of the eight cars to swap between
Ultimate's version and the Circuit Edition original, model and paint
together. Race whichever one you like!

![Car select: left and right on the Hornet](docs/readme/hornet.webp)

### Also!

- Two-player supported!
- Circuit Edition's handling option applied to Daytona USA's driving model,
  for never before seen car handling options!
- The disc is region free and boots on any Saturn.

## Getting it

1. Download the disc builder from [Releases](https://github.com/AJBats/daytona-cce95/releases)
   and unzip it. It's a Windows program, for Windows 10 or 11 (64-bit).
2. Rip your two discs to .cue/.bin. The builder also takes a .zip of a rip.
   - **Daytona USA - Circuit Edition (Japan)**, GS-9100. It has to be this
     release, the one that lets you choose the time of day. No other
     version of Circuit Edition will work, and that includes Championship
     Circuit Edition from the US and Europe.
   - **Daytona USA**, the original Saturn release. The USA, European and
     Japanese discs all work.

   The builder checks every track against known-good rips of the retail
   discs, and it will refuse a rip that's off by a few samples. To get one
   that passes, use a ripper that corrects for your drive's read offset,
   such as redumper or DiscImageCreator.

   Optional: if you also have your own arcade ROM of Daytona USA (a .zip),
   the Saturn '95 coach says lines that only the arcade has. Everything else
   is the same without it.
3. Run the builder. Click each cover to pick the rip for that game, or drop
   the files on the window, then press COMBINE. CONFIGURE, next to COMBINE,
   chooses the race music: Saturn Daytona USA's versions of The King of
   Speed, Let's Go Away and Sky High (the default), or Circuit Edition's
   arcade originals. It's also where the arcade ROM goes, if you have one.
4. The disc is written to a `Daytona USA Ultimate` folder next to the
   builder, as a .cue file and its tracks. You can play it in an emulator,
   or on a real Saturn with an ODE such as the Satiator.

## Beta notes

- Players ran beta 1 on a real Saturn from a Satiator, a Saroo, a Fenrir
  and a burned disc, and on a MiSTer. Beta 2's disc ran past 66 minutes,
  too long for the MiSTer, the Fenrir and burned discs. Beta 2.1's runs
  under 63 minutes, shorter than beta 1's, and it boots in an emulator
  running the Saturn's own CD controller firmware, whose disc check beta 2
  failed. Nobody has tried 2.1 on a MiSTer, a Fenrir or a burned disc yet.
- On a PAL Saturn at 50 Hz, races run at full speed, at 25 pictures a
  second for the 30 at 60 Hz. The menus, the staff roll and a race linked to
  a US or Japanese Saturn still run about 17% slower, and there are black
  bars at the top and bottom.
- The Yaba Sanshiro emulator plays no engine sound. Mednafen and real
  hardware do.

If you run into a problem, please open an issue. If the disc builder turned
down a disc or stopped with an error, attach its log: the file
`Daytona USA Ultimate Builder log.txt` in the builder's folder.

From beta 2 on, if the game crashes or freezes, a red, blue or purple
screen full of numbers comes up. Please take a photo of the whole screen
and attach it to your issue, and say what you were doing when it happened.
Those numbers tell me where the game went wrong.

## Building from source

You need Python 3 and `make`.

1. Put rips of your two discs in `external_resources/`, each with its .cue
   and all of its tracks:
   - `Daytona USA (USA)/Daytona USA (USA).cue`
   - `Daytona USA - Circuit Edition (Japan)/Daytona USA - Circuit Edition (Japan).cue`
2. Create the virtual environment with `python3 -m venv .venv`, then
   install the packages with
   `.venv/bin/pip install numpy pillow opencv-python-headless`
   (`.venv\Scripts\pip` on Windows).
3. Run `make disc`. The disc comes out at `build/disc/cce.cue`.

The liveries are drawn with fonts that come with Windows (Impact, Arial
Black, Franklin Gothic Heavy Italic and Segoe UI), so the disc has to be
built on Windows.

`make release` builds the disc builder, with the patch from the disc you
just built inside it. The builder lives in `patcher/` and is a Tauri app,
so you need Rust for this step. If you want it to accept Daytona USA discs
from the other regions too, put zipped rips of them in
`external_resources/dusa_dumps/`, and replace the spaces in their file
names with underscores. `make release-zip` then packs the builder and
`patcher/README.txt` into the zip that goes up on Releases.

## What's in the repo

- `src/race/`: the race program, Circuit Edition's disassembled with our
  changes in it (`docs/race_source.md`)
- `src/menu/`: the menu program, the same way (`docs/menu_source.md`)
- `src/main/`: the main program, which stays in memory and loads the others
  (`docs/main_source.md`)
- `src/name/`, `src/backup/`, `src/result2p/`, `src/ending/`: the name entry, the
  backup memory check, the two-player result and the staff roll (`docs/small_programs_source.md`)
- `src/sound/`: the sound CPU's program (`docs/sound_driver_source.md`)
- `src/tuning/`: the tables the race drives and films by (`docs/tuning_source.md`)
- `docs/prime.md`: the long emulator tests run on another PC, and how
- `docs/link_cable.md`: Link Battle on two linked emulators, and an open freeze at start-up.
- `docs/ram_map.md`: what every byte of RAM is for. `tools/ram_map.py <address>` answers for one
- `patches/`: the byte patches that are left, for test discs and one of the options
- `tools/`: the patching, disc building and analysis tools
- `docs/`: how the driving code works in both games, and how each patch
  was tested
- `patcher/`: the disc builder
