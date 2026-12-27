# Proving the driving unchanged

`make driving-test` checks that the race program in `src/race` drives exactly as it did before its code was
moved and its code caves cleaned up. It takes about two minutes and ends in PASS or FAIL. Run it after every
change to `src/race` that isn't meant to change how the game plays. `make test` runs it with its deliberate mistakes, beside
the other tests that need no emulator, and prints how long each took.

    make disc                                             (once: it makes the data files that are checked)
    make driving-test
    python tools/driving_test.py build/moves/fit0.bin     (another build, with its .elf and .o beside it)
    python tools/driving_test.py --break                  (checks the test itself: some minutes more)

The **before** is commit 69686d8's race program, the one with all 59 changes of Ultimate in it (SHA-1
c3647619c06915914f847f4e2285cd0a2d9cbc16). The test builds it from git, so no edit to `src/race` can touch it.

## What is proven

The whole race program, not only the driving: from every place the rest of the game enters it, for **any**
input, the two programs

- read the same memory in the same order,
- write the same values to the same places in the same order,
- take the same branches and make the same calls.

`tools/proof/prove.py` walks both programs side by side. It runs each stretch of code up to a branch or call
on formulas instead of numbers, and demands the same formulas from both. Where they go on to has to match in
turn, until nothing is left to check. Code may sit anywhere, and code that was reached by a jump into a cave
and back is the same as code written in place. A pointer into the program has to lead to the same thing in
both. What the walk doesn't understand is a failure.

All 59 patches (316 lines, 8,178 bytes) are looked up in it by address: 8,100 bytes are in the proof. Nothing
in the game runs or reads the other 78: fillers between instructions and constants, and one leftover pointer.

Changes that are meant to do something else, outside the driving, are written down in
`tools/proof/on_purpose.py`: the place, its bytes before and now, and why. The proof puts the before's bytes back
there, in memory, and holds all the rest to the before. It prints the list each time. One more change in such a
place is a failure. The proof says nothing about what these changes do. The drives run the program with them in.
`--break` tries that with each of their bits. The bytes of the patches given above count the 148 of
sector_fallback, which are the before's in the proof, not the ones the program has.

Two of them are in the driving after all: Max's and the secret car's CAR_SLIDE_KIND, 2 for CCE's 0 (2026-12-26). The drives
put them in the before too (`DRIVING` in on_purpose.py), so all else those two do is still held to it, and every other car whole.

The first two, a pointer in draw_course_two_player and sector_fallback_sector_lookup, were looked at on 2026-12-25:

- With them taken back the program is, byte for byte, the one without them.
- Nothing jumps into the lookup, points into it or reads its constants from outside.
- What it leaves in registers is used by nobody: the proof was run with all of them unknown after it.
- It writes the camera's sector and block (+52 to +6C), VIEW_SECTOR and VIEW_BLOCK. With those and the road's
  direction made from them (+56, +6E, +6F) scrambled before every tick, the 66 drives come out the same, and the car
  never reads them.
- With the camera on the map it writes what the old one did (12,610 random places on the 15 maps). Off it, it can pick
  another sector.
- The sectors drawn follow from that, and with AUTOPILOT_ON the computer's cars look at them, for how closely each is
  run (ai_cars_step). So in the attract and the ending, with the camera off the map, those cars may move otherwise.
  While a player drives they don't look.

The next four are one change: in one-player races the master steps computer's cars while the slave still draws
(`src/race/ai/ai_early.s`). Each is a pointer that now leads to a routine there, and with the four put back the program is
the before's again. The routine itself is new, so the proof says nothing about it: it runs the before's own steps in
another order. The test's part for the computer's cars (below) shows that they come to the same, and so does
`tools/same_race.py`, on whole discs with both CPUs at work. It races two discs with the same pad and compares the
race's memory and every computer's car each tick:

    python tools/same_race.py BEFORE.cue BEFORE.elf AFTER.cue AFTER.elf --course dino --slow 100 700 --early

Two players, link and XBAND races, the attract and the ending take the old order: `ai_early_may` says no there.

The last is the jump into the search for the piece of ground under a point. The search is new
(`src/race/course/ground_find_near.s`), and so are the lists it reads (`tools/ground_split.py`, which cuts crowded map
squares into quarters). CCE's own test then runs on the piece found and gives the answer, and that test is in the proof. That the
piece is the one CCE would have found is tested, not proven:

- The pieces themselves are the same bytes in the cut file as in the uncut one. The test compares them without
  `ground_split.py`, which could be the one that is wrong.
