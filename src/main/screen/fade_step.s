/* fade_step: CCE's 06006200-06006267
 * A step of the fade: moves fade_level and writes it to the VDP2's colour offset. */
    .global fade_step
fade_step:
    mov.l .L_fade_state_06006294, r6
    mov #0x0, r7
    mov.l .L_fade_level_06006298, r4
    mov.l .L_fade_speed_0600629C, r3
    mov.b @r6, r0
    cmp/eq #0x0, r0
    bt/s .L_06006264
    mov.w @r3, r5
    cmp/eq #0x1, r0
    bt .L_0600621C
    cmp/eq #0x2, r0
    bt .L_06006240
    bra .L_06006264
    nop
.L_0600621C:
    mov.w @r4, r3
    add r5, r3
    mov.w r3, @r4
    mov.w @r4, r2
    cmp/pz r2
    bf .L_0600622C
    mov.w r7, @r4
    mov.b r7, @r6
.L_0600622C:
    mov.w @r4, r2
    mov.l .L_pool_060062A0, r3
    mov.l .L_pool_060062A4, r0
    mov.w r2, @r3
    mov.w @r4, r1
    mov.w r1, @r0
    mov.w @r4, r2
    mov.l .L_pool_060062A8, r1
    bra .L_06006264
    mov.w r2, @r1
.L_06006240:
    mov.w @r4, r0
    sub r5, r0
    mov.w r0, @r4
    mov.w .L_wpool_0600627A, r5
    mov.w @r4, r2
    cmp/gt r5, r2
    bt .L_06006252
    mov.w r5, @r4
    mov.b r7, @r6
.L_06006252:
    mov.w @r4, r3
    mov.l .L_pool_060062A0, r2
    mov.w r3, @r2
    mov.w @r4, r1
    mov.l .L_pool_060062A4, r0
    mov.w r1, @r0
    mov.w @r4, r3
    mov.l .L_pool_060062A8, r1
    mov.w r3, @r1
.L_06006264:
    rts
    nop
