/* FUN_0602E9AA: CCE's 0602E9AA-0602EA07
 * Nothing in the program leads here. */
    .global FUN_0602E9AA
FUN_0602E9AA:
    mov.w .L_wpool_0602E9B8, r6
    mov.w .L_wpool_0602E9B6, r5
    mov.l .L_DAT_060418AC_0602EA00, r3
    mov.l .L_load_colours_0602EA04, r2
    jmp @r2
    mov.l @r3, r4
.L_wpool_0602E9B6:
    .2byte 0x0200
.L_wpool_0602E9B8:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_pool_0602E9BC:
    .4byte 0x0027192A
.L_pool_0602E9C0:
    .4byte 0x00277870
.L_pool_0602E9C4:
    .4byte 0x0027786E
.L_pool_0602E9C8:
    .4byte 0x00250000
.L_pool_0602E9CC:
    .4byte 0x00256DC4
.L_pool_0602E9D0:
    .4byte 0x00256DC2
.L_pool_0602E9D4:
    .4byte 0x25E40000
.L_copy_bytes_0602E9D8:
    .4byte copy_bytes
.L_DAT_060418B0_0602E9DC:
    .4byte DAT_060418B0
.L_DAT_060418A4_0602E9E0:
    .4byte DAT_060418A4
.L_DAT_060532B2_0602E9E4:
    .4byte DAT_060532B2
.L_DAT_060532AC_0602E9E8:
    .4byte DAT_060532AC
.L_DAT_060532B0_0602E9EC:
    .4byte DAT_060532B0
.L_DAT_060532AE_0602E9F0:
    .4byte DAT_060532AE
.L_pool_0602E9F4:
    .4byte 0x25E6C000
.L_DAT_060418A8_0602E9F8:
    .4byte DAT_060418A8
.L_put_box_256_0602E9FC:
    .4byte put_box_256
.L_DAT_060418AC_0602EA00:
    .4byte DAT_060418AC
.L_load_colours_0602EA04:
    .4byte load_colours
