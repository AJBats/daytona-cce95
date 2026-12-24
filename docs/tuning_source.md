# The race's tables, CMVDATA.BIN

`src/tuning` is DAYTONA/CMVDATA.BIN, 20,480 bytes the race program loads at 002DC000: what the cars drive by, how they turn
over, the camera shots of CCE's attract mode and of the ending, and the pictures of the records on screen. It is
data only. `make disc` builds it (`make tuning` alone), the same byte for byte as CCE's file with our one patch was (df1f139a...).

| File | What |
|---|---|
| cars.s | drag of the air and the grass, the automatic's shifts, the gears, how far a car reaches, 12 torque curves |
| torque_curves.s | which curve each car has, automatic and manual |
| flips.s, turns.s | how a car turns over, and two curves it spins by |
| record_pictures.s, record_lists.s | the pictures of the records and the lists that lead to them |
| attract_shots.s, attract_scripts.s | the cameras of CCE's attract mode |
| ending_shots.s, ending_scripts.s | the cameras of the ending |

- **Tables can be edited and moved.** The race finds each by its label, `tuning_<label>` (tools/tuning_syms.py), 69 places in all.
  `make moved` puts the files in the opposite order, so an address left as a number would show.
- **The file is full.** The pictures of the race's signs are loaded right after it, at 002E1000, and the build stops if it grows past
  them. `grass_drag_light`, 2 KB that nothing reads since the race has DUSA's surfaces, is the first thing that can go.
- **Names** come from the race code that reads each table. A picture is named for the address it had, where the code doesn't say
  what it shows.
- **Our change** is the automatic's upshift at 7,400 rpm, as DUSA has it (`upshift_rpm` in cars.s).
- tools/driving_test.py has this file's SHA-1, because the driving depends on it. If a table is changed on purpose, its line there
  has to change too.
