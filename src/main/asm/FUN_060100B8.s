/* FUN_060100B8: CCE's 060100B8-060100D9 */
    .global FUN_060100B8
FUN_060100B8:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l .L_FUN_06009C12_060100FC, r3
    mov r15, r4
    jsr @r3
    nop
    mov.l .L_DAT_060136EC_060100F8, r3
    mov r15, r1
    mov.l @r3, r2
    mov.b @r1, r0
    mov #0x40, r1
    add r2, r1
    mov.b r0, @r1
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
