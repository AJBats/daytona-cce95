/* unused_billboard_points: CCE's 060395AC-060395AD
 * Places draw_billboard's four corners on the screen, all at one depth. */
    .global unused_billboard_points
unused_billboard_points:
    mov.w @(0, r5), r0
