/* unused_mode_fade_step: CCE's 0602E182-0602E1DD
 * Moves NBG3's blend ratio (CCRNB) mode_fade_speed a call. */
    .global unused_mode_fade_step
unused_mode_fade_step:
    mov #0x0, r7
    mov.l .L_DAT_06040010_0602E284, r6
    mov.l .L_DAT_06040012_0602E288, r4
    mov.l .L_DAT_0604001E_0602E28C, r3
    mov.w @r3, r5
    mov.w @r4, r2
    extu.w r5, r5
    mov.b @r6, r0
    shll8 r5
    cmp/eq #0x0, r0
    bt/s .L_0602E1DA
    or r2, r5
    cmp/eq #0x1, r0
    bt .L_0602E1A6
    cmp/eq #0x2, r0
    bt .L_0602E1C0
    bra .L_0602E1DA
    nop
.L_0602E1A6:
    mov.l .L_pool_0602E290, r3
    mov.l .L_mode_fade_speed_0602E294, r0
    mov.w r5, @r3
    mov.w @r0, r2
    mov.w @r4, r1
    sub r2, r1
    mov.w r1, @r4
    mov.w @r4, r3
    cmp/pl r3
    bt .L_0602E1DA
    mov.w r7, @r4
    bra .L_0602E1DA
    mov.b r7, @r6
.L_0602E1C0:
    mov.l .L_pool_0602E290, r2
    mov.w r5, @r2
    mov.l .L_mode_fade_speed_0602E294, r0
    mov #0x1F, r5
    mov.w @r0, r1
    mov.w @r4, r0
    add r1, r0
    mov.w r0, @r4
    mov.w @r4, r3
    cmp/ge r5, r3
    bf .L_0602E1DA
    mov.w r5, @r4
    mov.b r7, @r6
.L_0602E1DA:
    rts
    nop
