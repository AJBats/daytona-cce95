/* FUN_060096D4: CCE's 060096D4-06009737
 * Not a function: a piece of FUN_060095F0. */
    .global FUN_060096D4
FUN_060096D4:
    mov.l r5, @-r15
    mov.l r6, @-r15
    mov r0, r3
    mov.l @r1+, r4
    mov #0x0, r6
.L_060096DE:
    cmp/str r4, r6
    bt .L_0600970C
    mov.l @r1+, r5
    mov.l r4, @r0
    cmp/str r5, r6
    bt .L_06009702
    mov.l @r1+, r4
    mov.l r5, @(4, r0)
    cmp/str r4, r6
    bt .L_06009706
    mov.l @r1+, r5
    mov.l r4, @(8, r0)
    cmp/str r5, r6
    bt .L_0600970A
    mov.l @r1+, r4
    mov.l r5, @(12, r0)
    bra .L_060096DE
    add #0x10, r0
.L_06009702:
    bra .L_0600970C
    add #0x4, r0
.L_06009706:
    bra .L_0600970C
    add #0x8, r0
.L_0600970A:
    add #0xC, r0
.L_0600970C:
    add #-0x4, r1
    mov r0, r6
    mov.b @r1+, r0
    cmp/eq #0x0, r0
    mov.b r0, @r6
    bt .L_0600972C
    mov.b @r1+, r0
    cmp/eq #0x0, r0
    mov.b r0, @(1, r6)
    bt .L_0600972C
    mov.b @r1+, r0
    cmp/eq #0x0, r0
    mov.b r0, @(2, r6)
    bt .L_0600972C
    mov.b @r1+, r0
    mov.b r0, @(3, r6)
.L_0600972C:
    mov.l @r15+, r6
    mov r3, r0
    mov.l @r15+, r5
    mov.l @r15+, r4
    rts
    mov.l @r15+, r3
