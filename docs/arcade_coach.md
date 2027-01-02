# The arcade's coach: his lines, and when he says them

Notes from Sega's arcade game (Daytona USA, Revision A, 1994; docs/arcade_ai.md says how to read its ROM). It has about 30
lines that neither DUSA nor CCE has. Ultimate has them only for a player who adds the arcade's ROM (below). From here come the moments of "Better keep an eye on your time", of the wall, of the touch from behind and of the wrong
way (docs/coach.md).

## How it works

57.5 ticks a second. Two voices' channels, each with a request, the line it is on and a countdown; a request is only taken
while the countdown is 0, otherwise it is lost.

- 0x19524: the coach. Request 0x501A02, line 0x501A1A, countdown 0x501A12. Nothing under 4 s on the clock (0x5010D0, 64 a second).
- 0x196B0: contacts and passing cars. 0x501A04, 0x501A1C, 0x501A14.
- 0x232EFC: the lines, 16 bytes each: the sound command, another for the beginner course, how many ticks it takes, and at
  which count it starts (low half). Command 0xAE21nn is speech nn.
- 0x197F8: the lines by place, once a tick. For each course and number of laps left (0x2332AC) a list of a segment of 8 m, a
  line and a condition, walked in order. The courses lie at CCE's coordinates, so a segment can be found on ours.
- The sound processor's table at 0x2D9C of its program has a sequence for each speech; the note in it leads to the recording.
  The recordings are in the second MultiPCM's ROM (mpr-16493.4, mpr-16494.5), signed 8-bit, about 14.85 kHz.

## Lines by place

0x197F8, when the player's segment (8 m) changes. 0x2332AC has a table a course (0 the beginner's, 1 Seaside, 2 Dinosaur
Canyon) of 16 pointers, by the laps left after this one; a table's rows are 16 bytes: segment, line, condition function, 0.

| speech | line | condition |
|---|---|---|
| 16 | There's a crash coming out of turn three, so watch yourself | beginner course, segment 120, with 3 or 7 laps left (and 10, 12); no crash is looked for |
| 21 | Coming down to the finish line | beginner course, last lap, segment 140 |
| 22 | You're in the final stretch | the other two, last lap, near the end |
| 23 | Try to make a hole through there | two cars ahead within 2 segments |
| 2F | You can take him | the next car within 1 segment. Beginner course: segment 110 with 2, 5, 6 laps left, 100 with 3, 40 with 4. Seaside: without a condition, once, at the checkpoint of the second to last lap at segment 730 (table at 0x28057BC, line 57) |
| 30 | Watch that red line on the tach | 180 km/h and 7,800 rpm or more |
| 26 | You're running a good race | 260 km/h or more |
| 28 | What's your speed in the turns? | 260 km/h or more |
| 2A | Try to stay low in them turns | 260 km/h or more |
| 2E | You're looking good | 260 km/h or more |
| 2C | Better pick it up a little | 100 km/h or less |
| 27, 2D | Careful, you'll melt the tires; You're slipping and sliding | sliding |
| 29 | You got plenty of gas | beginner course with 2 laps left; Dinosaur Canyon, last lap; and some checkpoints |
| 31, 33 | You're falling way behind; You're running last | in last place |
| 63-6B | You're running first ... ninth | that place |

## Lines by event

| speech | line | when |
|---|---|---|
| 12, 13 | This is your crew chief ... | before the start: 12 the rolling one of the beginner course, 13 the others |
| 05, 06, 07, 08 | Seven, five, two laps to go; the final lap | checkpoints, by how many are left (0x13B9C; tables at 0x280538C) |
| 25 | Check your position | 10 s left (0x4104) |
| 20 | Better keep an eye on your time | 6 s left (0x4108) |
| 11 | Turn around, you're heading the wrong way | 0xBC20; again after 151 ticks |
| 14 | Try to go easy on the car | any touch of a wall for 2 ticks (0x16B84); again after 121 |
| 0F, 2B | Are you all right?; You're all over the track! Let's see some control! | after a flip, one or the other (0x162BC) |
| 17, 15 | Guard that rear bumper (beginner); Look out behind you | a rear corner of the player's car is inside another car's outline, 1.7 by 4.88 m, and no front corner is (0x14BC4, 0x14E00), and 0xD2 of the player is 0; on the coach's channel, so lost while he speaks; again after 91 ticks |
| 24 | A new winner! (the announcer) | the finish of a race in first place (0x5290); in time attack, a total time that beats the record (0x4290) |

