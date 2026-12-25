/* FUN_06038168: CCE's 06038168-0603818B
 * Nothing in the program leads here. */
    .global FUN_06038168
FUN_06038168:
    mov.l .L_DAT_0603818C_06038334, r4
    mov.l .L_DAT_06057800_06038338, r14
render_context_init:
    sts.l pr, @-r15
    mov r14, r2
    mov #0x30, r7
.L_06038172:
    mov.l @r4+, r0
    mov.l r0, @r2
    dt r7
    bf/s .L_06038172
    add #0x4, r2
    bsr set_lens_ratio
    ldc r14, gbr
    bsr unused_facing_test_mirror
    mov #0x0, r4
    lds.l @r15+, pr
    rts
    nop
    nop
