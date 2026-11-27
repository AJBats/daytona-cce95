; Test build only (make disc AUTOTEST=1): every read of the player's place
; (06051F54, 1-based) gets 1st, so the self-playing test (src/autotest.c)
; wins without driving. Assembled into patches/probe/place_first.patch by
; tools/mkpatch.py probe/place_first.
;
; The six reads: the race's exit (06028520), the goal and the results
; (060320AA, 06032EB6, 06033434), the staff roll's test (06033660) and the
; HUD (06044890), each a byte load from the literal's address, here a load
; of 1 into the same register.
.org 06028520
    mov    #1,r3            ; was mov.b @r2,r3
.org 060320AA
    mov    #1,r3            ; was mov.b @r2,r3
.org 06032EB6
    mov    #1,r12           ; was mov.b @r11,r12
.org 06033434
    mov    #1,r6            ; was mov.b @r3,r6
.org 06033660
    mov    #1,r0            ; was mov.b @r1,r0
.org 06044890
    mov    #1,r0            ; was mov.b @r0,r0
