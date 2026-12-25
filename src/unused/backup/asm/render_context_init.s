/* render_context_init: CCE's 0602D728-0602D74B
 * The same code as the name program's render_context_init.
 * Nothing in the program leads here. */
    .global render_context_init
render_context_init:
    mov.l .L_DAT_0602D74C_0602D8F4, r4
    mov.l .L_pool_0602D8F8, r14
FUN_0602D72C:
    sts.l pr, @-r15
    mov r14, r2
    mov #0x30, r7
.L_0602D732:
    mov.l @r4+, r0
    mov.l r0, @r2
    dt r7
    bf/s .L_0602D732
    add #0x4, r2
    bsr unused_set_lens_ratio
    ldc r14, gbr
    bsr unused_facing_test_mirror
    mov #0x0, r4
    lds.l @r15+, pr
    rts
    nop
    nop
