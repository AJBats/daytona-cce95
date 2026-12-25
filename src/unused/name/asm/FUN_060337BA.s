/* FUN_060337BA: CCE's 060337BA-060337BF
 * Nothing in the program leads here. */
    .global FUN_060337BA
FUN_060337BA:
    mov r4, r0
    bra set_lens_ratio
    mov.w r0, @(140, gbr)
