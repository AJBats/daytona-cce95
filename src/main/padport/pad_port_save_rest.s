/* pad_port_save_rest: CCE's 0600C3F4-0600C429
 * Keeps what is left of a device whose bytes go on in the next interrupt. */
    .global pad_port_save_rest
pad_port_save_rest:
    mov.l .L_DAT_06013668_0600C4EC, r5
    mov #0x1, r1
    mov.l .L_DAT_0601366C_0600C4F8, r0
    mov.l @r5, r3
    mov.l .L_DAT_06013670_0600C4F0, r2
    mov.l r3, @r2
    mov.l .L_DAT_06013674_0600C4F4, r6
    mov.l @r5, r3
    mov.l .L_DAT_060136A4_0600C4FC, r5
    mov.l r3, @r6
    bra .L_0600C420
    mov.b r1, @r0
.L_0600C40C:
    mov.l @r6, r2
    mov.l @r5, r3
    mov.b @r3, r1
    mov.b r1, @r2
    mov.l @r6, r3
    add #0x1, r3
    mov.l r3, @r6
    mov.l @r5, r2
    add #0x2, r2
    mov.l r2, @r5
.L_0600C420:
    mov.l @r5, r3
    cmp/hs r4, r3
    bf .L_0600C40C
    rts
    nop
