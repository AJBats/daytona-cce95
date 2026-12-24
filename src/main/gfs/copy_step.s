/* copy_step: CCE's 0600D5B0-0600D689
 * A step of the copying by its state: take a block, take room for it, start, wait, end. */
    .global copy_step
copy_step:
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    add #0x6C, r14
    mov.l r12, @-r15
    mov #0x0, r12
    mov.l r11, @-r15
    mov r4, r11
    mov.l r10, @-r15
    mov r5, r10
    sts.l pr, @-r15
    mov.l @(24, r14), r3
    cmp/gt r12, r3
    bt/s .L_0600D5D4
    mov r12, r13
    mov.l r13, @r10
    bra .L_0600D67C
    mov #0x6, r0
.L_0600D5D4:
    mov.l @(48, r14), r1
    tst r1, r1
    bf .L_0600D5E0
    mov.l r13, @r10
    bra .L_0600D67C
    mov.l @(52, r14), r0
.L_0600D5E0:
    mov.l @(52, r14), r0
    cmp/eq #0x0, r0
    bt .L_0600D5FE
    cmp/eq #0x1, r0
    bt .L_0600D60C
    cmp/eq #0x2, r0
    bt .L_0600D61A
    cmp/eq #0x3, r0
    bt .L_0600D626
    cmp/eq #0x4, r0
    bt .L_0600D632
    cmp/eq #0x5, r0
    bt .L_0600D640
    bra .L_0600D678
    nop
.L_0600D5FE:
    bsr copy_take_block
    mov r11, r4
    mov.l @(12, r14), r0
    tst r0, r0
    bt .L_0600D678
    mov #0x1, r2
    mov.l r2, @(52, r14)
.L_0600D60C:
    bsr copy_take_room
    mov r14, r4
    mov.l @(16, r14), r0
    tst r0, r0
    bt .L_0600D678
    mov #0x2, r2
    mov.l r2, @(52, r14)
.L_0600D61A:
    bsr copy_can_start
    mov r14, r4
    tst r0, r0
    bt .L_0600D678
    mov #0x3, r2
    mov.l r2, @(52, r14)
.L_0600D626:
    bsr copy_start
    mov r11, r4
    tst r0, r0
    bt .L_0600D678
    mov #0x4, r2
    mov.l r2, @(52, r14)
.L_0600D632:
    bsr copy_is_busy
    mov r14, r4
    cmp/pl r0
    bt .L_0600D678
    mov #0x1, r13
    mov #0x5, r2
    mov.l r2, @(52, r14)
.L_0600D640:
    mov.l @(12, r14), r3
    mov.l @(8, r3), r2
    mov.l @(32, r14), r1
    cmp/eq r2, r1
    bf .L_0600D660
    mov #-0x1, r6
    mov.l @(12, r14), r5
    mov.l .L_gfs_drive_end_copy_0600D6AC, r2
    jsr @r2
    mov r11, r4
    mov.l @(12, r14), r3
    mov.l @(12, r3), r3
    mov.l @(28, r14), r2
    add r3, r2
    mov.l r2, @(28, r14)
    mov.l r12, @(12, r14)
.L_0600D660:
    mov.l @(16, r14), r5
    bsr copy_advance
    mov r14, r4
    mov.l r12, @(16, r14)
    mov.l @(24, r14), r2
    mov.l @(28, r14), r3
    cmp/ge r2, r3
    bf .L_0600D676
    mov #0x6, r0
    bra .L_0600D678
    mov.l r0, @(52, r14)
.L_0600D676:
    mov.l r12, @(52, r14)
.L_0600D678:
    mov.l r13, @r10
    mov.l @(52, r14), r0
.L_0600D67C:
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
