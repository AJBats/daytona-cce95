/* FUN_060457DC: CCE's 060457DC-06045831 */
    .global FUN_060457DC
FUN_060457DC:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    bsr FUN_060459C4
    mov.l r14, @-r15
    .global FUN_060457E4
FUN_060457E4:
xref_060457E4:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_06045820
    bsr model_transform
    mov r5, r1
    bsr FUN_06046602
    mov.l @(48, r14), r1
    mov.l @(48, r14), r1
    mov.l @(8, r1), r8
    add r1, r8
    mov.w @(2, r1), r0
    mov r0, r7
.L_06045800:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_06045820
    mov.w @r8+, r0
    mov.w r0, @(128, gbr)
    tst #0x1, r0
    mov.w @r8+, r0
    bf/s .L_0604582A
    mov.w r0, @(130, gbr)
    bsr model_quad
    mov.l r7, @-r15
    mov.l @r15+, r7
.L_0604581C:
    dt r7
    bf .L_06045800
.L_06045820:
    mov.l @(44, r14), r4
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
.L_0604582A:
    bsr model_triangle
    mov.l r7, @-r15
    bra .L_0604581C
    mov.l @r15+, r7
