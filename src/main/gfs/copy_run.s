/* copy_run: CCE's 0600D4D0-0600D541
 * Up to two steps of copy_step. */
    .global copy_run
copy_run:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r4, r12
    sts.l pr, @-r15
    mov r12, r4
    add #-0x4, r15
    add #0x6C, r4
    mov.l r5, @r15
    mov.l @(56, r4), r5
    mov r5, r0
    cmp/eq #0x0, r0
    bt/s .L_0600D500
    mov #0x1, r6
    cmp/eq #0x1, r0
    bt .L_0600D500
    cmp/eq #0x2, r0
    bt .L_0600D500
    cmp/eq #0x3, r0
    bt .L_0600D50E
    cmp/eq #0x4, r0
    bt .L_0600D50E
    bra .L_0600D50E
    nop
.L_0600D500:
    mov.l @(52, r4), r1
    tst r1, r1
    bt .L_0600D50A
    bra .L_0600D510
    mov #0x2, r14
.L_0600D50A:
    bra .L_0600D510
    mov r6, r14
.L_0600D50E:
    mov r6, r14
.L_0600D510:
    mov #0x0, r4
    cmp/ge r14, r4
    bt/s .L_0600D534
    mov r4, r13
.L_0600D518:
    mov.l @r15, r5
    bsr copy_step
    mov r12, r4
    cmp/eq #0x7, r0
    bt/s .L_0600D534
    mov r0, r4
    tst r4, r4
    bt .L_0600D52E
    mov r4, r0
    cmp/eq #0x6, r0
    bf .L_0600D534
.L_0600D52E:
    add #0x1, r13
    cmp/ge r14, r13
    bf .L_0600D518
.L_0600D534:
    mov r4, r0
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
