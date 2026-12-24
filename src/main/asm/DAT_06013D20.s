/* DAT_06013D20: CCE's 06013D20-060191A7, data */
    .balign 4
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
    /* 32 records of 80h bytes. The last holds the start of our VDP1 block. */
    .global task_records
task_records:
    .space 3984
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* Ours: the course quads turned for the VDP1 and their work area (tools/vdp1x.py). In a task
     * record and the free blocks' room, which nothing uses. */
    .global vdp1x_block
vdp1x_block:
    .space 96
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* Room for the 256 free blocks. Nothing takes one, so our code lies here. */
    .global block_memory
block_memory:
    .space 13648
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* Ours: src/race_block.s (tools/race_block.py). */
    .global race_block
race_block:
    .space 720
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* Ours: the first camera's blend state. */
    .global race_block_blend
race_block_blend:
    .space 32
    .byte 0x00, 0x00, 0x00, 0x00
    /* Ours: where the crash screen (CRASH.BIN) is copied to at the start. */
    .global crash_screen
crash_screen:
    .space 1952
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
