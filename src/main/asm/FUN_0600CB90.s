/* FUN_0600CB90: CCE's 0600CB90-0600CBA1 */
    .global FUN_0600CB90
FUN_0600CB90:
    mov r4, r0
    mov r4, r3
    shll r0
    add r3, r0
    shll2 r0
    add r5, r0
    mov.b @(11, r0), r0
    rts
    extu.b r0, r0
