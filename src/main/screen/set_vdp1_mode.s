/* set_vdp1_mode: CCE's 06007160-0600718D
 * r4 = 0: the VDP1 erases and draws each VBlank by itself; 1: it changes its frame when told. */
    .global set_vdp1_mode
set_vdp1_mode:
    mov.l .L_pool_06007254, r6
    extu.b r4, r0
    mov #0x2, r7
    cmp/eq #0x0, r0
    bt/s .L_06007174
    mov #0x0, r5
    cmp/eq #0x1, r0
    bt .L_0600717E
    bra .L_0600718A
    nop
.L_06007174:
    mov.l .L_pool_0600723C, r3
    mov.w r5, @r3
    mov.l .L_pool_06007240, r2
    bra .L_06007188
    mov.w r7, @r2
.L_0600717E:
    mov #0x3, r3
    mov.l .L_pool_0600723C, r2
    mov.w r3, @r2
    mov.l .L_pool_06007240, r1
    mov.w r7, @r1
.L_06007188:
    mov.w r5, @r6
.L_0600718A:
    rts
    nop
