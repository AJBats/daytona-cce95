# '95 liveries on DUSA's body

Every CCE car gets a new livery in the style of DUSA's 1994 cars, gently
inspired by its CCE paint, on DUSA's body (the Hornet's proportions). Each
has an automatic and a manual version, as DUSA's Gallop does, and left or
right in car select switches to CCE's own car. The style reference is
DUSA's 39 rival liveries (tools/drone_sheet.py, build/cars/drones.png;
docs/car_model.md, "DUSA's drones").

The seven were painted afresh on 2026-12-28 (tools/team_liveries.py), for
the user found the first ones "not iconic like the 95 hornet":

| car | automatic | manual | trunk |
|---|---|---|---|
| Gallop #27 | white top, blue sides, red 27 | red top, white sides, blue 27 | Stirrup Syrup, an old tin's oval label |
| Max #2 | yellow top, teal sides, red 2 | teal top, pink sides, yellow 2 | Kerplow, a comic-book bang |
| Phoenix #8 | black top, red sides, yellow 8 | magenta top, orange sides, white 8 | Cinder Salsa, on a burning chili pepper |
| Oriole #16 | yellow top, black sides, red 16 | orange top, blue sides, white 16 | Voltak Plugs, a bolt behind the name |
| Magic #33 | green top, black sides, red 33 | blue top, black sides, red 33 | Hocus Cola, script over a flag |
| Wolf #41 | red top, purple sides, white 41 | silver top, purple sides, yellow 41 | Howler Coffee, script over a flag |
| Balance #99 | white top, orange sides, red 99 | blue top, white sides, orange 99 | Boltaro Tools, slanted letters and speed lines |

The Wolf keeps CCE's 41, the number DUSA's Hornet carries: changing it
would mean changing CCE's own car too, which is kept as CCE shipped it.

How the user settled the style, on the Wolf and the Magic: version 1
(tools/crests.py) gave each car a mascot and an invented sponsor, as the
Hornet has; its colours and trunks were liked, its mascots looked "AI art
gen". Version 2 (tools/plain_liveries.py, CARS) was Sega's own art and
nothing else. The cars are version 2's art with version 1's trunks, the
Wolf in version 1's colours and the Magic in version 2's, and:

- **Hood:** CCE's wordmark, taken from its trunk where nothing covers it,
  and its emblem (horseshoe, fireball, stars, triangle), big, in flat
  colours and hard pixels with a black or white line round them. The only
  shading is a checkered step, as DUSA airbrushes.
- **Number:** straight on the paint, no panel behind it; the Wolf's is
  DUSA's own 41, the others are drawn after it (`crests.digit`).
- **Trunk:** a made-up product of another trade. The user wanted the
  script-and-flag kind on two cars only, so the other five are each sold
  in their own way.
- **Rear quarters:** the name is drawn to the panels' real shape
  (`on_quarter`). The wheel arch cuts them on a slant and they narrow to the
  tail, so letters drawn square in the texture bent at the crease ("really
  breaks up"); each texel now takes what lies at its own place on the car.
  A race draws the panel about 50 pixels long, unfiltered: strokes under two
  texels vanish, and the long names stay a smudge. So the Phoenix, Gallop
  and Balance wear their emblem there (`EMBLEM_SIDES`; `()` gives them
  their names).
- **The pictures** (car select, name entry, the hood in view 1) show the car
  bigger than a race does, so they draw the same art four times finer, its
  diagonal steps cut and its checkers blended (`smooth`).

The first set, in borrowed art (below), stays in tools/liveries.py for
tools/livery_candidates.py. They were the user's picks of 2026-10-29.

## Paint (tools/liveries.py, tools/team_liveries.py)

A paint is the DUSA body's textures as 4bpp pixels plus 29 16-colour
tables, the same layout for every car on DUSA's body, so they all share
car 9's MDL:

| tables | |
|---|---|
| 0, 1, 15 | DUSA's (under-body details, the window strip) |
| 2-7 | DUSA's tables 2-7, at their own numbers: panels, pillars, lights, decals |
| 8 | hood (textures 25, 26, 27, side by side: 72 x 72) |
| 9 | roof number (28, 48 x 48) |
| 10 | trunk (29, 80 x 40) |
| 11, 12 | door number, top (37, 38) and bottom (39) rows: 48 x 40 |
| 13 | rear-quarter lettering (46, 47, 48 left, 42, 41, 40 right, 43, 49 below) |
| 14 | tail (30 spoiler face, 31 plate) |
| 16-28 | the manual livery's 2-14 |

Tables 2-14 hold the automatic livery; patches/livery.s copies 16-28 over
them for a manual car. The two liveries share their pixels: each art
group's pixels are numbered by the pairs of colours they have in the two
liveries, at most 16 pairs a table, so both versions of a car draw the
same shapes in different colours. The door is two groups because DUSA's
own door (three textures on three tables) has 18 colour pairs.

The Hornet's paint (DUSA's Gallop) is DUSA's own. A '95 paint recolours DUSA's manual
tables 2-7 by role (reds to the body colour, yellows to the panel colour,
table 3's greys to the lower body's, each keeping its brightness step; the
tail lights keep theirs and the side window's net takes the scheme's) and
draws the art textures afresh from the car's CCE paint (below).

