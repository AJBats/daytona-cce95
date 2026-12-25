/* unused_atan2: CCE's 060300B0-0603013F
 * r0 = the angle of the point r4 along, r5 across, 65536 to the turn. */
    .global unused_atan2
unused_atan2:
    mov r4, r0
    or r5, r0
    tst r0, r0
    bt .L_060300FC
    mov #0x0, r1
    cmp/pz r4
    bt .L_060300C2
    neg r4, r4
    mov #0x8, r1
.L_060300C2:
    cmp/pz r5
    bt .L_060300CA
    neg r5, r5
    add #0x4, r1
.L_060300CA:
    cmp/ge r5, r4
    bt .L_060300D6
    mov r5, r0
    mov r4, r5
    mov r0, r4
    add #0x2, r1
.L_060300D6:
    mov #-0x1, r2
    shll8 r2
    mov.l r4, @(0, r2)
    swap.w r5, r0
    exts.w r0, r0
    mov.l r0, @(16, r2)
    shll16 r5
    mov.l r5, @(20, r2)
    mova DAT_06030130, r0
    mov.w @(r0, r1), r1
    mov #-0x2, r3
    mov.l .L_DAT_060345E0_06030170, r4
    mov.l @(28, r2), r0
    shlr2 r0
    shlr2 r0
    shlr2 r0
    and r3, r0
    braf r1
    mov.w @(r0, r4), r2
.L_base_060300FC:
.L_060300FC:
    rts
    mov #0x0, r0
.L_06030100:
    rts
    mov r2, r0
.L_06030104:
    mov.l .L_pool_06030174, r0
    rts
    sub r2, r0
.L_0603010A:
    mov.l .L_pool_06030174, r0
    rts
    add r2, r0
.L_06030110:
    mov.l .L_pool_06030178, r0
    rts
    sub r2, r0
.L_06030116:
    mov.l .L_pool_06030178, r0
    sub r0, r2
    rts
    mov r2, r0
.L_0603011E:
    mov.l .L_pool_0603017C, r0
    rts
    sub r2, r0
.L_06030124:
    mov.l .L_pool_06030174, r0
    sub r0, r2
    rts
    mov r2, r0
.L_0603012C:
    rts
    neg r2, r0
    .balign 4
DAT_06030130:
    .2byte .L_06030100 - .L_base_060300FC
    .2byte .L_06030104 - .L_base_060300FC
    .2byte .L_0603012C - .L_base_060300FC
    .2byte .L_06030124 - .L_base_060300FC
    .2byte .L_06030110 - .L_base_060300FC
    .2byte .L_0603010A - .L_base_060300FC
    .2byte .L_06030116 - .L_base_060300FC
    .2byte .L_0603011E - .L_base_060300FC
