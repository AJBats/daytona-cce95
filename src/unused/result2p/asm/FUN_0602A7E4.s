/* FUN_0602A7E4: CCE's 0602A7E4-0602A807
 * Nothing in the program leads here. */
    .global FUN_0602A7E4
FUN_0602A7E4:
    mov.l .L_DAT_0602A808_0602A9B0, r4
    mov.l .L_DAT_06057800_0602A9B4, r14
render_context_init:
    sts.l pr, @-r15
    mov r14, r2
    mov #0x30, r7
.L_0602A7EE:
    mov.l @r4+, r0
    mov.l r0, @r2
    dt r7
    bf/s .L_0602A7EE
    add #0x4, r2
    bsr unused_set_lens_ratio
    ldc r14, gbr
    bsr unused_facing_test_mirror
    mov #0x0, r4
    lds.l @r15+, pr
    rts
    nop
    nop
