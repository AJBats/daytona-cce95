/* FUN_060098BE: CCE's 060098BE-060098CD */
    .global FUN_060098BE
FUN_060098BE:
    mov #-0x1, r5
    mov.l .L_FUN_0600C868_06009918, r3
    sts.l pr, @-r15
    jsr @r3
    mov #0x17, r4
    mov.l .L_FUN_0600C982_0600991C, r2
    jmp @r2
    lds.l @r15+, pr
