/* gfs_get_fields: CCE's 0600B8AC-0600B8FF
 * Copies the fields asked for out of the file's record. */
    .global gfs_get_fields
gfs_get_fields:
    tst r5, r5
    bt .L_0600B8B4
    mov.l @r4, r3
    mov.l r3, @r5
.L_0600B8B4:
    tst r6, r6
    bt .L_0600B8BC
    mov.l @(4, r4), r2
    mov.l r2, @r6
.L_0600B8BC:
    tst r7, r7
    bt .L_0600B8C4
    mov.l @(16, r4), r3
    mov.l r3, @r7
.L_0600B8C4:
    mov.l @r15, r0
    tst r0, r0
    bt .L_0600B8D0
    mov.l @r15, r2
    mov.l @(20, r4), r3
    mov.l r3, @r2
.L_0600B8D0:
    mov.l @(4, r15), r0
    tst r0, r0
    bt .L_0600B8E0
    mov.l @(4, r15), r2
    mov.l @(24, r4), r3
    mov.l @(16, r4), r1
    sub r3, r1
    mov.l r1, @r2
.L_0600B8E0:
    mov.l @(8, r15), r0
    tst r0, r0
    bt .L_0600B8EE
    mov.l @(8, r15), r3
    mov.b @(14, r4), r0
    extu.b r0, r0
    mov.l r0, @r3
.L_0600B8EE:
    mov.l @(12, r15), r1
    tst r1, r1
    bt .L_0600B8FC
    mov.l @(12, r15), r3
    mov.b @(15, r4), r0
    extu.b r0, r0
    mov.l r0, @r3
.L_0600B8FC:
    rts
    nop
