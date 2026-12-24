/* FUN_06007B2E: CCE's 06007B2E-06007B9F */
    .global FUN_06007B2E
FUN_06007B2E:
    sts.l pr, @-r15
    mov.l .L_FUN_06009BD8_06007C38, r3
    add #-0x24, r15
    mov.l r4, @r15
    mov r15, r4
    add #0x4, r4
    jsr @r3
    nop
    mov r15, r0
    add #0x4, r0
    mov.b @r0, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_06007B98
    mov #0x2, r5
    mov.l .L_DAT_06013364_06007C28, r4
    mov r15, r3
    mov.l .L_DAT_06013365_06007C2C, r1
    mov r15, r2
    add #0x10, r2
    add #0x10, r3
    mov.l r5, @r2
    mov r15, r2
    mov.b @r4, r0
    add #0x10, r2
    mov.b r0, @(4, r3)
    mov r15, r3
    add #0x10, r3
    mov #0x1, r0
    mov.b r0, @(5, r3)
    mov r15, r3
    add #0x10, r3
    mov.l r5, @(8, r3)
    mov.b @r4, r0
    mov r15, r3
    mov.b r0, @(12, r2)
    mov r15, r4
    add #0x10, r3
    mov #0x63, r0
    mov.b r0, @(13, r3)
    add #0x10, r4
    mov.b @r1, r2
    mov #0x10, r0
    mov r15, r3
    add #0x10, r3
    mov.b r2, @(r0, r3)
    mov.l .L_FUN_06009F10_06007C3C, r3
    jsr @r3
    nop
    mov.l @r15, r4
    mov.l .L_FUN_06013BB4_06007C40, r3
    jsr @r3
    nop
.L_06007B98:
    add #0x24, r15
    lds.l @r15+, pr
    rts
    nop
