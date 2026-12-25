/* unused_cache_clear_way: CCE's 060109DC-06010A39
 * Clears the CPU's cache and sets its mode. */
    .global unused_cache_clear_way
unused_cache_clear_way:
    mov.l r12, @-r15
    mov #0x0, r2
    mov.w .L_wpool_06010A9E, r5
    mov #0x40, r12
    mov.l r11, @-r15
    mov r2, r6
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.b @r5, r0
    mov #0x3F, r9
    mov.w .L_wpool_06010AA0, r10
    and #0xFE, r0
    mov.l .L_pool_06010AA4, r11
    mov.b r0, @r5
.L_060109F8:
    mov.b @r5, r3
    mov r11, r7
    extu.b r3, r3
    and r9, r3
    or r6, r3
    mov r12, r1
    mov.b r3, @r5
.L_06010A06:
    dt r1
    mov.l r2, @r7
    bf/s .L_06010A06
    add #0x10, r7
    add #0x40, r6
    cmp/hs r10, r6
    bf .L_060109F8
    mov.b @r5, r0
    and #0xF7, r0
    or r4, r0
    mov.b r0, @r5
    mov.b @r5, r0
    and #0xFD, r0
    mov.b r0, @r5
    mov.b @r5, r0
    and #0xFB, r0
    mov.b r0, @r5
    mov.b @r5, r0
    and #0xFE, r0
    or #0x1, r0
    mov.b r0, @r5
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    rts
    mov.l @r15+, r12
