/* FUN_06036288: CCE's 06036288-0603640F
 * Nothing in the program leads here. */
    .global FUN_06036288
FUN_06036288:
    mov.l .L_pool_060363E8, r5
    mov.l .L_DAT_060539D0_060363E4, r4
    mov.l .L_pool_060363EC, r3
    mov.l @r4, r0
    mov.l .L_pool_060363F0, r2
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    shlr2 r0
    and #0x3, r0
    mov.b r0, @r5
    mov.l @r4, r0
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0x3, r0
    mov.b r0, @(1, r5)
    mov.l @r4, r0
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    and #0x3, r0
    mov.b r0, @r3
    mov.l @r4, r0
    mov.b @r0, r0
    and #0x3, r0
    mov.b r0, @r2
    mov.l @r4, r3
    add #0x1, r3
    mov r3, r0
    mov.l r3, @r4
    mov.l .L_pool_060363F4, r5
    /* == Ultimate: attract_save_slct == */
    mov.b @r0, r1  /* the byte; r5: 002FC39B */
    mov.l .L_pool_060363FC, r3
    mov r1, r0
    and #0x7, r0
    mov.b r0, @r3  /* ghost type */
    mov r1, r0
    shlr2 r0
    shlr r0
    and #0x1, r0
    mov.b r0, @(12, r3)  /* the attract (002FC3AB) */
    mov r1, r0
    shlr2 r0
    shlr2 r0
    and #0x1, r0
    mov.b r0, @(3, r5)  /* time attack section lap */
    mov r1, r0
    shlr2 r0
    shlr2 r0
    shlr r0
    and #0x1, r0
    mov.b r0, @(2, r5)  /* time attack time compare */
    mov r1, r0
    shlr2 r0
    shlr2 r0
    shlr2 r0
    and #0x1, r0
    mov.b r0, @(1, r5)  /* arcade section lap */
    mov r1, r0
    shlr2 r0
    shlr2 r0
    shlr2 r0
    shlr r0
    and #0x1, r0
    mov.b r0, @r5  /* arcade time compare */
    mov.l .L_pool_06036408, r5  /* the next byte's */
    nop
    nop
    nop
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov r2, r0
    mov.l .L_pool_06036404, r3
    mov.b @r0, r0
    mov.l .L_pool_06036400, r2
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    shlr2 r0
    shlr r0
    and #0x1, r0
    mov.b r0, @r2
    mov.l @r4, r0
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0x7, r0
    mov.b r0, @r3
    mov.l @r4, r0
    mov.b @r0, r0
    and #0xF, r0
    mov.b r0, @r5
    mov.l @r4, r2
    add #0x1, r2
    mov r2, r0
    mov.l r2, @r4
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov.b r0, @(1, r5)
    mov.l @r4, r0
    mov.b @r0, r0
    and #0xF, r0
    mov.b r0, @(2, r5)
    mov.l @r4, r2
    add #0x1, r2
    mov r2, r0
    mov.l r2, @r4
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov.b r0, @(3, r5)
    mov.l @r4, r0
    mov.b @r0, r0
    and #0xF, r0
    mov.b r0, @(4, r5)
    mov.l @r4, r2
    add #0x1, r2
    mov r2, r0
    mov.l r2, @r4
    mov.l .L_pool_0603640C, r5
    mov.b @r0, r0
    mov r5, r6
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0x7, r0
    mov.b r0, @r5
    add #0x3, r6
    mov.l @r4, r0
    mov.b @r0, r0
    and #0x7, r0
    mov.b r0, @r6
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov r2, r0
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0x7, r0
    mov.b r0, @(1, r5)
    mov.l @r4, r0
    mov.b @r0, r0
    and #0x7, r0
    mov.b r0, @(1, r6)
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov r2, r0
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0x7, r0
    mov.b r0, @(2, r5)
    mov.l @r4, r0
    mov.b @r0, r0
    and #0x7, r0
    mov.b r0, @(2, r6)
    mov.l @r4, r2
    add #0x1, r2
    rts
    mov.l r2, @r4
    .balign 4
.L_DAT_060539D0_060363E4:
    .4byte DAT_060539D0
.L_pool_060363E8:
    .4byte 0x002FC398
.L_pool_060363EC:
    .4byte 0x002FC234
.L_pool_060363F0:
    .4byte 0x002FC39A
.L_pool_060363F4:
    .4byte 0x002FC39B
    .byte 0x00, 0x2F, 0xC3, 0x9D
    .balign 4
    /* == Ultimate: attract_save_slct == */
.L_pool_060363FC:
    .4byte 0x002FC39F
.L_pool_06036400:
    .4byte 0x002FC3A0
.L_pool_06036404:
    .4byte 0x002FC3A1
    /* == Ultimate: attract_save_slct == */
.L_pool_06036408:
    .4byte 0x002FC3A2
.L_pool_0603640C:
    .4byte 0x002FD72B
