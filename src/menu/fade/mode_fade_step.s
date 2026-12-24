/* mode_fade_step: CCE's 06034C5E-06034CB9
 * Moves NBG3's blend ratio (CCRNB) mode_fade_speed a call. */
    .global mode_fade_step
mode_fade_step:
    mov #0x0, r7
    mov.l .L_DAT_06053988_06034D60, r6
    mov.l .L_DAT_0605398A_06034D64, r4
    mov.l .L_DAT_06053996_06034D68, r3
    mov.w @r3, r5
    mov.w @r4, r2
    extu.w r5, r5
    mov.b @r6, r0
    shll8 r5
    cmp/eq #0x0, r0
    bt/s .L_06034CB6
    or r2, r5
    cmp/eq #0x1, r0
    bt .L_06034C82
    cmp/eq #0x2, r0
    bt .L_06034C9C
    bra .L_06034CB6
    nop
.L_06034C82:
    mov.l .L_pool_06034D6C, r3
    mov.l .L_mode_fade_speed_06034D70, r0
    mov.w r5, @r3
    mov.w @r0, r2
    mov.w @r4, r1
    sub r2, r1
    mov.w r1, @r4
    mov.w @r4, r3
    cmp/pl r3
    bt .L_06034CB6
    mov.w r7, @r4
    bra .L_06034CB6
    mov.b r7, @r6
.L_06034C9C:
    mov.l .L_pool_06034D6C, r2
    mov.w r5, @r2
    mov.l .L_mode_fade_speed_06034D70, r0
    mov #0x1F, r5
    mov.w @r0, r1
    mov.w @r4, r0
    add r1, r0
    mov.w r0, @r4
    mov.w @r4, r3
    cmp/ge r5, r3
    bf .L_06034CB6
    mov.w r5, @r4
    mov.b r7, @r6
.L_06034CB6:
    rts
    nop
