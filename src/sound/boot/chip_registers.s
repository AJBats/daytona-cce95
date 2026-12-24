/* chip_registers: CCE's 43B8-43CB, data
 * The chip's timer and interrupt registers at the start: an offset, a count, and the bytes.
 * set_up_chip writes them. */
    .global chip_registers
chip_registers:
    .2byte 0x041A, 0x000F, 0x01D4, 0x0000, 0x0088, 0x0000, 0x00C0, 0x0008
    .2byte 0x0080, 0x0008
