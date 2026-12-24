/* FUN_0602D3EE: CCE's 0602D3EE-0602D41F */
    .global FUN_0602D3EE
FUN_0602D3EE:
    mov #0x10, r3
    mov.l .L_pool_0602D4A0, r2
    mov #0xB, r7
    mov.l .L_FUN_06028B80_0602D4A4, r1
    mov #0x45, r6
    sts.l pr, @-r15
    mov #0x4, r5
    mov.l r3, @-r15
    mov.l r2, @-r15
    jsr @r1
    mov #0x43, r4
    mov.l .L_pool_0602D4A0, r2
    mov #0xB, r7
    mov.l .L_FUN_06028B80_0602D4A4, r1
    mov #0x10, r3
    mov.l r3, @-r15
    mov #0x53, r6
    mov.l r2, @-r15
    mov #0x4, r5
    jsr @r1
    mov #0x50, r4
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