- `ground_split.py --check`, which the test runs, compares old and new at some 302,000 points: random ones, and the
  pieces' corners and edges.
- The 66 drives run the before on CCE's lists and this program on the cut ones.
- `tools/same_race.py` races both.

Both searches take a piece of three edges only one way round, so one wound the other way is found by neither. No course has one.

### Files that change the driving on purpose

`on_purpose.py` takes a place back in memory, so it can only hold a change of the same length, outside the driving. The
ghost fix (GitHub 15) rewrites five files of the driving itself, longer and shorter than they were. For those there is
`tools/proof/rewritten.py`:

1. The race is built a second time from the same source, but with these five files as they were (commit 873e2f5, each
   held to its SHA-1). That **held build** is what the proof above proves, whole.
2. The real program is compared with the held build, file by file and byte by byte. The five files' own bytes have to be the
   ones in `rewritten_bytes.txt`, which has labels where addresses go, and is written for a file that starts on a multiple of 4
   and for one that starts 2 past it. Everything else has to be the held build's, and nothing but filler may stand between two
   files. Only a word that
   says where something is may differ (an address the linker put there, a branch, a constant loaded from further on), and
   it has to lead to the same place.

   Places count, not names. How far into its file each label of the five is, is written down in `rewritten_bytes.txt` too, and
   what points into the files is held to that. A label that moved, went or came fails, also where the bytes stay the same. For
   a label outside the files its place in the held build counts, which the proof holds to the before; the five files may
   point only to outside places that the old ones pointed to.
3. The drives run the real program. Writes to what the five files keep for themselves are left out, as each build keeps
   it elsewhere (KEPT_BEFORE, KEPT_NOW); every other write has to be the same.

A sixth file, `grip_filter.s`, gives the Gallop's grip limits a quicker step (2026-12-26). The drives put that step in the
before too, for the Gallop's drives alone (`driving_put_in` in on_purpose.py), so all it does is held to it.

Four things are meant to differ, and the test names them each time (DIFFERENCES):

- **Restart:** a restart from the pause menu starts with clean pedal and steering history. The before carried the last
  race's over. CCE's original starts clean: on its disc, five races with different last buttons, each restarted, drove 600 ticks
  exactly as a race that wasn't restarted.
- **Two players:** the slow release of the gas and the grid's pedals count per player, not one count for both, so either
  car's pedal can be a step off the before's. Each car also has its own ground record: the slave steps the second car while the
  master steps the first (`race_frame_two_player.s`), and both wrote to one, so a car's pitch can differ from the before's. That
  is read in the source, not seen: in 8 starts of 900 ticks on National Park, a build with only the ground record changed
  drove both cars as the before did.
- **Ghost:** the ghost's car drives as it was recorded.
- **The Gallop:** its grip limits.

So one more change in the five files fails in the comparison, and one in any other file fails in the proof. That the
five files do the right thing is not proven. The drives have one car on one CPU, and there the fix changes nothing; what it is
for, two cars at once, was tested in races (OPEN_ISSUES.md). After a change to one of them that was looked at,
`rewritten.py --write` writes the bytes down anew. The files may stand in any order: no file's code runs on into the next, and
the comparison fails if one does.

### A longer program, and variables that moved

The program may grow, and its variables may be anywhere (`tools/proof/variables.py`). `variables_before.json` has each label
of `src/race/ram.s` with its address in the before. The held build is linked with all variables far away from everything
else, at 4A051608, where no other word of the program points. So the proof sees which constants are addresses of variables,
and reads each as the before's address of the same label. An old address that is still in the source as a number wouldn't move
with the variables: that fails, also in a build where they haven't moved. The comparison then holds the real program to the
held build by the same labels. The drives and the computer's cars run the real program with its variables where it has them,
filled from the race's memory, and hold each write to the place its label moved to.

`tools/move_prog.py race --most 4` makes a program with everything moved, `build/race_moved/race.bin`. It has to pass whole.

### A branch that changes the race on purpose

A branch that changes what the computer's cars do, or how the course is drawn, can't be held to the before there. It lists
those files, new ones too, in `tools/proof/changed.txt`:

    python tools/proof/changed.py --add race-source "the computer's cars drive as in the arcade" src/race/ai src/race/race.s build
    python tools/proof/changed.py --list                  (what else differs from that commit)

