/* copy_set_sectors: CCE's 0600D3DA-0600D41B
 * Sets how many sectors it is to copy. */
    .global copy_set_sectors
copy_set_sectors:
    sts.l pr, @-r15
    mov.l r5, @(24, r4)
    mov #0x0, r5
    mov.l r5, @(28, r4)
    mov.l @(52, r4), r0
    cmp/eq #0x6, r0
    bf .L_0600D416
    mov.l r5, @(52, r4)
    mov.l @(56, r4), r0
    cmp/eq #0x1, r0
    bt/s .L_0600D3FE
    mov r0, r5
    mov r5, r0
    cmp/eq #0x2, r0
    bt .L_0600D3FE
    mov r5, r0
    cmp/eq #0x3, r0
    bf .L_0600D416
.L_0600D3FE:
    mov #0x4, r5
    mov.l .L_divide_unsigned_0600D4C0, r2
    mov r5, r0
    mov.l @(8, r4), r3
    add #0x3, r3
    mov.l r3, @(8, r4)
    jsr @r2
    mov r3, r1
    mov r0, r3
    mul.l r5, r3
    sts macl, r3
    mov.l r3, @(8, r4)
.L_0600D416:
    lds.l @r15+, pr
    rts
    nop
