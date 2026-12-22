/* FUN_06046E0E  0x06046E0E-0x06046E63  (generated naked asm shim) */

/* Ultimate, line_direction (from DaytonaDecompV2 patches/line_direction.s):
 * Each polygon partly in view drawn from its edge nearer the screen
 * (docs/performance.md, "Line direction"). Assembled into
 * patches/line_direction.patch by tools/mkpatch.py.
 *
 * VDP1 draws a distorted sprite or polygon as lines from its edge A-D to its
 * edge B-C. A line stops once it leaves the clip window, but VDP1 steps
 * every pixel of it before it enters (Mednafen's drawn_ac test,
 * src/ss/vdp1_common.h). Drawn from B A D C with the horizontal flip
 * toggled, the picture is the same and each line runs the other way.
 *
 * CCE's corner writer for a polygon partly in view (06047588, from the quad
 * path at 060469E8 and the triangle path at 06046A6C) turned the command to
 * start at a corner in view, or the corner nearest the centre, through the
 * flips. It now starts from B-C when A and D lie further past CCE's view box
 * than B and C do, and from A-D otherwise. A corner's distance past the box
 * is the larger of its x and y overshoots. The box is @(24,gbr): half-width
 * and half-height about the local origin, the box CCE's own in-view tests
 * use. Only the edge the lines start from matters for VDP1's time, so CCE's
 * other turns are dropped. A gouraud command keeps its corners: its colour
 * table follows them.
 *
 * A polygon past the guard band (06046E0E) is cut to it in up to three
 * commands. After the cut's last step (060472CC) each of them goes through
 * the same choice, its corners read back from the list.
 */

int FUN_06046E0E(void) asm {
        sts.l pr, @-r15
        mov.l r8, @-r15
        mov.l r10, @-r15
        mov.l r11, @-r15
        mov.l r12, @-r15
        mov.l r13, @-r15
        bsr FUN_06046EBC
        nop
        mov r9, r0
        mov.l r0, @(164, gbr)
        bsr FUN_06046FD4
        mov #0x4, r0
        mov.l @(16, r14), r8
        mov.l @(20, r14), r9
        bsr FUN_06047014
        nop
        mov.b @(153, gbr), r0
        tst r0, r0
        bt .L_06046E52
        bsr FUN_06047184
        nop
        mov.b @(154, gbr), r0
        tst r0, r0
        bt .L_06046E52
        /* == Ultimate: line_direction == */
        bsr line_direction_guard_last
        nop
        mov.l @r15+, r13
        mov.l @r15+, r12
        mov.l @r15+, r11
        mov.l @r15+, r10
        mov.l @r15+, r8
        lds.l @r15+, pr
        rts
        nop
    .L_06046E52:
        mov.l @r15+, r13
        mov.l @r15+, r12
        mov.l @r15+, r11
        mov.l @r15+, r10
        mov.l @r15+, r8
        add #0x4, r15
        lds.l @r15+, pr
        rts
        nop
}
