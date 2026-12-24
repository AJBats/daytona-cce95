/* FUN_0600F648: CCE's 0600F648-0600F6A5 */
    .global FUN_0600F648
FUN_0600F648:
    mov.l r14, @-r15
    mov r4, r0
    cmp/eq #0x0, r0
    bt/s .L_0600F672
    mov r5, r14
    cmp/eq #0x1, r0
    bt .L_0600F678
    cmp/eq #0x2, r0
    bt .L_0600F67E
    cmp/eq #0x3, r0
    bt .L_0600F684
    cmp/eq #0x4, r0
    bt .L_0600F68A
    cmp/eq #0x5, r0
    bt .L_0600F690
    cmp/eq #0x6, r0
    bt .L_0600F696
    cmp/eq #0x7, r0
    bt .L_0600F69C
    bra .L_0600F6A2
    nop
.L_0600F672:
    mov r14, r4
    bra FUN_0600F6CE
    mov.l @r15+, r14
.L_0600F678:
    mov r14, r4
    bra FUN_0600F848
    mov.l @r15+, r14
.L_0600F67E:
    mov r14, r4
    bra FUN_0600F8AA
    mov.l @r15+, r14
.L_0600F684:
    mov r14, r4
    bra FUN_0600F9FE
    mov.l @r15+, r14
.L_0600F68A:
    mov r14, r4
    bra FUN_0600FA8C
    mov.l @r15+, r14
.L_0600F690:
    mov r14, r4
    bra FUN_0600FBA0
    mov.l @r15+, r14
.L_0600F696:
    mov r14, r4
    bra FUN_0600FE9C
    mov.l @r15+, r14
.L_0600F69C:
    mov r14, r4
    bra FUN_0600FCC4
    mov.l @r15+, r14
.L_0600F6A2:
    rts
    mov.l @r15+, r14