Texture orientation on DUSA's body: the hood reads from in front of the
car (canvas top at the windshield), the roof number from the car's left
side, the door number upright on both sides, the rear-quarter lettering
front to back on each side.

`liveries.py <dusa dir> <cce dir> <png>` renders every paint in both
versions.

### Borrowed art (2026-10-28, replaced 2026-12-28)

The first liveries were drawn in code (polygon emblems, numbers built
from rectangles after DUSA's 41, Windows fonts without smoothing), and
together looked like a set made by one program. The user asked for a middle ground between CCE's own art
and DUSA's 1994 style, so a car's art is now borrowed (`Borrowed`,
`borrowed_art`):

- **Logo:** CCE's own, from its car drawn from above in its textures'
  colours (`cce_logo`, a rectangle in world units), as each pixel's share
  of dark and of red (`soft_inks`). It is traced to outlines smoothed along
  their length, its small holes (the horseshoe's nails) made ellipses, and
  made symmetric about its own middle (CCE's Gallop logo is 0.04 units off
  the car's), then laid onto DUSA's hood through the hood's faces
  (`texel_world`, `world_cover`), so it keeps its shape across the three
  strips, which cover the hood at different widths.
  Kinds (`logo_kind`): the Gallop's dark and red inks; the Phoenix's
  fireball as one shape (all it draws lit on the black hood), filled with
  our own glow in steps from its bright core; Balance's triangle by nearest
  colour (`logo_inks` against `logo_ground`). Magic's three stars are
  regular five-pointed stars drawn whole (`MAGIC_STARS`, `logo_kind=
  'vector'`), each fitted to the part of it CCE's hood shows: CCE's
  wordmark covers their tops, so a trace cut them off (2026-10-30).
  Max, Oriole and Wolf have no hood logo.
- **Wordmark:** CCE's, drawn up smooth (`drawn_up`) across DUSA's hood and
  to the trunk, the rear quarters and the tail plate: from the textures
  that spell it (the Gallop's trunk; the Phoenix's two rows of them), or
  cut from CCE's hood seen from above, where it is biggest (Max, Oriole,
  Wolf, Balance), by its red, colour, dark or light. Magic's is broken in
  every CCE texture, so it is set in Bookman Old Style Bold; the Phoenix's
  and Wolf's rear-quarter lettering is set in Impact and Arial Black, the
  wordmarks being too tall to read 8 pixels high.
- **Number:** Franklin Gothic Heavy Italic (`NUMBER_FONT`), the nearest of
  32 fonts tried to CCE's own heavy italic numbers; on the roof on a glow as
  DUSA's rivals have theirs, and on the doors.

All of it is drawn on a grid 8 times finer than the texture (`FINE`) and
each texel takes the share its area covers, blended into the colours under
it. A group with more than 16 colour pairs then comes back to 16
(`fit_colours`): the pairs covering 1% of its pixels or more stay as they
are and the rest of the table is the k-means of the edge colours.

Copying CCE's pixels as hard masks had made the logo and the numbers
chunky: DUSA's hood has about half the texels across that CCE's has (41 a
unit in the middle strip against 83). Bigger art textures would fit in the
car file (19 KB free) but were turned down: on the Saturn these textures
are small on screen, and smoothing at DUSA's own sizes is enough.

Candidates: three colourings a car (`BORROWED_CANDIDATES`; sheets by
tools/livery_candidates.py), from which the user picked an automatic and
a manual (`PICKS`).

### The tail (2026-11-01)

The user found the tails drab beside the Hornet's: a plain plate in the
body colour with the wordmark on it. They are now drawn on the Hornet's
own layout (`tail_art`): its spoiler face (texture 30) over its plate (31)
as one 24 x 96 map, its pixels by role. Its lettering goes; its bar along
the spoiler face, with the notch in the middle, and the plate's shading into
the body at its ends stay, in each scheme's colours.

- **Plate:** a dark ground (`tail` in the scheme: ground, emblem colours,
  lettering colours), the car's name lit as the Hornet's HORNET is: bands
  light at the top, darker below, a texel of black round it, bars either
  side. The wordmark where it reads 10 texels tall; Oriole's and Balance's
  don't, so theirs are set in Cooper Black and Rockwell Extra Bold, near
  their CCE wordmarks (`plate`).
- **Emblems** at both ends (`emblem`): the Hornet's wings for the two birds
  (Phoenix, Oriole), as DUSA drew them; a horseshoe with its nails for the
  Gallop (CCE's hood logo), speed chevrons for the Max, a star for the
  Magic, claw marks for the Wolf, Balance's triangle lit on its left face.
  The ones without wings run the spoiler bar on to the ends.

Sheets: the plates (spoiler face over plate, 5 times size) and rear views
beside the Hornet's, from a scratch script over `ninety_five`.

## Files (tools/car_convert.py)

| file | |
|---|---|
| PLCAR09.MDL / .TEX | DUSA's body, the Gallop's paint (1P) |
| PLCAR29.MDL / .TEX | the same, low detail (2P); floor panel at 1/4, grille at 1/2 |
| PLCAR3n.TEX | car n's '95 paint (1P), n from 1: Gallop PLCAR32 to Balance PLCAR38 |
| PLCAR5n.TEX | car n's '95 paint (2P): PLCAR52 to PLCAR58 |

Every paint gives the same MDL (the converter checks), so a '95 car has
only a TEX of its own, padded to the size of the Gallop's. The '95 files
are new on the disc: tools/mkdisc.py adds a file not on the disc at the
end of the data, with a record after the last one in its directory's last
sector (DAYTONA's had room for about 18). Records keep their order, so
the GFS file numbers of the files already there don't change. The game's
table of the directory holds 432 (docs/main_source.md); CCE's held 256.

## Racing one (patches/car_choice.s, patches/livery.s)

- **is_dusa** (060334FC) reads a byte a car (`bodies`, in car_choice.s's
  cave at 0603CC54): 0 CCE's car only, 1 DUSA's body or CCE's as chosen
  (the Hornet and the '95 cars), 3 DUSA's body always (the secret car).
  car_convert.py checks the table against team_liveries.CARS.
- **car_number** gives 9 for a car on DUSA's body, so the load takes
  PLCAR09.MDL (29 in 2P) and patches/livery.s copies the manual tables.
- **tex_load** (0603C734) runs in the TEX load's place (literal at
  0604039C, was 0604828C): for a car on DUSA's body other than the Hornet
  and the secret car, it writes the car's digits over the TEX name
  ("PLCAR3n", "PLCAR5n" in two-player), then loads.
- **The choice** is one byte a player (002FC3A9 + player), flipped by left
  or right on any car with a choice (tools/car_pictures.py's car-select
  code), so it carries from car to car.

Checked in the debugger from a fresh boot (2026-10-28): Arcade on Three
Seven with the Phoenix in automatic (Firebird) and manual (Ember), left on
the Phoenix then automatic (CCE's black Phoenix), the Hornet in manual
(the Gallop's yellow and red); 2P with player 1's Phoenix in manual and
player 2's in automatic. The Gallop's 1P files render pixel for pixel as
before; in 2P only the halved grille differs.

The '95 Gallop, from a fresh boot (2026-10-29): Arcade on Three Seven, its
picture in Derby and, on MT, Rosette; the race in automatic (Derby) and
manual (Rosette); left on it gives CCE's picture and races CCE's Gallop.

All seven, from a fresh boot (2026-10-29): Arcade on Three Seven, each of
the other six's pictures in automatic and in manual, and each raced in
manual; the Oriole raced in automatic (Nightjar); left on the Wolf gives
CCE's picture and races CCE's Wolf; up from the Hornet wraps to the
Balance as before. PICS95.BIN is 134,696 bytes for the seven.

## The computer's cars (tools/drone_paint.py)

SHARED_DRONES (002FD764) at 1 races CCE's cars, at 0, the default, DUSA's: their own shape, in 50 polygons as CCE's have, in their 39 paint jobs, with
their clouds in the windows. The disc carries both: CCE's EMCARnn files and, at the end of the disc, DUCAR39, 19 and 29 (.MDL
and .TEX, 331 KB together), which `make disc` makes from the DUSA disc. load_ai_cars picks the names. EMCAR01, the car of a
race without computer's cars, stays CCE's.

Until 2026-12-28 the option was DUSA's paint on CCE's shape (188c127). The user: CCE's shape doesn't wear it well; can DUSA's
cars go on a diet?

- **DUSA's paint jobs.** Three Seven has 39; Dinosaur Canyon's 19 and Sea-Side's 29 are among them. That is
  how many drones CCE races there too. APROG.BIN has a list a course (06054380, 06056940, 06060A48): 12 bytes a drone, a pointer to its
  new textures, one to its aliases, how many of each. New: 12 bytes, id (bank * 64 + texture), size, colour table, offset in TEX_Cn.
  Alias: 6 bytes, id, the id whose picture it is, colour table. CCE's own two courses take Dinosaur Canyon's 19, as with CCE's files.
  Read this way, Three Seven's 1,872 textures are the ones the real game had in VDP1's memory (a dump of the attract), but for
  8 pixels of an underbody piece.
- **Why not DUSA's cars as they are.** Near 79 polygons, mid 49, far 11, for CCE's 50, 17 and 6; and their pictures, colour
  tables included: 169,820 bytes for Three Seven's 39 (CCE's 82,212), 92,604 for the 19 (48,084). A linked race on Desert City has 2.1 KB
  free with CCE's.
- **The diet, near car.** Gone are the 18 slivers round the wheel arches, the 10 polygons inside them (both are in the sides' pictures
  now, see-through where the wheel shows, dark round it), the roof's six corner pieces (one strip a side instead), two of the five
  floors. The hood keeps its crease, the nose, tail, deck and pillars their polygons. 62 corners (CCE's 58, DUSA's 101).
- **Mid and far** are CCE's 17 and 6 polygons with their corners on DUSA's outline. CCE changes over at 25 and 50 units, DUSA at 12 and 35.
- **The wheels** are CCE's, a little narrower, for DUSA's sides are.
- **Pictures** are DUSA's car seen straight on, through the quad each polygon covers there, in 16 colours, at about CCE's sizes: a
  car's hood is 32 x 32 where DUSA's is 64 x 64. The user (2026-12-28): fine, "a pixelated mess on the saturn anyways".
- **The windows.** In DUSA one picture, 80 x 40, serves the player's car and all 39 drones (their banks' slots all point at
  25C13E98 in the dump), and the scroll follows the player. CCE has one for its drones too, 32 x 32 in a strip of 62 rows
  (WHEEL_PICTURE, in CAREFC.TEX): draw_ai_car moves the picture's address by how far that car has driven, 16 places two rows apart. So
  DUCAR's own strip, DUSA's clouds at 32 x 32, needs no code but its address (AI_GLASS_PICTURE). It is on the windshield, the rear window
  and the sides but for the driver's, which has the net. The player's clouds can't serve: they are there only with a car on DUSA's body.
- **Memory:**

| file | models, CCE | models, 95 | pictures, CCE | pictures, 95 |
|---|---|---|---|---|
| 39: Three Seven | 43,372 | 52,472 | 82,212 | 92,804 |
| 19: Dinosaur Canyon, National Park, Desert City | 22,332 | 26,336 | 48,084 | 49,028 |
| 29: Sea-Side | 32,852 | 39,408 | 65,180 | 70,884 |

  VDP1's memory is tightest on Desert City in a linked race with the computer's cars: 2.1 KB free with CCE's cars
  (docs/ram_map.md). 19's pictures must not outgrow CCE's by more than that. drone_paint.py stops the build if one does (ROOM).
  What the race puts behind the last file has to go by TEXTURE_SPACE, not by CCE's sizes: National Park's road strips
  (src/vdp1x.c) had a fixed place there and overwrote the last 940 bytes of 19, so the near wheels' disc was a grey square.
- **A linked race with another choice on each console** stays in step: raced with the paint alone (2026-12-28), the players' and the
  computer's cars were in the same places on all 326 ticks compared on Desert City and all 700 on Three Seven. Compare it with a sample
  every frame: one a tick can catch a console between the players' step and the computer's cars', which looks like a tick's lead.
  With DUSA's cars on both consoles (2026-12-28, Desert City): the same on all 825 ticks compared, no list late, and the cars'
  pictures in VDP1's memory untouched over the race.
- **Speed.** The same drive with each, in Mednafen with the Saturn's timing (tools/cpu_med.py): Three Seven 400 ticks, Desert City
  and Sea-Side 250 each. VDP1's share of a frame, CCE's cars then DUSA's: 80.4 and 80.2%, 71.7 and 71.7%, 61.0 and 61.0%. No tick was late
  with either. Lists drawn late on Three Seven: 10 and 11. The Saturn hasn't run it.

## Car-select pictures (tools/car_art.py, tools/car_pictures.py, src/menu)

Each '95 car has a picture rendered as the Gallop's is (both liveries,
one set of chars plus a manual remap). They don't fit in the car-select
screen files (the secret car's slot holds the Gallop's, and the files
already reach work RAM low 0x2D9730-0x2F40AC), so they go in a file of
their own, PICS95.BIN, loaded with the screen into work RAM high
060B0000-060ECFFF, which is zero and unused in the menus (the race uses
it). About 19.4 KB a car.

- **Load:** the menu starts the screen file's load through the kernel's
  queued loader (06005C10, SLCT 0602A42A) while course select shows; the
  rewritten dispatch queues PICS95.BIN after ARC, TA, TWO_P and LINK
  (not REC or OPT). Car select's program start, when it comes back from a
  race (Exit in 2P), loads its screen with the loader that waits
  (060058B4, 06028200); the rewritten dispatch loads PICS95.BIN after it,
  for all five screens. Both dispatches were made shorter to make room;
  the file name is in old case 8's dead literals (0602FA84).
- **File:** a tag ('PICS'), a record address for each car from 0 (0 for
  none), the end tag's address, the records, the end tag. A record is the
  chars' size in words and the addresses of its map, remap and chars.
- **Draw:** every car's picture case (0-8) goes to the code; it finds the
  car's record (the Gallop's for the Hornet and the secret car, the
  file's for a '95 car while both tags are there) or goes on to the car's
  own case, as CCE had it, for CCE's picture.

Checked from a fresh boot (2026-10-28): Arcade, the Phoenix's picture in
Firebird and, with the gearbox cursor on MT, Ember; left on the Phoenix
gives CCE's picture and then CCE's Hornet too; every other car's own
picture (Gallop, Max, Oriole, Magic, Wolf, Balance); 2P car select with
player 1's Phoenix and player 2's Gallop; Exit from a 2P race back to
course select, through the waiting load, and the Phoenix's picture
again. Course select takes a moment longer to answer while the file
loads behind it.

## Open

- Two-player with the new cars is untested beyond the Phoenix's (the 2P
  files build the same way).
