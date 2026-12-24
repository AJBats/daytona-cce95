/* FUN_0600AE86: CCE's 0600AE86-0600AEED
 * Nothing in the program leads here. */
    .global FUN_0600AE86
FUN_0600AE86:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    add #-0x8, r15
    tst r14, r14
    mov.l r5, @(4, r15)
    bf .L_0600AEA0
    bsr FUN_0600B388
    mov #-0xB, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AEA0:
    mov r15, r2
    mov #0x0, r7
    mov.l r2, @-r15
    mov r7, r6
    mov r7, r5
    bsr FUN_0600A826
    mov r14, r4
    add #0x4, r15
    mov.l @r15, r0
    tst #0x40, r0
    bt .L_0600AEC0
    mov #-0x11, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AEC0:
    mov.l @(4, r15), r5
    mov r14, r4
    mov.l .L_FUN_0600D3CA_0600AFD8, r3
    add #0xC, r4
    mov r14, r4
    jsr @r3
    add #0x6C, r4
    mov.l r0, @(4, r15)
    bsr FUN_0600B388
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600AEE4
    mov r4, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AEE4:
    mov.l @(4, r15), r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
