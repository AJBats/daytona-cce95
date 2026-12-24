/* records_scroll: CCE's 0602E2A4-0602E2B7
 * VBlank routine: scrolls NBG3 to records_scroll_y. */
    .global records_scroll
records_scroll:
    mov.l .L_records_scroll_y_0602E2B0, r3
    mov.w @r3, r5
    mov.l .L_set_nbg3_scroll_0602E2B4, r2
    jmp @r2
    mov #0x0, r4
    .2byte 0xFFFF
    .balign 4
.L_records_scroll_y_0602E2B0:
    .4byte records_scroll_y
.L_set_nbg3_scroll_0602E2B4:
    .4byte set_nbg3_scroll
