/* quad_bounds: CCE's 06034C68-06034CCB
 * polygon_bounds for a quad. */
    .global quad_bounds
quad_bounds:
    exts.w r1, r3
    mov r3, r4
    swap.w r1, r1
    exts.w r1, r1
    mov r1, r2
    mov.w @(0, r12), r0
    cmp/gt r1, r0
    bt/s .L_06034C7C
    cmp/gt r0, r2
    mov r0, r1
.L_06034C7C:
    bt .L_06034C80
    mov r0, r2
.L_06034C80:
    mov.w @(2, r12), r0
    cmp/gt r3, r0
    bt/s .L_06034C8A
    cmp/gt r0, r4
    mov r0, r3
.L_06034C8A:
    bt .L_06034C8E
    mov r0, r4
.L_06034C8E:
    mov.w @(0, r11), r0
    cmp/gt r1, r0
    bt/s .L_06034C98
    cmp/gt r0, r2
    mov r0, r1
.L_06034C98:
    bt .L_06034C9C
    mov r0, r2
.L_06034C9C:
    mov.w @(2, r11), r0
    cmp/gt r3, r0
    bt/s .L_06034CA6
    cmp/gt r0, r4
    mov r0, r3
.L_06034CA6:
    bt .L_06034CAA
    mov r0, r4
.L_06034CAA:
    mov.w @(0, r10), r0
    cmp/gt r1, r0
    bt/s .L_06034CB4
    cmp/gt r0, r2
    mov r0, r1
.L_06034CB4:
    bt .L_06034CB8
    mov r0, r2
.L_06034CB8:
    mov.w @(2, r10), r0
    cmp/gt r3, r0
    bt/s .L_06034CC2
    cmp/gt r0, r4
    mov r0, r3
.L_06034CC2:
    bt .L_06034CC8
    rts
    mov r0, r4
.L_06034CC8:
    rts
    nop
