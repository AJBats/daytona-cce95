/* cdr_subcode_clear: CCE's 0601011C-06010123
 * Clears that flag. */
    .global cdr_subcode_clear
cdr_subcode_clear:
    mov.w .L_wpool_0601019A, r4
    mov.l .L_cd_clear_flags_060101A4, r3
    jmp @r3
    nop
