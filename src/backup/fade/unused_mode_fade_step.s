/* unused_mode_fade_step: CCE's 0602CF7E-0602CFD9
 * Moves NBG3's blend ratio (CCRNB) mode_fade_speed a call. */
    .global unused_mode_fade_step
unused_mode_fade_step:
    mov #0x0, r7
    mov.l .L_DAT_0603E2F4_0602D080, r6
    mov.l .L_DAT_0603E2F6_0602D084, r4
    mov.l .L_DAT_0603E302_0602D088, r3
    mov.w @r3, r5
    mov.w @r4, r2
    extu.w r5, r5
    mov.b @r6, r0
    shll8 r5
    cmp/eq #0x0, r0
    bt/s .L_0602CFD6
    or r2, r5
    cmp/eq #0x1, r0
    bt .L_0602CFA2
    cmp/eq #0x2, r0
    bt .L_0602CFBC
    bra .L_0602CFD6
    nop
.L_0602CFA2:
    mov.l .L_pool_0602D08C, r3
    mov.l .L_mode_fade_speed_0602D090, r0
    mov.w r5, @r3
    mov.w @r0, r2
    mov.w @r4, r1
    sub r2, r1
    mov.w r1, @r4
    mov.w @r4, r3
    cmp/pl r3
    bt .L_0602CFD6
    mov.w r7, @r4
    bra .L_0602CFD6
    mov.b r7, @r6
.L_0602CFBC:
    mov.l .L_pool_0602D08C, r2
    mov.w r5, @r2
    mov.l .L_mode_fade_speed_0602D090, r0
    mov #0x1F, r5
    mov.w @r0, r1
    mov.w @r4, r0
    add r1, r0
    mov.w r0, @r4
    mov.w @r4, r3
    cmp/ge r5, r3
    bf .L_0602CFD6
    mov.w r5, @r4
    mov.b r7, @r6
.L_0602CFD6:
    rts
    nop
