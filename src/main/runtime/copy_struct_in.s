/* copy_struct_in: CCE's 06008E7C-06008E87
 * The compiler's helper that copies a structure of r0 bytes, a multiple of 4, from r2 to r1. */
    .global copy_struct_in
copy_struct_in:
    mov.l r3, @-r15
    mov.l .L_copy_struct_routines_06008E94, r3
    mov.l @(r0, r3), r3
    add #-0x4, r0
    jmp @r3
    mov.l @(r0, r2), r0
