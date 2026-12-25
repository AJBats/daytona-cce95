/* FUN_0603A410: CCE's 0603A410-0603A46F
 * Nothing in the program leads here. */
    .global FUN_0603A410
FUN_0603A410:
    mov.l @(44, r4), r0
    mov #-0x1, r3
    cmp/pl r0
    bf/s .L_0603A46C
    shll8 r3
    mov.l .L_pool_0603A4D4, r1
    mov.l r0, @(0, r3)
    mov.l .L_DAT_06057880_0603A4D8, r7
    cmp/gt r0, r1
    bf .L_0603A46C
    mov.w @(12, r7), r0
    mov #0x0, r1
    mov.l r0, @(16, r3)
    mov.l r1, @(20, r3)
    mov.l @(12, r4), r1
    mov.l @(28, r4), r2
    shlr r5
    mov.l .L_DAT_06057800_0603A4DC, r7
    mov.l @(24, r7), r6
    exts.w r6, r7
    swap.w r6, r6
    exts.w r6, r6
    mov.l @(28, r3), r3
    dmuls.l r3, r1
    sts mach, r1
    dmuls.l r3, r2
    sts mach, r2
    dmuls.l r3, r5
    sts mach, r5
    sub r5, r1
    cmp/ge r1, r6
    bf .L_0603A46C
    neg r6, r6
    add r5, r1
    add r5, r1
    cmp/ge r6, r1
    bf .L_0603A46C
    sub r5, r2
    cmp/ge r2, r7
    bf .L_0603A46C
    neg r7, r7
    add r5, r2
    add r5, r2
    rts
    cmp/ge r7, r2
    nop
.L_0603A46C:
    rts
    nop
