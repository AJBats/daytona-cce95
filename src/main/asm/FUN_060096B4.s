/* FUN_060096B4: CCE's 060096B4-060096D3 */
    .global FUN_060096B4
FUN_060096B4:
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.w .L_wpool_060096CE, r3
    mov #0x0, r2
    mov.l r0, @r3
    add #0x8, r3
    mov.l r2, @r3
    mov.l r1, @-r3
    add #0xC, r3
    mov.l @r3, r0
    mov.l @r15+, r3
    rts
    mov.l @r15+, r2
.L_wpool_060096CE:
    .2byte 0xFF00
    .ascii "/6/F"
