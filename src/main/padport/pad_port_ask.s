/* pad_port_ask: CCE's 0600C4C6-0600C56D
 * Gives the SMPC the command for it (INTBACK, 10h). */
    .global pad_port_ask
pad_port_ask:
    mov.l .L_DAT_060136B0_0600C540, r4
    mov.b @r4, r0
    extu.b r0, r0
    cmp/eq #0x4, r0
    bf .L_0600C4D4
    rts
    mov #0x1, r0
.L_0600C4D4:
    mov.l .L_pool_0600C544, r6
    mov #0x1, r5
    mov #0x3, r2
    mov.b r2, @r4
    mov.b @r6, r3
    extu.b r3, r3
    and r5, r3
    cmp/eq r5, r3
    bf .L_0600C548
    rts
    mov #0x1, r0
.L_wpool_0600C4EA:
    .2byte 0x00F0
    .balign 4
.L_DAT_06013668_0600C4EC:
    .4byte DAT_06013668
.L_DAT_06013670_0600C4F0:
    .4byte DAT_06013670
.L_DAT_06013674_0600C4F4:
    .4byte DAT_06013674
.L_DAT_0601366C_0600C4F8:
    .4byte DAT_0601366C
.L_DAT_060136A4_0600C4FC:
    .4byte DAT_060136A4
.L_DAT_060136BC_0600C500:
    .4byte DAT_060136BC
.L_DAT_0601364C_0600C504:
    .4byte DAT_0601364C
.L_DAT_06013654_0600C508:
    .4byte DAT_06013654
.L_DAT_06013660_0600C50C:
    .4byte DAT_06013660
.L_DAT_060136C0_0600C510:
    .4byte DAT_060136C0
.L_DAT_060136C1_0600C514:
    .4byte DAT_060136C1
.L_DAT_060136C2_0600C518:
    .4byte DAT_060136C2
.L_DAT_060136C3_0600C51C:
    .4byte DAT_060136C3
.L_DAT_060136C4_0600C520:
    .4byte DAT_060136C4
.L_DAT_060136C5_0600C524:
    .4byte DAT_060136C5
.L_DAT_06013678_0600C528:
    .4byte DAT_06013678
.L_DAT_060136A8_0600C52C:
    .4byte DAT_060136A8
.L_DAT_060136AC_0600C530:
    .4byte DAT_060136AC
.L_DAT_060136B4_0600C534:
    .4byte DAT_060136B4
.L_DAT_06013646_0600C538:
    .4byte DAT_06013646
.L_DAT_06013698_0600C53C:
    .4byte DAT_06013698
.L_DAT_060136B0_0600C540:
    .4byte DAT_060136B0
.L_pool_0600C544:
    .4byte 0x20100063
.L_0600C548:
    mov.b r5, @r6
    mov.l .L_DAT_06013643_0600C65C, r5
    mov.l .L_pool_0600C660, r2
    mov.b @r5, r3
    mov.l .L_pool_0600C664, r1
    mov.b r3, @r2
    mov.b @(1, r5), r0
    mov #0x10, r2
    mov.l .L_pool_0600C668, r3
    mov.b r0, @r1
    mov.b @(2, r5), r0
    mov #0x2, r1
    mov.b r0, @r3
    mov.l .L_pool_0600C66C, r0
    mov.b r2, @r0
    mov #0x0, r0
    mov.b r1, @r4
    rts
    nop
