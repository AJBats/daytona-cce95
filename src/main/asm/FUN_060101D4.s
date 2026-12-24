/* FUN_060101D4: CCE's 060101D4-060101EB */
    .global FUN_060101D4
FUN_060101D4:
    mov.l .L_DAT_060136F4_060101E0, r1
    mov r4, r0
    shll2 r0
    rts
    mov.l @(r0, r1), r0
    .2byte 0xFFFF
    .balign 4
.L_DAT_060136F4_060101E0:
    .4byte DAT_060136F4
.L_pool_060101E4:
    .4byte 0x06000300
.L_DAT_06011B84_060101E8:
    .4byte DAT_06011B84
