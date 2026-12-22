/* FUN_0602C3B4: CCE's 0602C3B4-0602C3BD */
    .global FUN_0602C3B4
FUN_0602C3B4:
    cmp/pz r4
    bt .L_0602C3BA
    neg r4, r4
.L_0602C3BA:
    rts
    mov r4, r0
