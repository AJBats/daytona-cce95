/* check_all_courses_won: CCE's 06033656-060336C7
 * r0 = 1 the first time that all five courses have been won. */
    .global check_all_courses_won
check_all_courses_won:
    mov.l .L_pool_060336B4, r2
    mov.b @r2, r3
    tst r3, r3
    bf .L_0603368E
    mov.l .L_RACE_PLACE_060336B8, r1
    mov.b @r1, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0603368E
    mov.l .L_pool_060336BC, r3
    mov #0x1, r2
    mov.b @r3, r0
    cmp/ge r2, r0
    bf .L_0603368E
    mov.l .L_pool_060336C0, r3
    mov.b @r3, r0
    tst r0, r0
    bf .L_0603368E
    mov.l .L_pool_060336C4, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x1F, r0
    bf .L_0603368E
    mov.l .L_pool_060336C0, r2
    mov #0x1, r4
    mov.b r4, @r2
    rts
    mov r4, r0
.L_0603368E:
    mov #0x0, r0
    rts
    nop
.L_wpool_06033694:
    .2byte 0x0700
.L_wpool_06033696:
    .2byte 0x012C
    .balign 4
.L_SCENE_TICKS_06033698:
    .4byte SCENE_TICKS
.L_PADS_0603369C:
    .4byte PADS
.L_COURSE_060336A0:
    .4byte COURSE
.L_pool_060336A4:
    .4byte SHARED_LAST_SECTIONS
.L_pool_060336A8:
    .4byte RACE_SECTION_TIMES
.L_RACE_LAPS_060336AC:
    .4byte RACE_LAPS
.L_pool_060336B0:
    .4byte DAT_0604EF08
.L_pool_060336B4:
    .4byte SHARED_MODE
.L_RACE_PLACE_060336B8:
    .4byte RACE_PLACE
.L_pool_060336BC:
    .4byte SHARED_SKILL
.L_pool_060336C0:
    .4byte SHARED_ALL_WON_SEEN
.L_pool_060336C4:
    .4byte SHARED_WON_SKILL_1
