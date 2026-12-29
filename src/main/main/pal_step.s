/* pal_step: ours, not in CCE
 * Full speed on a 50 Hz Saturn: the race's sixth step for every five pictures.
 *
 * The game takes one step a picture and shows a picture every two VBlanks: 30 a second at 60 Hz, 25 at 50 Hz. Its
 * speeds, timers, recorded races and handling all count in steps, so they stay as they are, and at 50 Hz every fifth
 * pass of the main loop takes a step more, before its own, that isn't drawn: 30 steps a second again.
 *
 * The program that runs says each time that it can take one (extra_step_allowed: src/race/ai/ai_split.s, for a race
 * that has begun) and looks at extra_step for what to leave out (src/race/race/undrawn_step.s). Over the link cable
 * both consoles take it at the same step or not at all. It drives on the pads they have just swapped, as one console's
 * extra step does on the pads it has just read, so nothing more crosses the cable.
 *
 * tween says where the picture of this pass stands between the last two steps, for the race to draw it there
 * (src/race/race/tween.s): the pictures are 1.2 steps apart, the steps 1, 1, 1, 1 and 2.
 *
 * r0 = the program's answer if its extra step ended it, else 0. Called before the program's own step. */
    .global pal_step
pal_step:
    mov.l .L_pal_step_allowed, r1
    mov.b @r1, r0
    mov #0x0, r2
    mov.b r2, @r1
    mov.l .L_pal_step_tween, r3
    mov.b r2, @r3
    tst r0, r0
    bt .L_pal_step_none
    mov.l .L_pal_step_tvstat, r1
    mov.w @r1, r0
    tst #0x1, r0  /* PAL */
    bt .L_pal_step_none
    mov.l .L_pal_step_pictures, r1
    mov.b @r1, r0
    add #0x1, r0
    cmp/eq #0x5, r0
    bt .L_pal_step_take
    mov.b r0, @r1
    add #0x1, r0
    mov.b r0, @r3
.L_pal_step_none:
    rts
    mov #0x0, r0
.L_pal_step_take:
    mov.b r2, @r1
    mov #0x1, r0
    mov.b r0, @r3
    sts.l pr, @-r15
    mov.l .L_pal_step_extra, r1
    mov #0x1, r0
    mov.b r0, @r1
    mov.l .L_pal_step_program, r5
    mov.l .L_pal_step_call_r5, r3
    jsr @r3
    mov #0x0, r4
    mov.l r0, @-r15
    mov.l .L_pal_step_tasks_run, r3
    jsr @r3
    nop
    mov.l .L_pal_step_fade_step, r3
    jsr @r3
    nop
    mov.l .L_pal_step_cd_fade_step, r3
    jsr @r3
    nop
    /* A button is newly pressed for one step only. */
    mov.l .L_pal_step_pads, r1
    mov #0x4, r3
    mov #0x0, r0
.L_pal_step_pad:
    mov.w r0, @(2, r1)
    mov.w r0, @(4, r1)
    dt r3
    bf/s .L_pal_step_pad
    add #0xC, r1
    mov.l .L_pal_step_link_records, r1
    mov.w r0, @(2, r1)
    mov.w r0, @(4, r1)
    add #0x14, r1
    mov.w r0, @(2, r1)
    mov.w r0, @(4, r1)
    mov.l .L_pal_step_extra, r1
    mov.b r0, @r1
    mov.l @r15+, r0
    lds.l @r15+, pr
    rts
    extu.b r0, r0
    .balign 4
.L_pal_step_allowed:
    .4byte extra_step_allowed
.L_pal_step_tvstat:
    .4byte VDP2_TVSTAT
.L_pal_step_pictures:
    .4byte pal_pictures
.L_pal_step_extra:
    .4byte extra_step
.L_pal_step_tween:
    .4byte tween
.L_pal_step_program:
    .4byte 0x06028000
.L_pal_step_call_r5:
    .4byte call_r5
.L_pal_step_tasks_run:
    .4byte tasks_run
.L_pal_step_fade_step:
    .4byte fade_step
.L_pal_step_cd_fade_step:
    .4byte cd_fade_step
.L_pal_step_link_records:
    .4byte link_records
.L_pal_step_pads:
    .4byte pads
    /* 1: the program can take an extra step. It says so in each of its steps. */
    .global extra_step_allowed
extra_step_allowed:
    .byte 0x00
    /* 1 while the extra step runs. */
    .global extra_step
extra_step:
    .byte 0x00
    /* 0: a picture shows the last step. 1 to 5: it shows the one before it, and 0 to 4 fifths of the way to the last. */
    .global tween
tween:
    .byte 0x00
    /* Pictures since the last extra step. */
    .global pal_pictures
pal_pictures:
    .byte 0x00
    /* 1: both consoles of a linked race are 50 Hz ones. */
    .global link_pal
link_pal:
    .byte 0x00
    .balign 4
