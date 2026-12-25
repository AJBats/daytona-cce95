/* third_fade_step: CCE's 06034CDE-06034D33
 * The same step for a third set of variables (0605398E); no code that starts it was found. */
    .global third_fade_step
third_fade_step:
    mov.l .L_third_fade_speed_06034D74, r7
    mov.l .L_third_fade_06034D78, r6
    mov.l .L_third_blend_06034D7C, r4
    mov.b @r6, r0
    cmp/eq #0x0, r0
    bt/s .L_06034D30
    mov #0x0, r5
    cmp/eq #0x1, r0
    bt .L_06034CF8
    cmp/eq #0x2, r0
    bt .L_06034D14
    bra .L_06034D30
    nop
.L_06034CF8:
    mov.w @r4, r2
    shll8 r2
    mov.l .L_pool_06034D6C, r3
    mov.w r2, @r3
    mov.w @r7, r2
    mov.w @r4, r1
    sub r2, r1
    mov.w r1, @r4
    mov.w @r4, r0
    cmp/pl r0
    bt .L_06034D30
    mov.w r5, @r4
    bra .L_06034D30
    mov.b r5, @r6
.L_06034D14:
    mov.w @r4, r2
    shll8 r2
    mov.l .L_pool_06034D6C, r3
    mov.w r2, @r3
    mov.w @r7, r2
    mov #0x1F, r7
    mov.w @r4, r1
    add r2, r1
    mov.w r1, @r4
    mov.w @r4, r2
    cmp/ge r7, r2
    bf .L_06034D30
    mov.w r7, @r4
    mov.b r5, @r6
.L_06034D30:
    rts
    nop
