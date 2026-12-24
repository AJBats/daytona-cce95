/* FUN_0600E564: CCE's 0600E564-0600E57B */
    .global FUN_0600E564
FUN_0600E564:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_FUN_0600ECB2_0600E5BC, r3
    mov.l r4, @r15
    jsr @r3
    mov.l @(4, r4), r4
    mov.l @r15, r4
    mov.l @(12, r4), r4
    mov.l .L_FUN_0600EC58_0600E5CC, r3
    add #0x4, r15
    jmp @r3
    lds.l @r15+, pr
