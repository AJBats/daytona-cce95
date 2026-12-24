/* set_cycled_colour: CCE's 0602CD84-0602CDA3
 * Puts one colour of the table r6 (r5 long) in colour RAM entry r4: entry r7 of the table, wrapping
 * round. */
    .global set_cycled_colour
set_cycled_colour:
    sts.l pr, @-r15
    extu.w r4, r4
    mov.l .L_pool_0602CFF8, r3
    extu.b r7, r1
    mov.l .L_divide_long_0602CFFC, r2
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
