/* FUN_0600735C: CCE's 0600735C-0600737B */
    .global FUN_0600735C
FUN_0600735C:
    stc vbr, r0
    mov.l .L_FUN_0600737C_06007370, r1
    mov.l r1, @(16, r0)
    mov.l .L_FUN_0600738A_06007374, r1
    mov.l r1, @(20, r0)
    mov.l .L_FUN_06007398_06007378, r1
    mov.l r1, @(36, r0)
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_FUN_0600737C_06007370:
    .4byte FUN_0600737C
.L_FUN_0600738A_06007374:
    .4byte FUN_0600738A
.L_FUN_06007398_06007378:
    .4byte FUN_06007398
