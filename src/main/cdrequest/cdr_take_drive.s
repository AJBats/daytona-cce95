/* cdr_take_drive: CCE's 0600ED58-0600ED87
 * Takes the drive. r0 = a number to show for it, or below 0. */
    .global cdr_take_drive
cdr_take_drive:
    mov.l .L_cdr_memory_0600EDF8, r4
    mov.l @r4, r5
    mov.l @(48, r5), r0
    cmp/eq #0x1, r0
    bf .L_0600ED66
    rts
    mov #-0x5, r0
.L_0600ED66:
    mov #0x1, r2
    mov.l r2, @(48, r5)
    mov.l @r4, r3
    mov.l @(56, r3), r2
    add #0x1, r2
    mov.l r2, @(56, r3)
    mov.l @r4, r3
    mov.l @(56, r3), r2
    cmp/pz r2
    bt .L_0600ED80
    mov #0x0, r3
    mov.l @r4, r1
    mov.l r3, @(56, r1)
.L_0600ED80:
    mov.l @r4, r0
    mov.l @(56, r0), r0
    rts
    nop
