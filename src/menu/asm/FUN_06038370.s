/* FUN_06038370: CCE's 06038370-06038381
 * Nothing in the program leads here. */
    .global FUN_06038370
FUN_06038370:
    sts.l pr, @-r15
    mov.l .L_FUN_06057C00_060383B0, r14
    ldc r14, gbr
    mov.w .L_wpool_06038390, r0
    bsr set_lens_ratio
    mov.w r0, @(140, gbr)
    lds.l @r15+, pr
    rts
    nop
