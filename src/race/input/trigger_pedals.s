/* trigger_pedals: ours, not in CCE
 * Moves a pedal toward the analog trigger's target at the button's rates. */

    .balign 4
    /* == Ultimate: trigger_pedals == */
trigger_pedals_gas_approach:  /* r5 = pressed, r6 = target */
    mov.l .L_pool_trigger_pedals_throttle_at, r3
    mov #-120, r7
    bra trigger_pedals_approach
    extu.b r7, r7  /* +0x88, the raw gas */
trigger_pedals_brake_approach:
    mov.l .L_pool_trigger_pedals_brake_at, r3
    mov #-104, r7
    extu.b r7, r7  /* +0x98, the raw brake */
trigger_pedals_approach:  /* r3 = the button's function, r7 = the raw field */
    sts.l pr, @-r15
    mov.l r1, @-r15
    mov.l @(r0, r7), r4
    cmp/eq r4, r6
    bt trigger_pedals_a_flag  /* at the target */
    mov #0, r1  /* the button let go, unless below the target */
    cmp/gt r4, r6
    bf trigger_pedals_a_tick
    mov #-1, r1  /* held: every mask bit */
trigger_pedals_a_tick:
    mov.l r7, @-r15
    mov.l r6, @-r15
    mov.l r5, @-r15
    jsr @r3  /* one tick of DUSA's button */
    nop
    mov.l @r15+, r5
    mov.l @r15+, r6
    mov.l @r15+, r7
    mov.l @(r0, r7), r4
    tst r1, r1
    bt trigger_pedals_a_down
    cmp/gt r6, r4  /* held: no further than the target */
    bf trigger_pedals_a_flag
    bra trigger_pedals_a_flag
    mov.l r6, @(r0, r7)
trigger_pedals_a_down:
    cmp/ge r6, r4  /* let go: no lower than the target */
    bt trigger_pedals_a_flag
    mov.l r6, @(r0, r7)
trigger_pedals_a_flag:
    add #-4, r7
    mov.l r5, @(r0, r7)  /* +0x84 / +0x94: pressed */
    mov.l @r15+, r1
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_trigger_pedals_throttle_at:
    .4byte throttle_throttle  /* patches/throttle.s (r1 = pad word, r13 = key config) */
.L_pool_trigger_pedals_brake_at:
    .4byte brake_button  /* CCE's brake input with patches/brake_pedal.s */
    .balign 4
