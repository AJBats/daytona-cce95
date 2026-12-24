/* FUN_0600DC0A: CCE's 0600DC0A-0600DC17
 * Nothing in the program leads here. */
    .global FUN_0600DC0A
FUN_0600DC0A:
    mov.l @r4, r3
    mov.l r3, @r5
    mov.l @(4, r4), r2
    mov.l r2, @r6
    mov.l @(44, r4), r3
    rts
    mov.l r3, @r7
