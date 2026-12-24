/* FUN_06037C24: CCE's 06037C24-06037C4B
 * Nothing in the program leads here. */
    .global FUN_06037C24
FUN_06037C24:
    mov #0x3, r3
    mov r5, r0
.L_06037C28:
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
    bf/s .L_06037C28
    add #0x4, r4
    rts
    add #-0x30, r4
    nop
