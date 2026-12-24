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
| Function starts | 753 | 782 | 733 |

- **Addresses:** none missed, none that is only a number. A wrong one here is what breaks a game when code moves.
- **Instructions:** of the 71 the tool leaves as data, 46 are in tables the hand map has as instructions, and the rest
  is in code nothing calls, or is code the program copies over other code. Of the 20 only the tool has, one is a branch
  in unused code (0604573E) that the hand map keeps as a number.
- **Function starts:** the 20 only the hand map has are places nothing calls: unused code after a return, and pieces
  another function jumps to. Of the 49 only the tool has, 23 are called, most of them a second way into a function of the
  drawing library that the hand map keeps as a label. The rest is unused code, handlers a table names, and pieces.

## The march: no byte unexplained

The rule, Alan's, that kept the race's map honest: start at the first byte, go forward, and leave no gap that isn't
explained. Then a place in the middle of a function, such as a case of a switch, can't pass for a start. `tools/byte_march.py`
checks it. It takes nothing from the tool that made the map but the cuts, and has a decoder of its own.
It goes over the program's bytes as CCE shipped them, because our patches jump from one function's middle into another file:

    python3 tools/byte_march.py <CCE's SLCT.BIN> src/menu --list

- **Blocks:** each starts where the one before ends, from the first byte to the last.
- **Bytes:** every byte of a function is code that is reached from its start, a constant that code loads, a jump table that
  code uses, or filler. What is left is listed with what it is, or as left over if that can't be said.
- **Starts:** a function is followed along every way through it with its stack. If it takes from the stack what
  it never put there, or is reached with another function's registers still on it, it is a piece of that function.
- **Ends:** every way out has put the stack and r8-r14 back, or is listed.

| | bytes | functions | bytes nothing leads to, listed with what they are | left over |
|---|---|---|---|---|
| Menu | 195,761 | 491 (217 in use) | 264 in 19 places | 0 |
| Race, the tool's map | 169,480 | 782 | 724 in 60 places | 0 |
| Main program | 84,000 | 751 (676 in use) | the list prints them | 52, at 06013CEC |
| Name entry | 101,273 | 402 (193 in use) | 287 in 21 places | 104, at 0602DFA8 |
| Backup memory check | 93,861 | 394 (101 in use) | 301 in 20 places | 0 |
| Two-player result | 466,464 | 261 (37 in use) | 258 in 19 places | 0 |
| Staff roll | 32,545 | 24 (17 in use) | 0 | 0 |

The main program's 52 bytes, the only ones of its 84,000 nobody can say anything about, stand after the constants of a routine nothing calls: 060FFC00, a few addresses from 060C0000 up and small
numbers. No program on the disc has the address of any of them.

In the menu, 2 of the 19 places are in functions that are in use: 4 bytes after copy_name's constants (0603F5E4, `25C1 8000`, which
nothing loads), and the text `BUP Version 1.21` at 06057C90. The others are in the drawing library's unused part.
"Explained" is not "used": 125 of the menu's functions have nothing leading to them. The 17 data blocks each have
something in the program that points into them, but what each byte in them means is not checked.

The march took back 15 starts in the menu and 41 in the race that the tool had put in the middle of functions, all of the
menu's in unused code. What is too far from its function to be joined to it, because functions of their own lie between,
keeps its own file, which says "Not a function: a piece of ...". The race has the best examples:

- car_contact_faster (0603A784) jumps to 0603AB66 with its registers on the stack, over a helper that others call,
  and 0603AF00 ends in 0603A784's last lines.
- car_tick (060352E8) goes by a table to the entries of 0604D380, 100 KB further on. It is the one Alan remembers as the
  worst of the hand mapping, and the case to try after every change to the tools: the march must say that 0604D380 is a
  piece of 060352E8.

## The moved disc

`make moved` builds a disc in build/disc_moved with the files of six programs pushed apart by bytes that aren't code: 708 of the main
program's 758 files, 392 of the menu's 499, 295 of the name entry's 410, 308 of the backup check's 402, 196 of the two-player result's 269
and 23 of the staff roll's 26. The race's
code is where it was, but finds the main program's in its new places. The main program and the two-player result have little room after
them, so their files move by at most 8 and 28 bytes, the others' by up to 60.

The first moved menu, played on Alan's PC, found two mistakes in src/menu that no comparison of bytes can show. The backup library's work area was
no longer at a multiple of 4, and the console stopped when the menu started. And the three bytes that say which records page is
shown were cut in two by the edge of a file, so Records showed the wrong page. `python3 tools/file_edges.py` looks for both kinds
in every program and must print 0 places. Files of data that stood next to each other are now one file, and say where they
must be aligned. What is inside one of those files keeps its distances, so only take one apart where the code shows
where a table ends.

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
   menu. Our own code does (tools/menu_syms.py has the list). An address may also be in a file the program loads.

The sound driver isn't in this table because it is a program for another CPU, a 68000, which these tools don't read. It was gone
through the same way (docs/sound_driver_source.md). CMVDATA.BIN is data only (docs/tuning_source.md).
