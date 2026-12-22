/* FUN_06044E84: CCE's 06044E84-06044EAB */
    .global FUN_06044E84
FUN_06044E84:
    mov #0x3, r3
    mov r5, r0
.L_06044E88:
    clrmac
    mac.l @r4+, @r0+
    add #0x4, r0
    add #0x4, r4
    mac.l @r4+, @r0+
    add #-0xC, r0
    mov.l @r4, r5
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    add r5, r2
    mov.l r2, @r4
    dt r3
    bf/s .L_06044E88
    add #0x4, r4
    rts
    add #-0x30, r4
    nop
