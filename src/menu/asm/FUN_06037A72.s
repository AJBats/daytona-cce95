/* FUN_06037A72: CCE's 06037A72-06037B03
 * Nothing in the program leads here. */
    .global FUN_06037A72
    /* == Ultimate: save_ext_slct == */
FUN_06037A72:
    mov.l .L_DAT_060539D0_06037A7C, r4
    mov.l .L_pool_06037A80, r0
    jmp @r0
    nop
    .2byte 0x0009
    .balign 4
.L_DAT_060539D0_06037A7C:
    .4byte DAT_060539D0
.L_pool_06037A80:
    .4byte main_ext_unpack  /* ext_unpack */
    mov r5, r3
    shar r3
    shar r3
    shar r3
    mov.b r3, @r2
    mov #0x7, r3
    mov.l @r4, r6
    mov #0x1F, r2
    add #0x1, r6
    and r3, r5
    mov.l r6, @r4
    shll2 r5
    mov.l .L_pool_06037AF8, r3
    add #-0x1, r6
    mov.b @r6, r6
    extu.b r6, r1
    shlr2 r1
    shlr2 r1
    shlr r1
    or r1, r5
    mov.b r5, @r0
    and r2, r6
    mov.b r6, @r3
    mov.l @r4, r1
    add #0x1, r1
    mov.l r1, @r4
    add #-0x1, r1
    mov.b @r1, r0
    mov.l .L_pool_06037AFC, r1
    rts
    mov.b r0, @r1
    .2byte 0xFFFF
    .balign 4
.L_FUN_06036700_06037AC4:
    .4byte FUN_06036700
.L_FUN_060367C4_06037AC8:
    .4byte FUN_060367C4
.L_FUN_06036756_06037ACC:
    .4byte FUN_06036756
.L_pool_06037AD0:
    .4byte 0x00210F00
.L_pool_06037AD4:
    .4byte 0x00213F00
.L_pool_06037AD8:
    .4byte 0x00216F00
.L_pool_06037ADC:
    .4byte 0x00219F00
.L_pool_06037AE0:
    .4byte 0x0021CF00
.L_FUN_0603685E_06037AE4:
    .4byte FUN_0603685E
.L_FUN_06036820_06037AE8:
    .4byte FUN_06036820
    .byte 0x00, 0x2F, 0xC0, 0x88, 0x00, 0x2F, 0xC0, 0x87
    .balign 4
    .4byte DAT_060539CC
.L_pool_06037AF8:
    .4byte 0x002FC089
.L_pool_06037AFC:
    .4byte 0x002FC08A
    .4byte DAT_060539D0
