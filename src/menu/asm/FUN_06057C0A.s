/* FUN_06057C0A: CCE's 06057C0A-06057C19
 * Nothing in the program leads here. */
    .global FUN_06057C0A
FUN_06057C0A:
    sts.l pr, @-r15
    add #-0x10, r15
    mov.l r4, @(8, r15)
    mov.l r5, @(4, r15)
    mov.l r6, @r15
    bsr FUN_06057998
    nop
    mov.l r0, @(12, r15)
