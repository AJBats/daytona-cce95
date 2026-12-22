/* cache_clear: CCE's 0602B21C-0602B22B
 * Clears the CPU's cache, so that it sees what the other CPU wrote. */
    .global cache_clear
cache_clear:
    mov.l .L_pool_0602B228, r1
    mov #0x11, r0
    mov.b r0, @r1
    rts
    nop
.L_wpool_0602B226:
    .2byte 0x0000
    .balign 4
.L_pool_0602B228:
    .4byte 0xFFFFFE92
