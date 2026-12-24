/* pad_port_reset: CCE's 0600C472-0600C4C5
 * Starts afresh for the next reading. */
    .global pad_port_reset
pad_port_reset:
    mov #0x1, r3
    mov.l .L_DAT_060136C0_0600C510, r2
    mov #0x0, r4
    mov.l .L_DAT_060136C2_0600C518, r1
    mov.b r3, @r2
    mov.l .L_DAT_060136C1_0600C514, r3
    mov.b r4, @r3
    mov.b r4, @r1
    mov.l .L_DAT_060136C3_0600C51C, r2
    mov.l .L_DAT_060136C4_0600C520, r3
    mov.b r4, @r2
    mov.b r4, @r3
    mov.l .L_DAT_060136C5_0600C524, r1
    mov.l .L_DAT_06013678_0600C528, r2
    mov.b r4, @r1
    mov.b r4, @r2
    mov.l .L_DAT_06013654_0600C508, r3
    mov.l .L_DAT_060136A8_0600C52C, r1
    mov.l r4, @r3
    mov.l r4, @r1
    mov.l .L_DAT_060136AC_0600C530, r2
    mov.l .L_DAT_060136B4_0600C534, r3
    mov.l r4, @r2
    mov.l r4, @r3
    mov.l .L_DAT_06013646_0600C538, r1
    mov.w .L_wpool_0600C4EA, r6
    mov.b r4, @r1
    mov.l .L_DAT_06013698_0600C53C, r5
    mov.l @r5, r2
    mov.b r6, @r2
    mov.l @r5, r0
    mov #0x1, r2
    add r0, r2
    mov.b r4, @r2
    mov.l @r5, r0
    add #0x2, r0
    mov.b r6, @r0
    mov.l @r5, r2
    mov r4, r0
    add #0x2, r2
    rts
    mov.b r0, @(1, r2)
