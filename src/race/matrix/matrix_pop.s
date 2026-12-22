/* matrix_pop: CCE's 06044DF0-06044DF3
 * r4 moves back a matrix. */
    .global matrix_pop
matrix_pop:
    rts
    add #-0x30, r4
