/* FUN_060337EA: CCE's 060337EA-060337F3
 * Nothing in the program leads here. */
    .global FUN_060337EA
FUN_060337EA:
    mov.w .L_wpool_060337F2, r0
    rts
    mov.w r0, @(146, gbr)
.L_wpool_060337F0:
    .2byte 0x1005
.L_wpool_060337F2:
    .2byte 0x1004
