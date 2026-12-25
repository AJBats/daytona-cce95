/* unused_atan2: CCE's 0603AAF0-0603AB7F
 * r0 = the angle of the point r4 along, r5 across, 65536 to the turn. */
    .global unused_atan2
unused_atan2:
    mov r4, r0
    or r5, r0
    tst r0, r0
    bt .L_0603AB3C
    mov #0x0, r1
    cmp/pz r4
    bt .L_0603AB02
    neg r4, r4
    mov #0x8, r1
.L_0603AB02:
    cmp/pz r5
    bt .L_0603AB0A
    neg r5, r5
    add #0x4, r1
.L_0603AB0A:
    cmp/ge r5, r4
    bt .L_0603AB16
    mov r5, r0
    mov r4, r5
    mov r0, r4
    add #0x2, r1
.L_0603AB16:
    mov #-0x1, r2
    shll8 r2
    mov.l r4, @(0, r2)
    swap.w r5, r0
    exts.w r0, r0
    mov.l r0, @(16, r2)
    shll16 r5
    mov.l r5, @(20, r2)
    mova DAT_0603AB70, r0
    mov.w @(r0, r1), r1
    mov #-0x2, r3
    mov.l .L_DAT_0603F020_0603ABB0, r4
    mov.l @(28, r2), r0
    shlr2 r0
    shlr2 r0
    shlr2 r0
    and r3, r0
    braf r1
    mov.w @(r0, r4), r2
.L_base_0603AB3C:
.L_0603AB3C:
    rts
    mov #0x0, r0
.L_0603AB40:
    rts
    mov r2, r0
.L_0603AB44:
    mov.l .L_pool_0603ABB4, r0
    rts
    sub r2, r0
.L_0603AB4A:
    mov.l .L_pool_0603ABB4, r0
    rts
    add r2, r0
.L_0603AB50:
    mov.l .L_pool_0603ABB8, r0
    rts
    sub r2, r0
.L_0603AB56:
    mov.l .L_pool_0603ABB8, r0
    sub r0, r2
    rts
    mov r2, r0
.L_0603AB5E:
    mov.l .L_pool_0603ABBC, r0
    rts
    sub r2, r0
.L_0603AB64:
    mov.l .L_pool_0603ABB4, r0
    sub r0, r2
    rts
    mov r2, r0
.L_0603AB6C:
    rts
    neg r2, r0
    .balign 4
DAT_0603AB70:
    .2byte .L_0603AB40 - .L_base_0603AB3C
    .2byte .L_0603AB44 - .L_base_0603AB3C
    .2byte .L_0603AB6C - .L_base_0603AB3C
    .2byte .L_0603AB64 - .L_base_0603AB3C
    .2byte .L_0603AB50 - .L_base_0603AB3C
    .2byte .L_0603AB4A - .L_base_0603AB3C
    .2byte .L_0603AB56 - .L_base_0603AB3C
    .2byte .L_0603AB5E - .L_base_0603AB3C