## Recorded, but nothing in the program was found to ask for them

And we're underway here at Daytona. Nice recovery. There's somebody coming up behind you. Someone is drafting you! Careful,
he's gonna slingshot past you! Way to maneuver that car! You're burning up the tires! You're almost a lap off the pace.
You've just been lapped. You're almost out of time! Turn around!

## Whose voice, and the same takes

Measured on the recordings (2027-01-01): their words, their spectrum and pitch against the announcer's and the coach's, and each
95 and CCE recording matched to the arcade's.

- **The announcer** says "Gentlemen, start your engines", both "underway" lines, the white flag, the count and "Go!", "Welcome to
  Victory Lane", **"A new winner!"** and, it seems, the short "Turn around!". All the others are the coach, the crew chief and the
  last lap's two lines included.
- All 17 lines of the 95 coach are the arcade's own takes. So are CCE's, with two that 95 lacks: "Two laps to go" and "You're
  burning up the tires!", which CCE says in a slide.
- None of the lines that only the arcade has is on either Saturn disc, in the race's, menu's, name entry's or results' voices.
  "A new winner!" isn't either: at the results both say "Congratulations! You placed ... first".

## Counted in races

The program in MAME, the player driven by a script, 225 s each; every line that was accepted.

| race | walls, flips | lines | the most frequent |
|---|---|---|---|
| Three Seven | 9, 0 | 31 | easy on the car 6, guard that bumper 5, take him 4 |
| the same, slower | 8, 0 | 35 | guard that bumper 8, easy on the car 6, wrong way 5, take him 3 |
| the same, clumsy | 16, 2 | 25 | easy on the car 5, wrong way 3, all right? 2, guard that bumper 1 |
| Dinosaur Canyon | 4, 2 | 18 | look out behind you 5, stay low 3, easy on the car 1 |
| the same, clumsy | 12, 2 | 17 | easy on the car 6, look out behind you 2 |
| Seaside | 7, 0 | 10 | look out behind you 3, easy on the car 2 |
| the same, clumsy | 14, 0 | 17 | easy on the car 8, look out behind you 3 |

## Heard in races

All 26 lines that Ultimate takes were said in a race of the program in MAME 0.221, with its sound recorded (17 races,
2027-01-02), and in that sound each request is followed by the recording that the ROM's table gives: matched by computer,
the right one fits at 0.33 to 0.76, any other of the coach's at about 0.1. Running first to ninth, and the slide, came in races where
a script slowed the other cars to give the player a place; the rest need no such help. A script drove throughout.

The rule above, worked out from the logs of 28 different races, agrees with what was said at 206 of 220 places. The others:

- seven "You can take him": the program also wants the byte 0x162 of the player's car set, which the check left out (and ours does).
- three places in a race where the script wrote the place into memory.
- four where another request came in the same tick, or the check was a tick off. A front corner that touches a car asks for line 17, which
  is silent, and so takes the line that was due in that tick. Ours says it.

## In Ultimate

A player who gives the disc builder their own arcade ROM gets them with the 95 coach (docs/options.md; Alan, 2027-01-01), if
there is room and the moment can be read in the arcade's code and shown to be the same in races of both games. The lines that
the arcade never asks for stay out. docs/coach.md says which are in.

They go to low work RAM with the race, a course's own lines only, and are unpacked into sound RAM as he speaks. At 5 bits a
sample the 26 that are in are 46 seconds and 234 KB. Three Seven's are 193 KB, with some 650 KB free behind its ground;
Dinosaur Canyon's 152 KB of some 500; Seaside's 82 KB, of 203 KB free in a race.

**The crash line** is asked for with 3 or 7 laps left after this one, so on laps 1 and 5 of 8, and no crash is looked
for. In four whole races in MAME it was said both times in each. It is lost if he is speaking as the player comes there.
