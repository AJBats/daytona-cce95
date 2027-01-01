Daytona USA Ultimate disc builder for Linux, version {version}
https://github.com/AJBats/daytona-cce95

Daytona USA Ultimate is a mod of Daytona USA Circuit Edition for the Sega
Saturn. It keeps Circuit Edition's five courses and two-player mode, and
swaps in the handling, car, road surface and sounds from the original
Saturn Daytona USA. This program builds the disc from your own copies of
both games. No game data is included.


WHAT YOU NEED

- A 64-bit (x86-64) Linux PC or a Steam Deck in Desktop Mode. There's
  nothing to install: the builder is a single file.
- A web browser. The builder opens in a window of its own, drawn by your
  browser. It works best with Chrome, Chromium, Edge, Brave, Vivaldi or
  Firefox, installed normally or from Flathub. With any other browser it
  opens as a tab.
- Rips of your two discs, each as a .cue file and its .bin tracks. A .zip
  of a rip works too.
    - Daytona USA - Circuit Edition (Japan), GS-9100. It has to be this
      release, the one that lets you choose the time of day. No other
      version of Circuit Edition will work, and that includes Championship
      Circuit Edition from the US and Europe.
    - Daytona USA, the original Saturn release. The USA, European and
      Japanese discs all work.
  The builder checks every track against known-good rips of the retail
  discs, and it will refuse a rip that's off by a few samples. To get one
  that passes, use a ripper that corrects for your drive's read offset,
  such as redumper.
- Optional: your own arcade ROM of Daytona USA, as a .zip. With it, the
  Saturn '95 coach says lines that only the arcade has. Everything else is
  the same without it.
- About 700 MB of free space for the disc.


HOW TO USE IT

1. Extract this folder somewhere you can save files, like your home
   folder.
2. Open "daytona-usa-ultimate-builder" from your file manager, or run
   ./daytona-usa-ultimate-builder in a terminal.
3. Click each cover to pick the rip for that game, then press COMBINE.
   CONFIGURE, next to COMBINE, chooses the race music: Saturn Daytona
   USA's versions of The King of Speed, Let's Go Away and Sky High (the
   default), or Circuit Edition's arcade originals. It's also where the
   arcade ROM goes, if you have one.
4. The disc is written to a "Daytona USA Ultimate" folder next to the
   builder, as a .cue file and its tracks. You can play it in an emulator,
   or on a real Saturn with an ODE such as the Satiator.

The builder stops when you close its window.


IF IT WON'T START

- Your file manager opens the file as text, or asks what to do with it:
  choose "Run" or "Execute". If it still won't run, right-click it, open
  Properties, and turn on "Allow executing file as program" (or "Is
  executable"). In a terminal: chmod +x daytona-usa-ultimate-builder
- No window appears: run it from a terminal. It prints the address of its
  page, which you can open in any browser on the same computer. If you
  have no browser (a Steam Deck may not come with one), get Chrome or
  Firefox from Discover. Or build from a terminal (below).
- Clicking a cover says your desktop has no file dialog: the builder
  uses your desktop's own file dialog, and some setups don't have one.
  Build from a terminal (below).


BUILDING FROM A TERMINAL

The builder does the whole job without its window. In the folder you
extracted:

  ./daytona-usa-ultimate-builder --build "<Circuit Edition .cue>" "<Daytona USA .cue>" "<folder to write it in>"

The two discs can go in either order. Each can be its .cue file, a .zip
of it, or the folder its tracks are in. Put quotes around paths with
spaces. For example:

  ./daytona-usa-ultimate-builder --build \
      "$HOME/Games/Daytona USA - Circuit Edition (Japan)/Daytona USA - Circuit Edition (Japan).cue" \
      "$HOME/Games/Daytona USA (USA)/Daytona USA (USA).cue" \
      "$HOME/Games"

To add your arcade ROM, put --arcade "<its .zip>" at the end.

The disc goes in a "Daytona USA Ultimate" folder inside the output
folder. To check a single disc first:

  ./daytona-usa-ultimate-builder --inspect "<a .cue or .zip>"


BETA NOTES

- Players ran beta 1 on a real Saturn from a Satiator, a Saroo, a Fenrir
  and a burned disc, and on a MiSTer. Beta 2's disc ran past 66 minutes,
  too long for the MiSTer, the Fenrir and burned discs. Beta 2.1's runs
  under 63 minutes, shorter than beta 1's. Nobody has tried 2.1 on a
  MiSTer, a Fenrir or a burned disc yet.
- On a PAL Saturn at 50 Hz, races run at full speed, at 25 pictures a
  second for the 30 at 60 Hz. The menus, the staff roll and a race linked to
  a US or Japanese Saturn still run about 17% slower, and there are black
  bars at the top and bottom.
- The Yaba Sanshiro emulator plays no engine sound. Mednafen and real
  hardware do.

If you run into a problem, please open an issue:
https://github.com/AJBats/daytona-cce95/issues

If the builder turned down a disc or stopped with an error, please attach
its log to your issue: the file "Daytona USA Ultimate Builder log.txt" in
the builder's folder. The error message shows where it is too, and its
"show" link opens that folder.

If the game crashes or freezes, a red, blue or purple screen full of
numbers comes up. Please take a photo of the whole screen and attach it to
your issue, and say what you were doing when it happened. Those numbers
tell me where the game went wrong.
