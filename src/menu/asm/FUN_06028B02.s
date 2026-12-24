/* FUN_06028B02: CCE's 06028B02-06028B25 */
    .global FUN_06028B02
FUN_06028B02:
    shlr2 r5
    shlr2 r5
    mov #0xF, r3
    and r3, r5
    shll8 r5
    shll2 r5
    shll2 r5
    mov r4, r6
    mov.w .L_wpool_06028BB2, r4
.L_06028B14:
    mov.w r5, @r6
    add #-0x2, r4
    add #0x2, r6
    tst r4, r4
    mov.w r5, @r6
    bf/s .L_06028B14
    add #0x2, r6
    rts
    nop
