/* copy_text: CCE's 060095F0-0600963F
 * Copies the text r1 to r0 with its end. C's strcpy. It goes on, its registers still on the stack,
 * in FUN_060096D4 at 060096DE and FUN_060096D4 at 06009702 and FUN_060096D4 at 06009706 and
 * FUN_060096D4 at 0600970A and FUN_060096D4 at 0600970C and FUN_060096D4 at 0600972C. */
    .global copy_text
copy_text:
    mov.l r3, @-r15
    mov.l r4, @-r15
    mov #0x3, r3
    mov r0, r4
    and r3, r4
    and r1, r3
    or r4, r3
    tst r3, r3
    bt .L_06009634
    mov r0, r4
    mov.b @r1+, r0
    mov r4, r3
.L_06009608:
    cmp/eq #0x0, r0
    mov.b r0, @r3
    bt .L_0600962C
    mov.b @r1+, r0
    cmp/eq #0x0, r0
    mov.b r0, @(1, r3)
    bt .L_0600962C
    mov.b @r1+, r0
    cmp/eq #0x0, r0
    mov.b r0, @(2, r3)
    bt .L_0600962C
    mov.b @r1+, r0
    cmp/eq #0x0, r0
    mov.b r0, @(3, r3)
    bt .L_0600962C
    mov.b @r1+, r0
    bra .L_06009608
    add #0x4, r3
.L_0600962C:
    mov r4, r0
    mov.l @r15+, r4
    rts
    mov.l @r15+, r3
.L_06009634:
    mov.l .L_FUN_060096D4_0600963C, r3
    jmp @r3
    nop
    nop
    .balign 4
.L_FUN_060096D4_0600963C:
    .4byte FUN_060096D4
