/* drive_set_amount: CCE's 0600DDAA-0600DDDF
 * Sets how many sectors the drive is to read. */
    .global drive_set_amount
drive_set_amount:
    mov #0x54, r0
    mov.l .L_drive_sectors_in_0600DF10, r3
    mov #0x0, r6
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    mov r5, r13
    sts.l pr, @-r15
    mov.l r5, @(r0, r14)
    mov.l .L_pool_0600DF0C, r5
    jsr @r3
    mov r14, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600DDCA
    mov #0x0, r4
.L_0600DDCA:
    cmp/ge r13, r4
    bt/s .L_0600DDD4
    mov #0x58, r0
    bra .L_0600DDD6
    mov r4, r3
.L_0600DDD4:
    mov r13, r3
.L_0600DDD6:
    mov.l r3, @(r0, r14)
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
