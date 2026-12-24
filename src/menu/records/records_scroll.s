/* records_scroll: CCE's 06034934-06034947
 * VBlank routine: scrolls NBG3 to records_scroll_y. */
    .global records_scroll
records_scroll:
    mov.l .L_records_scroll_y_06034940, r3
    mov.w @r3, r5
    mov.l .L_set_nbg3_scroll_06034944, r2
    jmp @r2
    mov #0x0, r4
    .2byte 0xFFFF
    .balign 4
.L_records_scroll_y_06034940:
    .4byte records_scroll_y
.L_set_nbg3_scroll_06034944:
    .4byte set_nbg3_scroll
