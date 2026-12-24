# How the maps of the other programs are made, and how good they are

`tools/disasm_prog.py` turns one of CCE's programs into source: where each function starts and ends, what is code
and what is data, and which words are addresses. The race program's map was made by hand, over months, in
saturn-daytona-cce-re. The tool's maps are made without that work, so it was tried on RACE.BIN first and its
result compared with that map (at 62b444de, 2026-12-24). The tool was corrected on that program too, so the result
says how well it can do, not how well it does on a program nobody has mapped. That is what the checks below are for.

| | the map made by hand | the tool | both |
|---|---|---|---|
| Addresses (words that move when code does) | 1,504 | 1,504 | 1,504 |
| Instructions | 57,021 | 56,970 | 56,950 |
| Function starts | 753 | 823 | 737 |

- **Addresses:** none missed, none that is only a number. A wrong one here is what breaks a game when code moves.
- **Instructions:** of the 71 the tool leaves as data, 46 are in tables the hand map has as instructions, and the rest
  is in code nothing calls, or is code the program copies over other code. Of the 20 only the tool has, one is a branch
  in unused code (0604573E) that the hand map keeps as a number.
- **Function starts:** where the maps differ, the bytes and the addresses are the same and only the cut differs.
  Seven places in use are blocks of handwritten drawing and arithmetic code that several functions jump into: functions in the hand map,
  labels in the tool's. The tool has more starts because it gives a file of its own to each handler a table names,
  to each routine a `bsrf` calls, and to pieces nothing calls.

## What goes wrong, and the check for it

These all happened on the race, by hand or by the tool.

1. **Numbers that read as an address.** `0E0C0A08 06040200` is a table of bytes. The tool takes a word in data for
   an address only if it leads to the start of something, and prints nothing about the ones it leaves: look at every
   address in data that has no others beside it. The menu had one, at 0603F608 (`--not-address`).
2. **Addresses read as code.** `0603 5F33` is also `bsrf r6`. Tables of addresses, runs of numbers and code that uses the
   stack pointer as a number are turned down.
3. **Data in the middle of code**, and code after data. List what is neither code nor a constant some code loads, in the
   part of the program that has code, and look at each. In the menu 0xFFFF filler and 14 small tables are left.
4. **A function's start put too late**, after its first instructions. Starts come from calls, addresses and
   where the code before ends, not from what the first instruction looks like.
5. **Offsets in jump tables** (`braf`, `bsrf`) are distances, not addresses, and go wrong without a word when code moves. They
   are written as differences of labels.
6. **Addresses past the cache** (2605xxxx): written as the label + 0x20000000. The race had three in our own code,
   the menu has two in code nothing calls.
7. **Addresses put together from halves** (`mov.w`, `shll16`): looked for, none in the menu.
8. **Code that writes code.** The program copies instructions over others. The copies have to stay in one piece, and the
   place they go is an address. The drawing library has this, and it is in every program that has the library.
9. **Addresses other programs know.** The main program enters each of these at 06028000 and knows no other address in the
   menu. Our own code does: tools/car_pictures.py, options_keys.py, options_sound.py, src/menu_title.c, src/autotest.c.