`build` stands for the assembly made from C files. The proof takes the listed files as they were at that commit, and leaves
the new ones out, so everything around them is still proven and compared. **Of the listed files it says nothing**, and the
test names them each time. A listed file that changes again fails the test until `--add` is run for it once more: that is the
moment to look at it. So list a file only when its change can't be written so that the proof holds, and not a file of the
player's driving: the drives still run the program as it is, and any write that differs fails.

When the computer's cars go through a listed file, their part of the test holds the program to itself: stepped in CCE's order
and stepped early, it has to come to the same.

The proof rests on these, which it doesn't prove:

- **An address isn't used as a number.** Code that did arithmetic on where it is itself would see a move. In
  the before, five instructions use a known address of the program that way. Four ask "is this my own
  routine?" and one compares a pointer to the table it came from, and those are right wherever the
  program is. An address that went through memory or another function first isn't tracked this far.
- **The stack is reached through the stack pointer** where a cleanup removes a call or a saved register.
- **Leftovers a switch makes.** A switch leaves a distance from its table in r0, another number once the code
  moves. 13 functions that the main program or a pointer may call can return with it there. The before does so
  too, so nothing should use it. Any other register that differs when such a function returns is a failure.
- **What is code and what is data in the before.** That comes from `tools/cave_check.py`'s trace and the
  source's listing, corrected by hand in `tools/proof/race.py` (LEFTOVER, STORED, MISREAD, WRITTEN_OVER). A pointer to
  instructions the walk doesn't take fails, and every byte of the program the drives read has to be in the proof.
- **Switch tables have the length `tools/cave_check.py` reads from the before.**
- **Leftover stack bytes.** 14 places in 5 functions of CCE's read stack they never wrote, and find what an
  earlier call left there: old return addresses, which differ when code has moved. An interrupt can change
  them too, in the old build as well. One of the five runs while the car drives, the replay recorder
  (06044344). The main program does the same in the unused bytes of a sound command. The drives clear such bytes first.
- **The prover itself and the reading of the SH-2's instructions are right.** The drives below check that.

## What is tested, not proven

`tools/proof/drive.py` drives the car with both programs and compares every write to memory. It runs the
game's own machine code on memory from real races (four courses, two moments each), through an SH-2 of its
own (`sh2run.py`) that shares nothing with the proof. There are 66 drives: 11 cars, 3 controllers (pad, wheel,
3D pad with stick and triggers), automatic and manual, with random steering, gas, brakes, shifts, spins and flips.
Nearly every instruction of the handling patches runs in them.

The coach says nothing in either program there: they start no line of his, so what he says of the driving isn't compared
(docs/coach.md).

They don't cover Three Seven Speedway, two players, contact with other cars beyond what the saved moments hold,
or the start and the goal. The proof does.

`tools/proof/rivals.py` does it for the computer's cars, on a race of each course with 19 to 39 of them. The before steps
them in CCE's order, the program by `ai_early.s`, with the slave done drawing before any car is stepped, or after none, some
or all of the master's cars. After each tick all of work RAM has to be the same, but for the stacks, the program and the word that holds the slave's
job. It also checks that

- no car's step reads or writes another computer's car, which is what makes the order free,
- nothing is stepped early where `ai_early_may` has to say no: two players, link, XBAND, a pause, a restart, the
  autopilot, the attract, a result, the debug camera, another task first.

- `ai_early.s`, started with random numbers in the registers, gives back those its callers go on with: r8 to r15 and gbr,
  and r3 to r7 too after the wait at the end of draw_course, as `main_wait_slave` leaves them alone.

Where the flags of `ai_early_may` are is written down in `rivals.py`, not read from the program that is tested.

**What this doesn't show:** two CPUs at the same moment. The slave's cars run before or after the master's, and the slave's
drawing, which goes on while the master steps cars, isn't run at all. That the two don't touch each other's memory rests
on `tools/same_race.py`, where both CPUs run, and on reading the source. Nor is the cache there: a mistake in when
`ai_early.s` clears it goes unnoticed. Its `clrmac` could go as well, as no car's step uses what the multiplier held
(tried on 750 steps).

The files the driving reads besides the race program are compared by SHA-1: the cars' tuning
(CMVDATA.BIN) and the ground of each course (CS*_COL.BIN), as it was before its squares were cut (`build/ground`). If one is changed on purpose, its line in
`tools/driving_test.py` changes with it.

