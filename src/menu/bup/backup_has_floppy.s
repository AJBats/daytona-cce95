/* backup_has_floppy: CCE's 06057A8C-06057AAF
 * Asks for the status of device 2; 0 if it is unconnected, else 1. That device 2 is the floppy
 * drive is a guess. */
    .global backup_has_floppy
backup_has_floppy:
    sts.l pr, @-r15
    mov #0x0, r5
    add #-0x18, r15
    mov r15, r6
    bsr backup_status
    mov #0x2, r4
    cmp/eq #0x1, r0
    bf/s .L_06057AA6
    mov r0, r4
    add #0x18, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_06057AA6:
    mov #0x1, r0
    add #0x18, r15
    lds.l @r15+, pr
    rts
    nop
