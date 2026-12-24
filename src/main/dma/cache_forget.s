/* cache_forget: CCE's 06010A80-06010AB7
 * Lets the CPU's cache forget the r5 bytes at r4. */
    .global cache_forget
cache_forget:
    mov.l .L_pool_06010AA8, r3
    mov #-0x10, r1
    mov.l .L_pool_06010AAC, r2
    mov #0x0, r6
    and r3, r4
    or r2, r4
    add r4, r5
    add #-0x10, r5
    and r1, r4
.L_06010A92:
    cmp/hs r5, r4
    mov.l r6, @r4
    bf/s .L_06010A92
    add #0x10, r4
    rts
    nop
.L_wpool_06010A9E:
    .2byte 0xFE92
.L_wpool_06010AA0:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_pool_06010AA4:
    .4byte 0x60000000
.L_pool_06010AA8:
    .4byte 0x1FFFFFFF
.L_pool_06010AAC:
    .4byte 0x40000000
    /* Where in the driver's memory set_sound_values writes its two groups. */
    .global sound_value_groups
sound_value_groups:
    .byte 0x25, 0xA0, 0x6F, 0x00, 0x25, 0xA0, 0x6F, 0x20
