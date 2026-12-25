/* unused_quad_bounds: CCE's 0602BF8C-0602BFEF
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
    bt/s .L_0602BFA0
    cmp/gt r0, r2
    mov r0, r1
.L_0602BFA0:
    bt .L_0602BFA4
    mov r0, r2
.L_0602BFA4:
    mov.w @(2, r12), r0
    cmp/gt r3, r0
    bt/s .L_0602BFAE
    cmp/gt r0, r4
    mov r0, r3
.L_0602BFAE:
    bt .L_0602BFB2
    mov r0, r4
.L_0602BFB2:
    mov.w @(0, r11), r0
    cmp/gt r1, r0
    bt/s .L_0602BFBC
    cmp/gt r0, r2
    mov r0, r1
.L_0602BFBC:
    bt .L_0602BFC0
    mov r0, r2
.L_0602BFC0:
    mov.w @(2, r11), r0
    cmp/gt r3, r0
    bt/s .L_0602BFCA
    cmp/gt r0, r4
    mov r0, r3
.L_0602BFCA:
    bt .L_0602BFCE
    mov r0, r4
.L_0602BFCE:
    mov.w @(0, r10), r0
    cmp/gt r1, r0
    bt/s .L_0602BFD8
    cmp/gt r0, r2
    mov r0, r1
.L_0602BFD8:
    bt .L_0602BFDC
    mov r0, r2
.L_0602BFDC:
    mov.w @(2, r10), r0
    cmp/gt r3, r0
    bt/s .L_0602BFE6
    cmp/gt r0, r4
    mov r0, r3
.L_0602BFE6:
    bt .L_0602BFEC
    rts
    mov r0, r4
.L_0602BFEC:
    rts
    nop
