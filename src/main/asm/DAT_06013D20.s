/* DAT_06013D20: CCE's 06013D20-060151A7, data */
    .global DAT_06013D20
DAT_06013D20:
    .2byte 0x0020
DAT_06013D22:
    .2byte 0x0080
DAT_06013D24:
    .2byte 0x0100
DAT_06013D26:
    .2byte 0x0040
    /* The free task records. */
    .global free_tasks
free_tasks:
    .space 128
    /* The free blocks. */
    .global free_blocks
free_blocks:
    .space 1024
DAT_060141A8:
    .space 4096
