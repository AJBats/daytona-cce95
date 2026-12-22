/* FUN_0602D37E: CCE's 0602D37E-0602D391 */
    .global FUN_0602D37E
FUN_0602D37E:
    mov #0x1C, r6
    mov.l .L_pool_0602D48C, r4
    sts.l pr, @-r15
    bsr FUN_0602D102
    mov #0x40, r5
    mov.l .L_pool_0602D490, r4
    mov #0x1C, r6
    mov #0x40, r5
    bra FUN_0602D102
    lds.l @r15+, pr
