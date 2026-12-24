/* sequence_memory: CCE's 59B6-59C9
 * a4, a5 and a6 to the sequences' memory: 0x9800, 0x9C00 and 0x9900. */
    .global sequence_memory
sequence_memory:
    movea.l #0x9800, a4
    movea.l #0x9c00, a5
    movea.l #0x9900, a6
    rts
