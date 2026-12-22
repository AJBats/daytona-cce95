/* replay_setup: CCE's 060336C8-060336F9
 * Sets up a replay: no sound, no HUD, the player's car. */
    .global replay_setup
replay_setup:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_stop_sounds_060337C8, r3
    jsr @r3
    nop
    mov #0x1, r2
    mov.l .L_pool_060337CC, r3
    mov.b r2, @r3
    mov.l .L_CARS_060337D0, r1
    mov.l .L_CAMERA_CAR_060337D4, r0
    mov.l .L_put_hood_060337D8, r3
    jsr @r3
    mov.l r1, @r0
    mov #0x0, r14
    mov.l .L_pool_060337DC, r2
    mov.l .L_clear_hud_060337E0, r3
    jsr @r3
    mov.b r14, @r2
    mov.l .L_pool_060337E4, r2
    mov.b r14, @r2
    mov.l .L_pool_060337E8, r3
    mov.b r14, @r3
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
