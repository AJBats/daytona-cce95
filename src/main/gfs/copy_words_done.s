/* copy_words_done: CCE's 0600D9DC-0600D9FB
 * Returns 0: it is done at once. */
    .global copy_words_done
copy_words_done:
    rts
    mov #0x0, r0
.L_wpool_0600D9E0:
    .2byte 0x0800
.L_wpool_0600D9E2:
    .2byte 0x0200
.L_wpool_0600D9E4:
    .2byte 0x02FF
    .2byte 0xFFFF
    .balign 4
.L_cpu_dma_setup_0600D9E8:
    .4byte cpu_dma_setup
.L_cpu_dma_on_0600D9EC:
    .4byte cpu_dma_on
.L_cache_forget_0600D9F0:
    .4byte cache_forget
.L_cpu_dma_rest_0600D9F4:
    .4byte cpu_dma_rest
.L_cpu_dma_done_0600D9F8:
    .4byte cpu_dma_done
