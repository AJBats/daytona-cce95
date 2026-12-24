/* FUN_060072E4: CCE's 060072E4-060072FF */
    .global FUN_060072E4
FUN_060072E4:
    mov #0x0, r0
    ldc r0, sr
    mov.l .L_pool_060072FC, r0
.L_060072EA:
    dt r0
    bf .L_060072EA
    mov #-0x10, r0
    ldc r0, sr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_pool_060072F8:
    .4byte 0x06002000
.L_pool_060072FC:
    .4byte 0x000010C2
