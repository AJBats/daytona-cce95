/* drive_take: CCE's 0600E98A-0600E9B1
 * Takes the drive for the file. r0 = 1 if it was free. */
    .global drive_take
drive_take:
    sts.l pr, @-r15
    mov.l .L_cdr_take_drive_0600E9DC, r3
    add #-0x4, r15
    mov.l r4, @r15
    jsr @r3
    nop
    mov r0, r4
    cmp/pz r4
    bt .L_0600E9A4
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_0600E9A4:
    mov.l @r15, r3
    mov #0x1, r0
    mov.l r4, @(28, r3)
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
