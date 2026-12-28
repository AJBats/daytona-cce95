/* pick_attract: ours, not in CCE
 * Options > ULTIMATE SETTINGS > ATTRACT MODE : RANDOM. next_program calls it for each demo, before the
 * race program is loaded: it leaves DUSA's or CCE's attract in SHARED_ATTRACT, which the demo reads as
 * it always does (load_attract_half, the race's framing_setup). The seed starts as the minute and the
 * second the console was switched on; the CPU's free timer, which the CD drive's loading times shift, goes
 * into it each time. Uses r0 to r3. */
    .global pick_attract
pick_attract:
    mov.l .L_pick_attract_random_at, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_pick_attract_end
    mov.l .L_pick_attract_seed_at, r3
    mov.l .L_pick_attract_timer_at, r2
    mov.b @r2, r1  /* the timer's high byte first: that holds the low one */
    mov.b @(1, r2), r0
    extu.b r0, r0
    shll8 r1
    or r1, r0
    mov.w @r3, r1
    xor r0, r1
    extu.w r1, r1
    tst r1, r1
    bf .L_pick_attract_seeded
    mov #0x1, r1
.L_pick_attract_seeded:
    /* a 16-bit xorshift: 7 up, 9 down, 8 up */
    mov r1, r2
    shll8 r2
    shlr r2
    extu.w r2, r2
    xor r2, r1
    mov r1, r2
    shlr8 r2
    shlr r2
    xor r2, r1
    mov r1, r2
    shll8 r2
    xor r2, r1
    mov.w r1, @r3
    mov r1, r0
    shlr2 r0
    and #0x1, r0
    mov.l .L_pick_attract_choice_at, r1
    mov.b r0, @r1
.L_pick_attract_end:
    rts
    nop
    .balign 4
.L_pick_attract_random_at:
    .4byte SHARED_ATTRACT_RANDOM
.L_pick_attract_choice_at:
    .4byte SHARED_ATTRACT
.L_pick_attract_seed_at:
    .4byte attract_seed
.L_pick_attract_timer_at:
    .4byte SH2_FRC
