/* FUN_060463E4  0x060463E4-0x06046477  (generated naked asm shim) */

/* Ultimate, near_clip (from DaytonaDecompV2 patches/near_clip.s):
 * Model polygons close to the camera DUSA's way. Assembled into
 * patches/near_clip.patch by tools/mkpatch.py.
 *
 * CCE's model vertex transform (060463E4, used by the model draw 060457DC
 * for the cars, their shadows, and course blocks wholly in view and 100
 * units off) marks a vertex nearer than the render context's near distance
 * (+0, 0.5 units), and the polygon submit (06045A2C) drops any polygon with
 * a marked vertex. DUSA's polygon routine (06031DF4, cars and shadows)
 * drops a polygon with a vertex at or behind the camera (z <= 0), or one
 * projected off its screen by DUSA's bounds (060320E6: x outside
 * -400..400, y outside -400..200, from the centre, y down).
 *
 * So when DUSA's attract camera sits beside a car's rear wheel, CCE dropped
 * the body panels running past the camera and left holes. Here, in the
 * attract, a vertex between 1/128 unit and the near distance is projected
 * as any other, its screen position held to VDP1's -1023..1023 so it can't
 * wrap; nearer than 1/128 unit (the divide's k / z would overflow), or
 * behind, it is marked as before. Further than the near distance nothing
 * changes. In a race a near vertex is marked as in CCE: a drone passing
 * beside the chase camera would otherwise draw its nearest panels held
 * out to the screen's edges, several percent of VDP1's frame on stretches
 * with none to spare. CCE's cars
 * aren't DUSA's models, so DUSA's bounds wouldn't give DUSA's picture on
 * them (in Three Seven's close-up beside a drone's wheel they drop its
 * lower side panel).
 *
 * The shadow (the model at *060565E4) is DUSA's own, vertex for vertex
 * (DUSA's at 060F8000), so it takes DUSA's rule whole: every vertex is
 * projected and marked if it lands outside DUSA's bounds. In Seaside
 * Galaxy's close pass beside car 0 the shadow's corner is 0.5 units off the
 * camera: CCE drew the two quads running past the camera, 600,000 pixels'
 * worth, and VDP1 ran out of time before the car's body in the commands
 * after them, so no car at all; DUSA's bounds drop both quads.
 *
 * The transform with a screen offset (06046478) is left as it is.
 *
 * 060463E4 jumps to its copy in a cave; the near case goes to the old
 * transform's body, unused after the jump. Cave: 0603344E-0603353B, a
 * function nothing branches to or points at, dead in DaytonaCCEReverse's
 * sweeps and never run in the attract, a 1P race or a 2P race here.
 */

int FUN_060463E4(void) asm {
        /* == Ultimate: near_clip == */
        mov.l .L_pool_near_clip_transform_at, r0
        jmp @r0
        nop
        nop  /* align */
    .L_pool_near_clip_transform_at:
        .4byte near_clip_transform
    near_clip_near:  /* r3: z, r1 and r2: x and y, r9: the near distance (the shadow: all) */
        mov.w .L_wpool_near_clip_k_min, r0
        cmp/gt r3, r0
        bt near_clip_mark
        mov.l @(28, r6), r3  /* k / z */
        dmuls.l r3, r1
        neg r2, r2
        sts mach, r0  /* x */
        dmuls.l r3, r2
        mov.l .L_pool_near_clip_shadow_r9, r8
        cmp/eq r8, r9
        bf near_clip_held
        mov.w r0, @(0, r10)  /* the shadow: off DUSA's screen, out */
        mov.w .L_wpool_near_clip_k_400, r8
        add r8, r0
        mov.w .L_wpool_near_clip_k_800, r1
        cmp/hi r1, r0  /* x outside -400..400 */
        bt near_clip_out
        sts mach, r0  /* y */
        mov.w r0, @(2, r10)
        add r8, r0
        mov.w .L_wpool_near_clip_k_600, r1
        cmp/hi r1, r0  /* y outside -400..200 */
        bf near_clip_back
    near_clip_out:
        mov.l @(4, r10), r3
    near_clip_mark:  /* behind, or too near to divide: out, as in CCE */
        add #2, r3
        mov.l r3, @(4, r10)
    near_clip_back:
        mov.l .L_pool_near_clip_next_at, r0
        jmp @r0
        nop
    near_clip_held:  /* any other model: in a race out, as in CCE; in the attract held to -1023..1023 */
        mov.l .L_pool_near_clip_demo_at, r8
        mov.b @r8, r8
        tst r8, r8
        bt near_clip_out
        mov.w .L_wpool_near_clip_k_1023, r8
        cmp/gt r8, r0
        bf near_clip_x_hi_ok
        mov r8, r0
    near_clip_x_hi_ok:
        neg r8, r8
        cmp/ge r8, r0
        bt near_clip_x_ok
        mov r8, r0
    near_clip_x_ok:
        mov.w r0, @(0, r10)
        sts mach, r0  /* y */
        neg r8, r8
        cmp/gt r8, r0
        bf near_clip_y_hi_ok
        mov r8, r0
    near_clip_y_hi_ok:
        neg r8, r8
        cmp/ge r8, r0
        bt near_clip_y_ok
        mov r8, r0
    near_clip_y_ok:
        bra near_clip_back
        mov.w r0, @(2, r10)
    .L_wpool_near_clip_k_min:
        .2byte 0x0200  /* 1/128 unit */
    .L_wpool_near_clip_k_400:
        .2byte 0x0190
    .L_wpool_near_clip_k_600:
        .2byte 0x0258
    .L_wpool_near_clip_k_800:
        .2byte 0x0320
    .L_wpool_near_clip_k_1023:
        .2byte 0x03FF
    .L_pool_near_clip_next_at:
        .4byte near_clip_next
    .L_06046468:
    .L_pool_near_clip_shadow_r9:
        .4byte 0x7FFFFFFF  /* the shadow's (transform's k_all) */
    .L_pool_near_clip_demo_at:
        .4byte 0x0601335C  /* the attract's demo, 0 in races */
        add #0x8, r15
    .L_06046472:
        add #0x2, r3
        bra .L_06046468
        mov.l r3, @(4, r10)
}
