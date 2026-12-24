/* FUN_06029B84: CCE's 06029B84-06029BA7
 * Nothing in the program leads here. */
    .global FUN_06029B84
FUN_06029B84:
    shlr2 r5
    shlr2 r5
    mov #0xF, r3
    and r3, r5
    shll8 r5
    shll2 r5
    shll2 r5
    mov r4, r6
    mov.w .L_wpool_06029C2E, r4
.L_06029B96:
    add #-0x2, r4
    mov.w r5, @r6
    tst r4, r4
    add #0x2, r6
    mov.w r5, @r6
    bf/s .L_06029B96
    add #0x2, r6
    rts
    nop
