/* unused_polygon_bounds: CCE's 0602EEC4-0602EECF
 * The box round a polygon's screen corners: r1 to r2 across, r3 to r4 down. The first entry is for
 * a triangle, the second (quad_bounds) for a quad. */
    .global unused_polygon_bounds
unused_polygon_bounds:
    exts.w r1, r3
    mov r3, r4
    swap.w r1, r1
    exts.w r1, r1
    bra .L_0602EEF6
    mov r1, r2
