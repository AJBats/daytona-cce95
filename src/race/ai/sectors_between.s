/* sectors_between: CCE's 0603FBD0-0603FBFB
 * r0 = how many sectors from r4 to r5, the short way round the lap, below 0 for back. */
    .global sectors_between
sectors_between:
    mov #0x0, r7
    cmp/gt r4, r5
    bt .L_0603FBDE
    not r7, r7
    sub r5, r4
    bra .L_0603FBE0
    mov r4, r5
.L_0603FBDE:
    sub r4, r5
.L_0603FBE0:
    mov.l .L_pool_0603FC6C, r4
    mov.w @r4, r4
    sub r5, r4
    cmp/gt r5, r4
    bt .L_0603FBF0
    mov r4, r6
    bra .L_0603FBF2
    not r7, r7
.L_0603FBF0:
    mov r5, r6
.L_0603FBF2:
    tst r7, r7
    bt .L_0603FBF8
    neg r6, r6
.L_0603FBF8:
    rts
    mov r6, r0
