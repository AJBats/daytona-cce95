/* FUN_06047588  0x06047588-0x0604766F  (generated naked asm shim) */
int FUN_06047588(void) asm {
        /* == Ultimate: line_direction == */
        /* Cave: CCE's corner choice (06047588-0604761B), which this replaces; the */
        /* writers after it (0604761C as given, 06047628 from B A D C, horizontal */
        /* flip toggled) stay. */
    line_direction_pick:
        mov.b @(5, r7), r0  /* the draw mode's low byte */
        tst #4, r0  /* gouraud: as given */
        bf .L_0604761C
        sts.l pr, @-r15
        mov.l r8, @-r15
        mov.l @(24, gbr), r0  /* the view box: half-width << 16 | half-height */
        extu.w r0, r8
        shlr16 r0
        mov r0, r9
        bsr line_direction_past_box
        mov r1, r5  /* A */
        mov r5, r0
        bsr line_direction_past_box
        mov r4, r5  /* D */
        add r5, r0
        tst r0, r0
        bt line_direction_pick_go  /* A and D in the box: from A-D */
        bsr line_direction_past_box
        mov r2, r5  /* B */
        sub r5, r0
        bsr line_direction_past_box
        mov r3, r5  /* C */
        sub r5, r0
    line_direction_pick_go:
        mov.l @r15+, r8
        lds.l @r15+, pr
        cmp/pl r0  /* A and D further past it than B and C: from B-C */
        bt .L_06047628
        bra .L_0604761C
        nop
        /* r5 a corner (x << 16 | y): how far it lies past the box (half-width r9, */
        /* half-height r8), the larger of x and y, 0 inside it. r6 used. */
    line_direction_past_box:
        swap.w r5, r6
        exts.w r6, r6
        cmp/pz r6
        bt line_direction_past_x
        neg r6, r6
    line_direction_past_x:
        exts.w r5, r5
        cmp/pz r5
        bt line_direction_past_y
        neg r5, r5
    line_direction_past_y:
        sub r9, r6
        sub r8, r5
        cmp/gt r5, r6
        bf line_direction_past_max
        mov r6, r5
    line_direction_past_max:
        cmp/pz r5
        bt line_direction_past_out
        mov #0, r5
    line_direction_past_out:
        rts
        nop
        /* The guard band cut's last step, then each of its commands (at slot */
        /* @(136,gbr), @(155,gbr) slots of them, in the list at 0601B000) through */
        /* pick. r10 is the cut's own, restored by its epilogue after this returns. */
    line_direction_guard_last:
        sts.l pr, @-r15
        bsr FUN_060472CC
        nop
        mov.w @(136, gbr), r0
        mov.l .L_pool_line_direction_list_at, r7
        shll2 r0
        shll r0
        add r0, r7
        mov.b @(155, gbr), r0
        shlr2 r0
        tst r0, r0
        bt line_direction_guard_out
        mov r0, r10
    line_direction_guard_cmd:
        mov.l @(12, r7), r1
        mov.l @(16, r7), r2
        mov.l @(20, r7), r3
        bsr line_direction_pick
        mov.l @(24, r7), r4
        dt r10
        bf/s line_direction_guard_cmd
        add #32, r7
    line_direction_guard_out:
        lds.l @r15+, pr
        rts
        nop
    .L_pool_line_direction_list_at:
        .4byte 0x0601B000
    .L_0604761C:
        mov.l r1, @(12, r7)
        mov.l r2, @(16, r7)
        mov.l r3, @(20, r7)
        rts
        mov.l r4, @(24, r7)
        nop
    .L_06047628:
        mov.b @(1, r7), r0
        mov #0x10, r6
        mov.l r2, @(12, r7)
        not r0, r5
        mov.l r1, @(16, r7)
        and r6, r5
        mov.l r4, @(20, r7)
        and #0xEF, r0
        mov.l r3, @(24, r7)
        or r5, r0
        rts
        mov.b r0, @(1, r7)
    .L_06047640:
        mov.b @(1, r7), r0
        mov #0x30, r6
        mov.l r3, @(12, r7)
        not r0, r5
        mov.l r4, @(16, r7)
        and r6, r5
        mov.l r1, @(20, r7)
        and #0xCF, r0
        mov.l r2, @(24, r7)
        or r5, r0
        rts
        mov.b r0, @(1, r7)
    .L_06047658:
        mov.b @(1, r7), r0
        mov #0x20, r6
        mov.l r4, @(12, r7)
        not r0, r5
        mov.l r3, @(16, r7)
        and r6, r5
        mov.l r2, @(20, r7)
        and #0xDF, r0
        mov.l r1, @(24, r7)
        or r5, r0
        rts
        mov.b r0, @(1, r7)
}
