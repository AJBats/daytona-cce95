/* unused_cache_clear: CCE's 06010A3A-06010A7F
 * Clears the CPU's cache and turns it on. */
    .global unused_cache_clear
unused_cache_clear:
    mov #0x0, r1
    mov.l r12, @-r15
    mov r1, r5
    mov.w .L_wpool_06010A9E, r4
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x3F, r11
    mov.w .L_wpool_06010AA0, r12
    mov #0x40, r10
    mov.l .L_pool_06010AA4, r2
    mov.b @r4, r0
    and #0xFE, r0
    mov.b r0, @r4
.L_06010A54:
    mov.b @r4, r3
    mov r2, r6
    extu.b r3, r3
    and r11, r3
    or r5, r3
    mov r10, r7
    mov.b r3, @r4
.L_06010A62:
    dt r7
    mov.l r1, @r6
    bf/s .L_06010A62
    add #0x10, r6
    add #0x40, r5
    cmp/hs r12, r5
    bf .L_06010A54
    mov.b @r4, r0
    and #0xFE, r0
    or #0x1, r0
    mov.b r0, @r4
    mov.l @r15+, r10
    mov.l @r15+, r11
    rts
    mov.l @r15+, r12
