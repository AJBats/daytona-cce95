/* copy_struct_bytes: CCE's 060095B8-060095EF
 * The compiler's helper that copies a structure of r0 bytes, of any size, from r2 to r1. */
    .global copy_struct_bytes
copy_struct_bytes:
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r4, @-r15
    cmp/eq #0x0, r0
    bt .L_060095E8
    mov r2, r4
    add r0, r4
.L_060095C6:
    mov.b @r2+, r0
    mov.b r0, @r1
    cmp/hi r2, r4
    bf .L_060095E8
    mov.b @r2+, r0
    mov.b r0, @(1, r1)
    cmp/hi r2, r4
    bf .L_060095E8
    mov.b @r2+, r0
    mov.b r0, @(2, r1)
    cmp/hi r2, r4
    bf .L_060095E8
    mov.b @r2+, r0
    mov.b r0, @(3, r1)
    cmp/hi r2, r4
    add #0x4, r1
    bt .L_060095C6
.L_060095E8:
    mov.l @r15+, r4
    mov.l @r15+, r3
    rts
    mov.l @r15+, r2
