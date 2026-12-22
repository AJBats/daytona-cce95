/* FUN_060456F2: CCE's 060456F2-060456FB */
    .global FUN_060456F2
FUN_060456F2:
    mov.w .L_wpool_060456FA, r0
    rts
    mov.w r0, @(146, gbr)
.L_wpool_060456F8:
    .2byte 0x1005
.L_wpool_060456FA:
    .2byte 0x1004
