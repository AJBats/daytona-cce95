/* set_nbg2_maps: CCE's 060284E8-0602851D
 * Points NBG2 at the map pages r4 and r5. */
    .global set_nbg2_maps
set_nbg2_maps:
    mov.l .L_pool_060285B8, r3
    mov #0x1, r1
    mov.l .L_pool_060285BC, r2
    mov #0x3F, r6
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
    mov.w r6, @r3
    shlr16 r4
    mov.w r6, @r2
    add #-0xC, r3
    shlr2 r4
    shlr r4
    and r1, r4
    rts
    mov.w r4, @r3
