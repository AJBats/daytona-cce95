/* absolute: CCE's 0602C3B4-0602C3BD
 * r0 = r4 without its sign. */
    .global absolute
absolute:
    cmp/pz r4
    bt .L_0602C3BA
    neg r4, r4
.L_0602C3BA:
    rts
    mov r4, r0
