/* FUN_06006888: CCE's 06006888-0600689D */
    .global FUN_06006888
FUN_06006888:
    mov.l .L_pool_06006978, r3
    exts.w r4, r0
    shll r0
    exts.w r5, r5
    shll2 r5
    shll2 r5
    shll2 r5
    shll r5
    add r5, r0
    rts
    add r3, r0
