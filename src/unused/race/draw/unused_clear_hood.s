/* unused_clear_hood: CCE's 0602E91E-0602E927
 * Takes the hood off the screen. Nothing calls it. */
    .global unused_clear_hood
unused_clear_hood:
    mov #0xE, r6
    mov.l .L_pool_0602E978, r4
    mov.l .L_clear_tiles_0602E97C, r3
    jmp @r3
    mov #0x2C, r5