The main program can change and move without touching this test. The race program is linked once more with the main program's
labels where they were for the before, and that is what is proven. What the race can get to in `src/main`, from label
to label, is compared with its source then. A file that did change has a line with the reason, and what it was when it was looked at, in
`tools/proof/main_before.py`. When the source gets names and the program stays the same, byte for byte,
`main_before.py --renamed <the tree from before>` takes them over; it checks that the two programs are the same.

## What it can't say

- **Time.** The same work can take longer or shorter once code moves, because of the cache and memory. The
  driving counts frames, so a slower frame drives the same, unless it is so slow that a frame is dropped.
  That also goes for how the two CPUs' work interleaves. `tools/race_compare.py` and a Saturn show that.
- **Whether the before is right.** It proves "the same as before", not "the same as the arcade port".

## When it fails

A line names the place in the before, the place now (as label+offset) and what differs. The first line is
usually the cause; the rest follow from it. If it says "calls r12 with r5 not the same", the call goes through a
register, so the proof can't see which function gets the register that differs. It fails to be safe. Make
the register the same, or load the function's address next to the call.

A label from `tools/race_syms.py` that is gone fails too.

## Checking the test

`--break` makes sure it can fail:

- Two caves are cleaned up for real (`tools/proof/cleanup.py`: the slide's rotation limit and the steering choice
  in the car's setup, written in place, which moves more than half the program). That has to pass.
- The same with one of five mistakes in it (a rounding lost, a comparison turned round, a register in use, a
  constant off by one, a delay slot forgotten) has to fail.
- Random bits are flipped in the patches' code. Each has to be caught, or make no difference (a bit in a
  filler, say), and then the drives have to agree that it doesn't.
- Ten flipped bits in code and data the drives never reach have to be caught by the proof alone.
- Every bit of the rewritten files' bytes is flipped, and random bits of the rest of the program: the comparison with the held
  build has to notice each. Nineteen mistakes are put in the source, one at a time. Twelve are in the rewritten files, six of
  them a label moved or added with the bytes unchanged: the comparison itself has to notice those twelve. Seven are outside: a
  moved label at a file's end and code between two files are the comparison's to notice, the others are the proof's, among them
  a variable written as a number and one mixed up with its neighbor.
- The program made so much longer that its variables move has to pass, and with one variable's address left where it
  was it has to fail.
- One height changed in each course's ground has to be caught, and a moment of the drives' that is missing or there twice.
- Mistakes in `ai_early.s` have to be caught: seven in its instructions, and each flag's address changed for another flag's.
- A race of another course, or without its computer's cars, has to be refused.

The mistakes in the before itself (the caves and the random bits) have nothing to do with today's program. Once they are all
caught the result is kept in `build/proof/kept.json`, until the test's own code or the drives' memory changes; `--all`
makes them again.

On 2026-12-22 every one of the 65,424 bits of the patches' code was flipped, one at a time. 64,194 were caught. The
other 1,230 change nothing the program does, and no drive changed with them:

- 624 are in the 78 bytes nothing reaches, and 317 in `nop`s, where they make an instruction without effect there.
- 45 make an address the uncached one of the same memory. The values are the same, only the time isn't.
- 116 are another way to write the same instruction, or a branch that lands on the `nop` before its target.
- 128 were read by hand: a register set that nothing uses, or an address in a register that is replaced first.

Flips that get through have to be read, not only driven with. The first 7,620 showed three gaps in the proof, since
closed, in places the drives don't reach. The numbers above are the proof's as it is now.

## The drives' memory

The memory the tests start from is the game's, so it isn't in git. One copy, about 11 MB, serves every checkout: it is in
the main folder's `build/proof`, where the cleanup (docs/disk.md) never goes.

`ram` holds the eight moments the drives start from. The test makes them from the driving bot's save states in the main
folder's `build/bot` (`--states DIR` for another place), and fails unless all eight are there, each on its course, no
two the same.

`ram_rivals` holds the five races with computer's cars, and the test fails without them. Each has to be on its own course,
with all its computer's cars, and from a disc whose race program is laid out as the before's: else the pointers in its
memory lead elsewhere. If they are lost, this makes them again from boot. Commit 9ef8048 is the last whose disc has the
before's program (69686d8's own disc doesn't build). In a new checkout that disc takes about an hour, the races then four
minutes. The Mednafen is the one of docs/cpu_trace.md:

    git worktree add --detach ../DaytonaDecompV2-before 9ef8048     (then `make disc` in it, with the folders linked as in any worktree)
    python tools/driving_test.py --rivals build/scratch/rivals --disc ../DaytonaDecompV2-before/build/disc/cce.cue
