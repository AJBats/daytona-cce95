/* polygon_bounds: CCE's 06046B64-06046BD3
 * The box round a polygon's screen corners: r1 to r2 across, r3 to r4 down. The first entry is
 * for a triangle, the second (quad_bounds) for a quad. */
    .global polygon_bounds
polygon_bounds:
    exts.w r1, r3
    mov r3, r4
    swap.w r1, r1
    exts.w r1, r1
    bra .L_06046B96
    mov r1, r2
    /* quad_bounds (CCE's 06046B70): The box round a quad's screen corners. */
    .global quad_bounds
quad_bounds:
xref_06046B70:
    exts.w r1, r3
    mov r3, r4
    swap.w r1, r1
    exts.w r1, r1
    mov r1, r2
    mov.w @(0, r12), r0
    cmp/gt r1, r0
    bt/s .L_06046B84
    cmp/gt r0, r2
    mov r0, r1
.L_06046B84:
    bt .L_06046B88
    mov r0, r2
.L_06046B88:
    mov.w @(2, r12), r0
    cmp/gt r3, r0
    bt/s .L_06046B92
    cmp/gt r0, r4
    mov r0, r3
.L_06046B92:
    bt .L_06046B96
    mov r0, r4
.L_06046B96:
    mov.w @(0, r11), r0
    cmp/gt r1, r0
    bt/s .L_06046BA0
    cmp/gt r0, r2
    mov r0, r1
.L_06046BA0:
    bt .L_06046BA4
    mov r0, r2
.L_06046BA4:
    mov.w @(2, r11), r0
    cmp/gt r3, r0
    bt/s .L_06046BAE
    cmp/gt r0, r4
    mov r0, r3
.L_06046BAE:
    bt .L_06046BB2
    mov r0, r4
.L_06046BB2:
    mov.w @(0, r10), r0
    cmp/gt r1, r0
    bt/s .L_06046BBC
    cmp/gt r0, r2
    mov r0, r1
.L_06046BBC:
    bt .L_06046BC0
    mov r0, r2
.L_06046BC0:
    mov.w @(2, r10), r0
    cmp/gt r3, r0
    bt/s .L_06046BCA
    cmp/gt r0, r4
    mov r0, r3
.L_06046BCA:
    bt .L_06046BD0
    rts
    mov r0, r4
.L_06046BD0:
    rts
    nop
