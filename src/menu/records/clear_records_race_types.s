/* clear_records_race_types: CCE's 06034644-06034675
 * Clears the race types, which time attack has not got. */
    .global clear_records_race_types
clear_records_race_types:
    sts.l pr, @-r15
    mov #0x50, r3
    mov.l .L_pool_060346F8, r2
    mov #0x13, r7
    mov.l .L_clear_box_06034704, r1
    mov #0x3F, r6
    mov.l r3, @-r15
    mov #0x4, r5
    mov.l r2, @-r15
    jsr @r1
    mov #0x3A, r4
    mov #0x50, r3
    mov.l .L_pool_06034708, r2
    mov #0x13, r7
    mov.l .L_clear_box_06034704, r1
    mov #0x12, r6
    mov.l r3, @-r15
    mov #0x4, r5
    mov.l r2, @-r15
    jsr @r1
    mov #0x0, r4
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
