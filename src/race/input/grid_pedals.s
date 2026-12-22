/* grid_pedals: CCE's 06037592-060375F5
 * Gas and brake on the starting grid, by button or trigger, at DUSA's rates. */
    .global grid_pedals
grid_pedals:
    /* == Ultimate: grid_pedals == */
grid_pedals_grid_throttle:  /* the button */
    mov.l @(KEYS_HELD_PTR, r13), r1
    mov.w @r1, r1  /* the pad word (sign-extended, as the masks) */
    mov #KEYS_GAS, r2  /* key config: the throttle's mask at +0x18 */
    add r13, r2
    mov.w @r2, r2
    mov #56, r4
    tst r1, r2
    bt/s grid_pedals_t_common
    mov #0, r5
    mov.w .L_wpool_grid_pedals_t_top, r4
    mov #1, r5
grid_pedals_t_common:  /* r4 = target, r5 = pressed */
    mov.w .L_wpool_grid_pedals_raw_throttle, r3
    mov.l .L_pool_grid_pedals_phases, r6
    mov #3, r8
    mov #-1, r9
    bra grid_pedals_step
    mov #1, r10
grid_pedals_grid_athrottle:  /* the analog trigger */
    mov.l @(KEYS_GAS_TRIGGER_PTR, r13), r2
    mov.b @r2, r2
    extu.b r2, r2
    shlr r2
    cmp/pl r2
    movt r5
    mov #56, r4
    bra grid_pedals_t_common
    add r2, r4
grid_pedals_grid_brake:  /* the button; r1 = pad word */
    mov #KEYS_BRAKE, r2  /* key config: the brake's mask at +0x1A */
    add r13, r2
    mov.w @r2, r2
    mov #56, r4
    tst r1, r2
    bt/s grid_pedals_b_common
    mov #0, r5
    mov.w .L_wpool_grid_pedals_b_top, r4
    mov #1, r5
grid_pedals_b_common:
    mov.w .L_wpool_grid_pedals_raw_brake, r3
    mov.l .L_pool_grid_pedals_phases, r6
    add #2, r6
    mov #3, r8
    mov #1, r9
    bra grid_pedals_step
    mov #3, r10
grid_pedals_grid_abrake:  /* the analog trigger */
    mov.l @(KEYS_BRAKE_TRIGGER_PTR, r13), r2
    mov.b @r2, r2
    extu.b r2, r2
    shlr r2
    mov #56, r4
xref_060375F0:
    cmp/pl r2
    bf/s grid_pedals_b_common
    movt r5

/* FUN_060375F6 (CCE's 060375F6-06037653). The code above runs straight on into it */
    .global FUN_060375F6
FUN_060375F6:
    add #32, r2
    bra grid_pedals_b_common
    add r2, r4
grid_pedals_step:  /* r3 = raw field, r4 = target, r5 = pressed, r6 = phase word, */
    /* r8 = step up, r9 = its change on phase 0, r10 = step down */
    mov.w @r6, r7
    add #-1, r7
    cmp/pz r7
    bt grid_pedals_s_phase
    mov #2, r7
grid_pedals_s_phase:
    mov.w r7, @r6  /* 2, 1, 0 */
    mov r3, r2
    add #-4, r2
    mov.l r5, @(r0, r2)  /* pressed flag, the field before raw */
    mov.l @(r0, r3), r11
    mov #56, r2
    cmp/ge r2, r11
    bt grid_pedals_s_rest
    mov r2, r11  /* below rest (CCE's car init leaves 0): rest, */
grid_pedals_s_rest:  /* as DUSA's release floors it */
    cmp/gt r11, r4
    bt grid_pedals_s_up
    cmp/gt r4, r11
    bf grid_pedals_s_store
    sub r10, r11
    tst r7, r7
    bf grid_pedals_s_down
    add #-1, r11
grid_pedals_s_down:
    cmp/gt r11, r4
    bf grid_pedals_s_store
    bra grid_pedals_s_store
    mov r4, r11
grid_pedals_s_up:
    add r8, r11
    tst r7, r7
    bf grid_pedals_s_upped
    add r9, r11
grid_pedals_s_upped:
    cmp/gt r4, r11
    bf grid_pedals_s_store
    mov r4, r11
grid_pedals_s_store:
    rts
    mov.l r11, @(r0, r3)
.L_wpool_grid_pedals_t_top:
    .2byte 0x00BC
.L_wpool_grid_pedals_b_top:
    .2byte 0x00BA
.L_wpool_grid_pedals_raw_throttle:
    .2byte 0x0088
.L_wpool_grid_pedals_raw_brake:
    .2byte 0x0098
    nop  /* align */
    .balign 4
.L_pool_grid_pedals_phases:
    .4byte .L_wpool_grid_pedals_phase_words
.L_wpool_grid_pedals_phase_words:
    .2byte 0x0000  /* throttle */
    .2byte 0x0000  /* brake */
