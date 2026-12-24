/* set_link_error: CCE's 06007FB4-06007FB9
 * link_error = r4. */
    .global set_link_error
set_link_error:
    mov.l .L_link_error_06007FDC, r3
    rts
    mov.w r4, @r3
