/* unused_quad_bounds: CCE's 0602EED0-0602EF33
 * polygon_bounds for a quad. */
    .global unused_quad_bounds
unused_quad_bounds:
    exts.w r1, r3
    mov r3, r4
    swap.w r1, r1
    exts.w r1, r1
    mov r1, r2
    mov.w @(0, r12), r0
    cmp/gt r1, r0
    bt/s .L_0602EEE4
    cmp/gt r0, r2
    mov r0, r1
.L_0602EEE4:
    bt .L_0602EEE8
    mov r0, r2
.L_0602EEE8:
    mov.w @(2, r12), r0
    cmp/gt r3, r0
    bt/s .L_0602EEF2
    cmp/gt r0, r4
    mov r0, r3
.L_0602EEF2:
    bt .L_0602EEF6
    mov r0, r4
.L_0602EEF6:
    mov.w @(0, r11), r0
    cmp/gt r1, r0
    bt/s .L_0602EF00
    cmp/gt r0, r2
    mov r0, r1
.L_0602EF00:
    bt .L_0602EF04
    mov r0, r2
.L_0602EF04:
    mov.w @(2, r11), r0
    cmp/gt r3, r0
    bt/s .L_0602EF0E
    cmp/gt r0, r4
    mov r0, r3
.L_0602EF0E:
    bt .L_0602EF12
    mov r0, r4
.L_0602EF12:
    mov.w @(0, r10), r0
    cmp/gt r1, r0
    bt/s .L_0602EF1C
    cmp/gt r0, r2
    mov r0, r1
.L_0602EF1C:
    bt .L_0602EF20
    mov r0, r2
.L_0602EF20:
    mov.w @(2, r10), r0
    cmp/gt r3, r0
    bt/s .L_0602EF2A
    cmp/gt r0, r4
    mov r0, r3
.L_0602EF2A:
    bt .L_0602EF30
    rts
    mov r0, r4
.L_0602EF30:
    rts
    nop
