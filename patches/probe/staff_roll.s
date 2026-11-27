; Test build only (make disc STAFF_ROLL=1): any 1st place in a 1P Arcade race
; goes on to CCE's staff roll (ENDING.BIN), every time, as only the win that
; completes all five courses does on a real save (GitHub #13: the credits'
; jingle looping over every race after it, on a Saturn, not in Mednafen).
; Assembled into patches/probe/staff_roll.patch by tools/mkpatch.py
; probe/staff_roll.
;
; After a race, 06033656 sends the race to the staff roll (the race's exit 4,
; the kernel's program 7 at 0601927A) when it is 1P Arcade (002FC233 = 0), the
; place 06051F54 is 1st, 002FC39A is 1 or more, the staff roll hasn't been
; seen (002FC208 = 0) and every course has been won (002FC087 = 0x1F, a bit a
; course); it then sets 002FC208. These two skip the last two tests.
.org 06033678
    nop                     ; was bf: the staff roll seen
.org 06033682
    nop                     ; was bf: not every course won
