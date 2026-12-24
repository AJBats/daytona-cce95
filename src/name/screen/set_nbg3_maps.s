/* set_nbg3_maps: CCE's 0602CC8A-0602CCBF
 * Points NBG3 at the map pages r4 and r5. */
    .global set_nbg3_maps
set_nbg3_maps:
    mov #0x3F, r6
    mov.l .L_pool_0602CD2C, r3
    mov #0x1, r1
    mov.l .L_pool_0602CD30, r2
    mov r4, r7
    shlr8 r7
    shlr2 r7
    shlr2 r7
    shlr r7
    and r6, r7
    shlr8 r5
    shlr2 r5
    shlr2 r5
    shlr r5
    and r6, r5
    shll8 r5
    mov r5, r6
    or r7, r6
    shlr16 r4
    mov.w r6, @r3
    shlr2 r4
    mov.w r6, @r2
    add #-0x10, r3
    shlr r4
    and r1, r4
    rts
    mov.w r4, @r3
