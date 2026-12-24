/* FUN_0600EC88: CCE's 0600EC88-0600ECB1 */
    .global FUN_0600EC88
FUN_0600EC88:
    mov.l .L_DAT_060136EC_0600EDF8, r6
    mov #0x0, r5
    mov #0x1, r1
    mov #0x18, r7
.L_0600EC90:
    mov.l @r6, r0
    mov.b @(r0, r5), r3
    tst r3, r3
    bf .L_0600ECA2
    mov.l @r6, r0
    mov.b r1, @(r0, r5)
    mov.l r5, @r4
    rts
    mov #0x0, r0
.L_0600ECA2:
    add #0x1, r5
    cmp/ge r7, r5
    bf .L_0600EC90
    mov #-0x1, r2
    mov #-0x4, r0
    mov.l r2, @r4
    rts
    nop
