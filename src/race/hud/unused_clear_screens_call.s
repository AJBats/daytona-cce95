/* unused_clear_screens_call: CCE's 0602E732-0602E737
 * Calls clear_screens. Only a function that nothing calls uses it. */
    .global unused_clear_screens_call
unused_clear_screens_call:
    mov.l .L_clear_screens_0602E764, r3
    jmp @r3
    nop
