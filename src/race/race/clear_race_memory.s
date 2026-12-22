/* clear_race_memory: CCE's 06029A48-06029A5F
 * Clears the race's variables, 0x3318 bytes: from 06051608 up to COURSE. */
    .global clear_race_memory
clear_race_memory:
    mov.l .L_COURSE_06029A5C, r1
    mov.l .L_pool_06029A58, r2
    mov #0x0, r0
.L_06029A4E:
    dt r2
    bf/s .L_06029A4E
    mov.b r0, @-r1
    rts
    nop
    .balign 4
.L_pool_06029A58:
    .4byte 0x00003318
.L_COURSE_06029A5C:
    .4byte COURSE
