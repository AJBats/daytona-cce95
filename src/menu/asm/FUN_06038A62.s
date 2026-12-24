/* FUN_06038A62: CCE's 06038A62-06038A6B
 * Nothing in the program leads here. */
    .global FUN_06038A62
FUN_06038A62:
    cmp/pz r0
    bf .L_06038A68
    lds.l @r15+, pr
.L_06038A68:
    rts
    nop
