/* FUN_0600ECB2: CCE's 0600ECB2-0600ED31 */
    .global FUN_0600ECB2
FUN_0600ECB2:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    mov.l .L_DAT_060136E8_0600EDFC, r4
    mov.l @r4, r0
    cmp/eq #-0x10, r0
    bf .L_0600ECC4
    mov #0x0, r2
    mov.l r2, @r4
.L_0600ECC4:
    cmp/pz r14
    bf .L_0600ECCE
    mov #0x18, r2
    cmp/ge r2, r14
    bf .L_0600ECD6
.L_0600ECCE:
    mov #-0x6, r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600ECD6:
    mov.l .L_DAT_060136EC_0600EDF8, r3
    mov.l @r3, r0
    mov.b @(r0, r14), r0
    cmp/eq #0x1, r0
    bt .L_0600ECE8
    lds.l @r15+, pr
    mov #-0x7, r0
    rts
    mov.l @r15+, r14
.L_0600ECE8:
    mov #-0x1, r6
    mov #0x0, r5
    bsr FUN_0600F058
    mov r14, r4
    mov.l .L_pool_0600EE00, r4
    bsr FUN_0600F6A6
    nop
.L_0600ECF6:
    bsr FUN_0600F504
    nop
    cmp/eq #0x3, r0
    bf/s .L_0600ED08
    mov r0, r4
    lds.l @r15+, pr
    mov #-0xC, r0
    rts
    mov.l @r15+, r14
.L_0600ED08:
    mov r4, r0
    cmp/eq #0x2, r0
    bf .L_0600ED16
    mov #-0x10, r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600ED16:
    bsr FUN_0600F0C8
    mov r14, r4
    cmp/eq #0x1, r0
    bf .L_0600ECF6
    bsr FUN_0600F6A6
    mov #0x0, r4
    mov #0x0, r2
    mov.l .L_DAT_060136EC_0600EDF8, r3
    mov.l @r3, r0
    mov.b r2, @(r0, r14)
    mov r2, r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
