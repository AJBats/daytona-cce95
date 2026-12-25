/* coach_speaking: CCE's 06007D70-06007D93
 * r0 = 1 while the driver plays something on control 6 or 7, where the coach's lines are. */
    .global coach_speaking
coach_speaking:
    mov.l .L_pool_06007D8C, r3
    mov.b @r3, r4
    mov.l .L_pool_06007D90, r2
    extu.b r4, r4
    mov.b @r2, r5
    extu.b r5, r5
    or r5, r4
    tst r4, r4
    bt .L_06007D86
    rts
    mov #0x1, r0
.L_06007D86:
    mov #0x0, r0
    rts
    nop
    .balign 4
.L_pool_06007D8C:
    .4byte SOUND_CONTROL_6
.L_pool_06007D90:
    .4byte SOUND_CONTROL_7
