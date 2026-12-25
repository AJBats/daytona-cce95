/* unused_third_fade_step: CCE's 0602CFFE-0602D053
 * The same step for a third set of variables (0605398E) */
    .global unused_third_fade_step
unused_third_fade_step:
    mov.l .L_third_fade_speed_0602D094, r7
    mov.l .L_third_fade_0602D098, r6
    mov.l .L_third_blend_0602D09C, r4
    mov.b @r6, r0
    cmp/eq #0x0, r0
    bt/s .L_0602D050
    mov #0x0, r5
    cmp/eq #0x1, r0
    bt .L_0602D018
    cmp/eq #0x2, r0
    bt .L_0602D034
    bra .L_0602D050
    nop
.L_0602D018:
    mov.w @r4, r2
    shll8 r2
    mov.l .L_pool_0602D08C, r3
    mov.w r2, @r3
    mov.w @r7, r2
    mov.w @r4, r1
    sub r2, r1
    mov.w r1, @r4
    mov.w @r4, r0
    cmp/pl r0
    bt .L_0602D050
    mov.w r5, @r4
    bra .L_0602D050
    mov.b r5, @r6
.L_0602D034:
    mov.w @r4, r2
    shll8 r2
    mov.l .L_pool_0602D08C, r3
    mov.w r2, @r3
    mov.w @r7, r2
    mov #0x1F, r7
    mov.w @r4, r1
    add r2, r1
    mov.w r1, @r4
    mov.w @r4, r2
    cmp/ge r7, r2
    bf .L_0602D050
    mov.w r7, @r4
    mov.b r5, @r6
.L_0602D050:
    rts
    nop
