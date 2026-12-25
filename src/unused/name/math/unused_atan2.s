/* unused_atan2: CCE's 06035E48-06035ED7
 * r0 = the angle of the point r4 along, r5 across, 65536 to the turn. */
    .global unused_atan2
unused_atan2:
    mov r4, r0
    or r5, r0
    tst r0, r0
    bt .L_06035E94
    mov #0x0, r1
    cmp/pz r4
    bt .L_06035E5A
    neg r4, r4
    mov #0x8, r1
.L_06035E5A:
    cmp/pz r5
    bt .L_06035E62
    neg r5, r5
    add #0x4, r1
.L_06035E62:
    cmp/ge r5, r4
    bt .L_06035E6E
    mov r5, r0
    mov r4, r5
    mov r0, r4
    add #0x2, r1
.L_06035E6E:
    mov #-0x1, r2
    shll8 r2
    mov.l r4, @(0, r2)
    swap.w r5, r0
    exts.w r0, r0
    mov.l r0, @(16, r2)
    shll16 r5
    mov.l r5, @(20, r2)
    mova DAT_06035EC8, r0
    mov.w @(r0, r1), r1
    mov #-0x2, r3
    mov.l .L_DAT_0603A378_06035F08, r4
    mov.l @(28, r2), r0
    shlr2 r0
    shlr2 r0
    shlr2 r0
    and r3, r0
    braf r1
    mov.w @(r0, r4), r2
.L_base_06035E94:
.L_06035E94:
    rts
    mov #0x0, r0
.L_06035E98:
    rts
    mov r2, r0
.L_06035E9C:
    mov.l .L_pool_06035F0C, r0
    rts
    sub r2, r0
.L_06035EA2:
    mov.l .L_pool_06035F0C, r0
    rts
    add r2, r0
.L_06035EA8:
    mov.l .L_pool_06035F10, r0
    rts
    sub r2, r0
.L_06035EAE:
    mov.l .L_pool_06035F10, r0
    sub r0, r2
    rts
    mov r2, r0
.L_06035EB6:
    mov.l .L_pool_06035F14, r0
    rts
    sub r2, r0
.L_06035EBC:
    mov.l .L_pool_06035F0C, r0
    sub r0, r2
    rts
    mov r2, r0
.L_06035EC4:
    rts
    neg r2, r0
    .balign 4
DAT_06035EC8:
    .2byte .L_06035E98 - .L_base_06035E94
    .2byte .L_06035E9C - .L_base_06035E94
    .2byte .L_06035EC4 - .L_base_06035E94
    .2byte .L_06035EBC - .L_base_06035E94
    .2byte .L_06035EA8 - .L_base_06035E94
    .2byte .L_06035EA2 - .L_base_06035E94
    .2byte .L_06035EAE - .L_base_06035E94
    .2byte .L_06035EB6 - .L_base_06035E94
