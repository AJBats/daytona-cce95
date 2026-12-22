/* ai_take_contact: CCE's 0603F4BE-0603F503
 * Gives a computer's car what a contact did to it: its shove, direction, speed, and a spin or a
 * flip. */
    .global ai_take_contact
ai_take_contact:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov r4, r13
    mov.l @(0, r13), r14
    ldc r14, gbr
    mov.l @(8, r13), r1
    mov.l r13, @-r15
    bsr ai_shove
    mov.l @(12, r13), r3
    mov.l @r15+, r13
    mov.l @(16, r13), r0
    mov.w r0, @(14, gbr)
    mov.b @(148, gbr), r0
    tst r0, r0
    mov.l @(20, r13), r0
    bf .L_0603F4E0
    mov.l r0, @(72, gbr)
.L_0603F4E0:
    mov.l @(24, r13), r0
    shll r0
    bf .L_0603F4EE
    bsr ai_flip_start
    nop
    bra .L_0603F4FE
    nop
.L_0603F4EE:
    shlr r0
    exts.w r0, r5
    shlr r0
    movt r4
    cmp/pz r5
    bt .L_0603F4FE
    bsr ai_spin_start
    nop
.L_0603F4FE:
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
