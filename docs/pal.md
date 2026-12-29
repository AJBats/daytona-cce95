# 50 Hz Saturns

A race takes 30 steps a second and shows a picture a step, every two VBlanks. A PAL Saturn has 50 VBlanks a second, so
it took 25 steps: the whole game at 5/6 speed. Now a race takes 30 steps there too and shows 25 pictures.

## The steps

Every fifth pass of the main loop takes a step more before its own, which isn't drawn (`src/main/main/pal_step.s`,
`src/race/race/undrawn_step.s`). Whatever counts in steps stays as it is: the handling, the clocks, the computer's cars, the
recorded laps and the ghosts. A button counts as newly pressed for one step only.

The race says in each step that it can take one more (`ai_split_tick_start`), so nothing else does. None are taken:

- in XBAND races, and over the link cable unless both consoles are PAL ones;
- in the '95 demo and its title, which go by the clock. `clock60` in `src/attract.c` turns the VBlanks into 60ths of a second;
- in the menus, the name entry, the results and the staff roll. They run at 5/6 speed.

Over the link cable both consoles have to take the same steps. Each knows whether the other is a PAL one from the settings
they swap before the race (bit 2, `src/race/link/link_exchange_settings.s`). When both are, they count the pictures from the step
in which they have found each other, which is the same one on both, so the extra step falls in the same place
(`src/race/ai/ai_split.s`). It drives on the pads they have just swapped, as one console's does on the pads it has just read:
nothing more crosses the cable. With a US Saturn on the other end both take a step a picture, at the PAL one's pace.

Two other ways were left alone. Sega's European Daytona 95 keeps a step a picture and has about a hundred of its numbers
changed by hand, by 0.8 or 1.25: that is another handling, and laps recorded at 60 Hz wouldn't play back. And 30 pictures
a second on a 50 Hz screen would leave some of them one VBlank, 20 ms, to be drawn in.

## Even motion

With pictures 1, 1, 1, 1 and 2 steps apart the road would jerk five times a second. So the camera, the sky, the players' cars and the computer's
cars are drawn between the last two steps, every picture 1.2 steps from the last (`src/race/race/tween.s`, `tween` in
`pal_step.s`). They get their own places back before anything but the drawing reads them. A picture is up to a step, 33 ms, behind the last step for it.
A cut to another camera isn't blended. A computer's car that didn't step is drawn where it is: they stand still while the race is
paused, after the finish and when the time is out. Wheels, smoke and what moves along the course aren't either.

At 60 Hz `tween` and `extra_step` stay 0 and the race does what it did: `make driving-test`.

## Still so at 50 Hz

The picture is 224 lines, with black bars above and below. A PAL screen has room for 240 or 256, but the signs, the maps and the
split screen are laid out for 224.
