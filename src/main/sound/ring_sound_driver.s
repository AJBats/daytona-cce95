/* ring_sound_driver: CCE's 060078D6-060078E7
 * Rings the sound CPU if it has answered the last ring. The main loop calls it every frame. */
    .global ring_sound_driver
ring_sound_driver:
    mov.l .L_pool_060079D4, r5
    mov.w .L_wpool_060079D2, r4
    mov.b @r5, r3
    extu.b r3, r3
    tst r4, r3
    bf .L_060078E4
    mov.b r4, @r5
.L_060078E4:
    rts
    nop
