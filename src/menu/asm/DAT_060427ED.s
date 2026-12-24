/* DAT_060427ED: CCE's 060427ED-0605294B, data */
    .global DAT_060427ED
DAT_060427ED:
    .byte 0x00
DAT_060427EE:
    .2byte 0x0000
    /* Where the records' list is scrolled to. */
    .global records_scroll_y
records_scroll_y:
    .2byte 0x0000
DAT_060427F2:
    .space 65872
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
