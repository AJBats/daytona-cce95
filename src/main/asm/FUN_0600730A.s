/* FUN_0600730A: CCE's 0600730A-06007323 */
    .global FUN_0600730A
FUN_0600730A:
    mov.l .L_pool_0600734C, r1
    mov #0x2, r0
    mov.b r0, @r1
    mov.l .L_pool_06007350, r1
    mov #0x0, r0
    mov.b r0, @r1
    mov.l .L_pool_06007354, r1
    mov #0x0, r0
    mov.b r0, @r1
    add #0x1, r1
    mov.b r0, @r1
    rts
    mov #0x0, r0
