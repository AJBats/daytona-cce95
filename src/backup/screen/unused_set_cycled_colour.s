/* unused_set_cycled_colour: CCE's 0602BC64-0602BC83
 * Puts one colour of the table r6 (r5 long) in colour RAM entry r4: entry r7 of the table, wrapping
 * round. */
    .global unused_set_cycled_colour
unused_set_cycled_colour:
    sts.l pr, @-r15
    extu.w r4, r4
    mov.l .L_pool_0602BED8, r3
    extu.b r7, r1
    mov.l .L_unused_divide_long_0602BEDC, r2
    shll r4
    or r3, r4
    jsr @r2
    extu.b r5, r0
    shll r0
    lds.l @r15+, pr
    mov r0, r5
    add r6, r5
    mov.w @r5, r1
    rts
    mov.w r1, @r4
