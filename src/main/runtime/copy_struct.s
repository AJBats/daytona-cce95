/* copy_struct: CCE's 06008E88-06008EDB
 * copy_struct_in's second way in, from r2 to r1. */
    .global copy_struct
copy_struct:
    mov.l r3, @-r15
    mov.l .L_copy_struct_routines_06008E94, r3
    mov.l @(r0, r3), r3
    add #-0x4, r0
    jmp @r3
    mov.l @(r0, r2), r3
    .balign 4
.L_copy_struct_routines_06008E94:
    .4byte copy_struct_routines
    .2byte 0x0009
.L_06008E9A:
    mov.l @(56, r2), r3
    mov.l r0, @(60, r1)
.L_06008E9E:
    mov.l @(52, r2), r0
    mov.l r3, @(56, r1)
.L_06008EA2:
    mov.l @(48, r2), r3
    mov.l r0, @(52, r1)
.L_06008EA6:
    mov.l @(44, r2), r0
    mov.l r3, @(48, r1)
.L_06008EAA:
    mov.l @(40, r2), r3
    mov.l r0, @(44, r1)
.L_06008EAE:
    mov.l @(36, r2), r0
    mov.l r3, @(40, r1)
.L_06008EB2:
    mov.l @(32, r2), r3
    mov.l r0, @(36, r1)
.L_06008EB6:
    mov.l @(28, r2), r0
    mov.l r3, @(32, r1)
.L_06008EBA:
    mov.l @(24, r2), r3
    mov.l r0, @(28, r1)
.L_06008EBE:
    mov.l @(20, r2), r0
    mov.l r3, @(24, r1)
.L_06008EC2:
    mov.l @(16, r2), r3
    mov.l r0, @(20, r1)
.L_06008EC6:
    mov.l @(12, r2), r0
    mov.l r3, @(16, r1)
.L_06008ECA:
    mov.l @(8, r2), r3
    mov.l r0, @(12, r1)
.L_06008ECE:
    mov.l @(4, r2), r0
    mov.l r3, @(8, r1)
.L_06008ED2:
    mov.l @r2, r3
    mov.l r0, @(4, r1)
.L_06008ED6:
    mov.l r3, @r1
.L_06008ED8:
    rts
    mov.l @r15+, r3
