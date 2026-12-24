/* FUN_0602EB6C: CCE's 0602EB6C-0602EBA9 */
    .global FUN_0602EB6C
FUN_0602EB6C:
    sts.l pr, @-r15
    mov.l .L_pool_0602ECD4, r3
    mov.b @r3, r0
    cmp/eq #0x2, r0
    bt/s .L_0602EB7E
    mov r0, r4
    mov r4, r0
    cmp/eq #0x3, r0
    bf .L_0602EB8E
.L_0602EB7E:
    mov #0x50, r3
    mov.l .L_pool_0602ECD8, r2
    mov #0x30, r7
    mov.l r3, @-r15
    mov #0x21, r6
    mov.l r2, @-r15
    bra .L_0602EB9C
    mov #0x18, r5
.L_0602EB8E:
    mov #0x50, r2
    mov.l .L_pool_0602ECD8, r3
    mov #0x33, r7
    mov.l r2, @-r15
    mov #0x21, r6
    mov.l r3, @-r15
    mov #0x1B, r5
.L_0602EB9C:
    mov.l .L_FUN_06028B80_0602ECDC, r1
    jsr @r1
    mov #0x8, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
