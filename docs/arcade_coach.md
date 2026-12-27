# The arcade's coach: his lines, and when he says them

Notes from Sega's arcade game (Daytona USA, Revision A, 1994; docs/arcade_ai.md says how to read its ROM). It has about 30
lines that neither DUSA nor CCE has. They aren't in Ultimate (Alan, 2026-12-27: "don't worry about the arcade exclusive
lines"); only the moment of "Better keep an eye on your time" was taken from here (docs/coach.md).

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

| speech | line | condition |
|---|---|---|
| 16 | There's a crash coming out of turn three, so watch yourself | beginner course, segment 120, with 3 or 7 laps left (and 10, 12); no crash is looked for |
| 21 | Coming down to the finish line | beginner course, last lap, segment 140 |
| 22 | You're in the final stretch | the other two, last lap, near the end |
| 23 | Try to make a hole through there | two cars ahead within 2 segments |
| 2F | You can take him | the next car within 1 segment |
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
| 11 | Turn around, you're heading the wrong way | 0xBC20 |
| 14 | Try to go easy on the car | a wall (0x16B84) |
| 0F, 2B | Are you all right?; You're all over the track! Let's see some control! | a crash, by its kind (0x162BC) |
| 17, 15 | Guard that rear bumper (beginner); Look out behind you | some contacts with a car (0x14E00) |
| 24 | A new winner! | the finish, with a time that beats the record (0x4290) |

## Recorded, but nothing in the program was found to ask for them

And we're underway here at Daytona. Nice recovery. There's somebody coming up behind you. Someone is drafting you! Careful,
he's gonna slingshot past you! Way to maneuver that car! You're burning up the tires! You're almost a lap off the pace.
You've just been lapped. You're almost out of time! Turn around!

## If they are ever wanted

The extra lines are 67 seconds. At the coach's 6.9 kHz, 4 bits a sample, that is about 230 KB; sound RAM has some 26 KB
free, so they would wait in low work RAM (Seaside has about 200 KB free in a race, 002AA576-002AFFFF and
002B0000-002DBFFF, the other courses more) and be unpacked into sound RAM as he speaks. Worked out, not built. A release would
also carry the arcade's recordings, which no player's Saturn disc has.
