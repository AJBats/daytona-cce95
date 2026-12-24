/* FUN_0600EC26: CCE's 0600EC26-0600EC57 */
    .global FUN_0600EC26
FUN_0600EC26:
    mov #0x0, r5
    mov.l .L_DAT_060136EC_0600EDF8, r6
    mov #0x1, r1
    mov #0x18, r7
.L_0600EC2E:
    mov.l @r6, r3
    add #0x18, r3
    add r5, r3
    mov.b @r3, r2
    tst r2, r2
    bf .L_0600EC48
    mov.l @r6, r3
    add #0x18, r3
    add r5, r3
    mov.b r1, @r3
    mov.l r5, @r4
    rts
    mov #0x0, r0
.L_0600EC48:
    add #0x1, r5
    cmp/ge r7, r5
    bf .L_0600EC2E
    mov #-0x1, r3
    mov.l r3, @r4
    mov #-0x3, r0
    rts
    nop
