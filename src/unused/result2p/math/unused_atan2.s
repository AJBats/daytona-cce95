/* unused_atan2: CCE's 0602D228-0602D2B7
 * r0 = the angle of the point r4 along, r5 across, 65536 to the turn. */
    .global unused_atan2
unused_atan2:
    mov r4, r0
    or r5, r0
    tst r0, r0
    bt .L_0602D274
    mov #0x0, r1
    cmp/pz r4
    bt .L_0602D23A
    neg r4, r4
    mov #0x8, r1
.L_0602D23A:
    cmp/pz r5
    bt .L_0602D242
    neg r5, r5
    add #0x4, r1
.L_0602D242:
    cmp/ge r5, r4
    bt .L_0602D24E
    mov r5, r0
    mov r4, r5
    mov r0, r4
    add #0x2, r1
.L_0602D24E:
    mov #-0x1, r2
    shll8 r2
    mov.l r4, @(0, r2)
    swap.w r5, r0
    exts.w r0, r0
    mov.l r0, @(16, r2)
    shll16 r5
    mov.l r5, @(20, r2)
    mova DAT_0602D2A8, r0
    mov.w @(r0, r1), r1
    mov #-0x2, r3
    mov.l .L_DAT_06031758_0602D2E8, r4
    mov.l @(28, r2), r0
    shlr2 r0
    shlr2 r0
    shlr2 r0
    and r3, r0
    braf r1
    mov.w @(r0, r4), r2
.L_base_0602D274:
.L_0602D274:
    rts
    mov #0x0, r0
.L_0602D278:
    rts
    mov r2, r0
.L_0602D27C:
    mov.l .L_pool_0602D2EC, r0
    rts
    sub r2, r0
.L_0602D282:
    mov.l .L_pool_0602D2EC, r0
    rts
    add r2, r0
.L_0602D288:
    mov.l .L_pool_0602D2F0, r0
    rts
    sub r2, r0
.L_0602D28E:
    mov.l .L_pool_0602D2F0, r0
    sub r0, r2
    rts
    mov r2, r0
.L_0602D296:
    mov.l .L_pool_0602D2F4, r0
    rts
    sub r2, r0
.L_0602D29C:
    mov.l .L_pool_0602D2EC, r0
    sub r0, r2
    rts
    mov r2, r0
.L_0602D2A4:
    rts
    neg r2, r0
    .balign 4
DAT_0602D2A8:
    .2byte .L_0602D278 - .L_base_0602D274
    .2byte .L_0602D27C - .L_base_0602D274
    .2byte .L_0602D2A4 - .L_base_0602D274
    .2byte .L_0602D29C - .L_base_0602D274
    .2byte .L_0602D288 - .L_base_0602D274
    .2byte .L_0602D282 - .L_base_0602D274
    .2byte .L_0602D28E - .L_base_0602D274
    .2byte .L_0602D296 - .L_base_0602D274
