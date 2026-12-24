/* cd_data_address: CCE's 0600A00C-0600A011
 * r0 = where the CD block gives its data for DMA. */
    .global cd_data_address
cd_data_address:
    mov.l .L_pool_0600A12C, r0
    rts
    nop
