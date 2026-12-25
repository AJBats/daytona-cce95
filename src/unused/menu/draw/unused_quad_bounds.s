/* unused_quad_bounds: CCE's 06039910-06039973
 * ? */
    .global unused_quad_bounds
unused_quad_bounds:
    exts.w r1, r3
    mov r3, r4
    swap.w r1, r1
    exts.w r1, r1
    mov r1, r2
    mov.w @(0, r12), r0
    cmp/gt r1, r0
    bt/s .L_06039924
    cmp/gt r0, r2
    mov r0, r1
.L_06039924:
    bt .L_06039928
    mov r0, r2
.L_06039928:
    mov.w @(2, r12), r0
    cmp/gt r3, r0
    bt/s .L_06039932
    cmp/gt r0, r4
    mov r0, r3
.L_06039932:
    bt .L_06039936
    mov r0, r4
.L_06039936:
    mov.w @(0, r11), r0
    cmp/gt r1, r0
    bt/s .L_06039940
    cmp/gt r0, r2
    mov r0, r1
.L_06039940:
    bt .L_06039944
    mov r0, r2
.L_06039944:
    mov.w @(2, r11), r0
    cmp/gt r3, r0
    bt/s .L_0603994E
    cmp/gt r0, r4
    mov r0, r3
.L_0603994E:
    bt .L_06039952
    mov r0, r4
.L_06039952:
    mov.w @(0, r10), r0
    cmp/gt r1, r0
    bt/s .L_0603995C
    cmp/gt r0, r2
    mov r0, r1
.L_0603995C:
    bt .L_06039960
    mov r0, r2
.L_06039960:
    mov.w @(2, r10), r0
    cmp/gt r3, r0
    bt/s .L_0603996A
    cmp/gt r0, r4
    mov r0, r3
.L_0603996A:
    bt .L_06039970
    rts
    mov r0, r4
.L_06039970:
    rts
    nop
