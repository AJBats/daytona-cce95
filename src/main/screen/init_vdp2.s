/* init_vdp2: CCE's 0600617C-060061FF
 * Clears the VDP2's memory, sets its registers from a table and resets the fade. */
    .global init_vdp2
init_vdp2:
    mov.l .L_pool_0600627C, r5
    mov #0x0, r4
    mov.w .L_wpool_06006278, r7
    mov r4, r6
.L_06006184:
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x2, r6
    extu.w r6, r3
    cmp/ge r7, r3
    bf/s .L_06006184
    add #0x4, r5
    mov.l .L_vdp2_registers_06006280, r5
    mov.l .L_pool_06006284, r7
    mov.l .L_pool_06006288, r6
    bra .L_060061E2
    nop
.L_060061D6:
    mov.w @r5, r2
    mov.w @(2, r5), r0
    extu.w r2, r2
    add r6, r2
    add #0x4, r5
    mov.w r0, @r2
.L_060061E2:
    mov.w @r5, r3
    extu.w r3, r3
    cmp/eq r7, r3
    bf .L_060061D6
    mov.l .L_pool_0600628C, r3
    mov.l .L_pool_06006290, r2
    mov.w r3, @r2
    mov.l .L_fade_state_06006294, r1
    mov #0x6, r2
    mov.l .L_fade_speed_0600629C, r0
    mov.b r4, @r1
    mov.l .L_fade_level_06006298, r3
    mov.w r4, @r3
    rts
    mov.w r2, @r0
