/* fade_step: CCE's 0602CE0C-0602CEA5
 * Moves the whole screen's colour offset by fade_speed (3, or 15 in a hurry) a call: up to 0 (fade in) or down to -FFh (fade out). */
    .global fade_step
fade_step:
    mov.l r14, @-r15
    mov.l .L_write_fade_0602CF08, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r13
    mov.l .L_fade_level_0602CF04, r14
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_fade_speed_0602CEFC, r12
    /* Ultimate, logo_skip: CCE sets the step to 3 here; hurry_logos has it now. */
    mov.l .L_fade_state_0602CF00, r10
    mov.w .L_wpool_0602CEFA, r11
    mov.b @r10, r0
    cmp/eq #0x0, r0
    bt/s .L_0602CE98
    mov.w @r14, r5
    cmp/eq #0x1, r0
    bt .L_0602CE3C
    cmp/eq #0x3, r0
    bt .L_0602CE6A
    bra .L_0602CE98
    nop
.L_0602CE3C:
    cmp/eq r11, r5
    bf .L_0602CE46
    mov.l .L_pool_0602CF0C, r2
    jsr @r2
    nop
.L_0602CE46:
    mov.w @r12, r3
    mov.w @r14, r2
    add r3, r2
    mov.w r2, @r14
    mov.w @r14, r1
    cmp/pz r1
    bf .L_0602CE98
    mov.w r13, @r14
    mov.b r13, @r10
    mov.l .L_write_fade_0602CF08, r4
    lds.l @r15+, pr
    mov.l .L_pool_0602CF10, r2
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602CE6A:
    tst r5, r5
    bf .L_0602CE74
    mov.l .L_pool_0602CF0C, r3
    jsr @r3
    nop
.L_0602CE74:
    mov.w @r12, r3
    mov.w @r14, r2
    sub r3, r2
    mov.w r2, @r14
    mov.w @r14, r1
    cmp/gt r11, r1
    bt .L_0602CE98
    mov.w r11, @r14
    mov.b r13, @r10
    mov.l .L_write_fade_0602CF08, r4
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l .L_pool_0602CF10, r2
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602CE98:
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
