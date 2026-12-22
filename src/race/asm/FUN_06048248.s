/* FUN_06048248: CCE's 06048248-06048253 */
    .global FUN_06048248
FUN_06048248:
    mov.l .L_pool_06048250, r0
    rts
    mov.l r4, @r0
.L_wpool_0604824E:
    .2byte 0x0000
    .balign 4
.L_pool_06048250:
    .4byte 0x06054918
