/* FUN_06057A8C: CCE's 06057A8C-06057AAF */
    .global FUN_06057A8C
FUN_06057A8C:
    sts.l pr, @-r15
    mov #0x0, r5
    add #-0x18, r15
    mov r15, r6
    bsr FUN_06057B08
    mov #0x2, r4
    cmp/eq #0x1, r0
    bf/s .L_06057AA6
    mov r0, r4
    add #0x18, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_06057AA6:
    mov #0x1, r0
    add #0x18, r15
    lds.l @r15+, pr
    rts
    nop
