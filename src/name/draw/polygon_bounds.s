/* polygon_bounds: CCE's 06034C5C-06034C67
 * The box round a polygon's screen corners: r1 to r2 across, r3 to r4 down. The first entry is for
 * a triangle, the second (quad_bounds) for a quad. */
    .global polygon_bounds
polygon_bounds:
    exts.w r1, r3
    mov r3, r4
    swap.w r1, r1
    exts.w r1, r1
    bra .L_06034C8E
    mov r1, r2
