/* FUN_0600CBA2: CCE's 0600CBA2-0600CBB5 */
    .global FUN_0600CBA2
FUN_0600CBA2:
    mov r4, r0
    mov r4, r3
    shll r0
    add r3, r0
    shll2 r0
    shll r0
    add r5, r0
    mov.b @(11, r0), r0
    rts
    extu.b r0, r0
