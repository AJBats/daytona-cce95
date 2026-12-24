/* FUN_06009738: CCE's 06009738-06009789 */
    .global FUN_06009738
FUN_06009738:
    sts.l pr, @-r15
    stc sr, r0
    mov.w .L_wpool_06009814, r3
    add #-0x4, r15
    mov.l r4, @r15
    and r3, r0
    or #0xF0, r0
    ldc r0, sr
    mov.l .L_pool_06009818, r1
    mov.l @r1, r2
    mov.l .L_pool_0600981C, r4
    jsr @r2
    nop
    mov.l @r15, r3
    cmp/pz r3
    bt .L_0600975C
.L_06009758:
    bra .L_06009758
    nop
.L_0600975C:
    mov.l @r15, r0
    cmp/eq #0x1, r0
    bt .L_06009780
    cmp/eq #0x2, r0
    bt .L_0600976A
    bra .L_06009772
    nop
.L_0600976A:
    bsr FUN_0600978A
    nop
    bra .L_06009780
    nop
.L_06009772:
    mov.l .L_pool_06009820, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_06009780
    bsr FUN_0600978A
    nop
.L_06009780:
    mov.l .L_pool_06009824, r3
    mov.l @r3, r2
    add #0x4, r15
    jmp @r2
    lds.l @r15+, pr
