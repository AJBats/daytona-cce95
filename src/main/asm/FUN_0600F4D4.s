/* FUN_0600F4D4: CCE's 0600F4D4-0600F503 */
    .global FUN_0600F4D4
FUN_0600F4D4:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l .L_FUN_0601064C_0600F594, r3
    mov r15, r6
    mov r15, r5
    add #0x8, r5
    mov r15, r4
    add #0x4, r4
    jsr @r3
    nop
    mov r0, r4
    tst r4, r4
    bt .L_0600F4F6
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov #-0xA, r0
.L_0600F4F6:
    bsr FUN_060100B8
    nop
    mov.l @r15, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
