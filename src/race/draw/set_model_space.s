/* set_model_space: CCE's 06048248-06048253
 * Sets where load_models unpacks the next models to. */
    .global set_model_space
set_model_space:
    mov.l .L_pool_06048250, r0
    rts
    mov.l r4, @r0
.L_wpool_0604824E:
    .2byte 0x0000
    .balign 4
.L_pool_06048250:
    .4byte DAT_06054918
