/* FUN_06037592  0x06037592-0x060375F5  (generated naked asm shim) */
int FUN_06037592(void) asm {
        /* == Ultimate: grid_pedals == */
    grid_pedals_grid_throttle:  /* the button */
        mov.l @(4, r13), r1
        mov.w @r1, r1  /* the pad word (sign-extended, as the masks) */
        mov #24, r2  /* key config: the throttle's mask at +0x18 */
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
        mov.l @(12, r13), r2
        mov.b @r2, r2
        extu.b r2, r2
        shlr r2
        cmp/pl r2
        movt r5
        mov #56, r4
        bra grid_pedals_t_common
        add r2, r4
    grid_pedals_grid_brake:  /* the button; r1 = pad word */
        mov #26, r2  /* key config: the brake's mask at +0x1A */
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
        mov.l @(16, r13), r2
        mov.b @r2, r2
        extu.b r2, r2
        shlr r2
        mov #56, r4
    xref_060375F0:
        cmp/pl r2
        bf/s grid_pedals_b_common
        movt r5
}
