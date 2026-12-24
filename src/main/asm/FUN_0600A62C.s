/* FUN_0600A62C: CCE's 0600A62C-0600A649 */
    .global FUN_0600A62C
FUN_0600A62C:
    mov.l r14, @-r15
    mov r4, r14
    sts.l pr, @-r15
    tst r14, r14
    bt .L_0600A642
    mov #0x1, r5
    bsr FUN_0600B314
    mov r14, r4
    mov.l .L_FUN_0600B900_0600A840, r2
    jsr @r2
    mov r14, r4
.L_0600A642:
    mov #0x0, r4
    lds.l @r15+, pr
    bra FUN_0600B388
    mov.l @r15+, r14
