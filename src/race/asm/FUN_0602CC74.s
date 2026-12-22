/* FUN_0602CC74: CCE's 0602CC74-0602CC83 */
    .global FUN_0602CC74
FUN_0602CC74:
    mov.l .L_pool_0602CC80, r5
    cmp/hi r5, r4
    bf .L_0602CC7C
    mov r5, r4
.L_0602CC7C:
    rts
    mov r4, r0
    .balign 4
.L_pool_0602CC80:
    .4byte 0x000927BF
