/* load_cartridge_save: CCE's 0603792E-0603799B
 * The same code as the backup program's load_cartridge_save.
 * Nothing in the program leads here. */
    .global load_cartridge_save
load_cartridge_save:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x0, r13
    mov.l r12, @-r15
    mov r13, r14
    mov.l r11, @-r15
    mov #0x1, r12
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_save_sum_right_06037990, r10
    mov.l .L_read_cartridge_save_06037998, r11
.L_06037944:
    jsr @r11
    nop
    mov r0, r4
    extu.b r4, r3
    tst r3, r3
    bf .L_06037960
    jsr @r10
    nop
    tst r0, r0
    bt/s .L_0603795E
    add #0x1, r14
    bra .L_06037960
    mov r13, r4
.L_0603795E:
    mov r12, r4
.L_06037960:
    extu.b r4, r2
    tst r2, r2
    bt .L_0603796E
    extu.b r14, r3
    mov #0x3, r2
    cmp/ge r2, r3
    bf .L_06037944
.L_0603796E:
    mov r4, r0
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0603797E:
    .2byte 0xFF68
.L_wpool_06037980:
    .2byte 0x0098
    .2byte 0xFFFF
    .balign 4
.L_DAT_060410EC_06037984:
    .4byte DAT_060410EC
.L_DAT_06056A20_06037988:
    .4byte DAT_06056A20
.L_FUN_06057BD0_0603798C:
    .4byte FUN_06057BD0
.L_save_sum_right_06037990:
    .4byte save_sum_right
.L_read_system_save_06037994:
    .4byte read_system_save
.L_read_cartridge_save_06037998:
    .4byte read_cartridge_save
