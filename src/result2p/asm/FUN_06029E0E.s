/* FUN_06029E0E: CCE's 06029E0E-06029E47
 * Nothing in the program leads here. */
    .global FUN_06029E0E
FUN_06029E0E:
    mov.w .L_wpool_06029E22, r6
    mov.l .L_pool_06029E40, r3
    and r6, r5
    mov.l .L_pool_06029E44, r2
    and r6, r4
    mov.w r4, @r3
    rts
    mov.w r5, @r2
.L_wpool_06029E1E:
    .2byte 0x0FFF
.L_wpool_06029E20:
    .2byte 0x1000
.L_wpool_06029E22:
    .2byte 0x07FF
    .balign 4
.L_pool_06029E24:
    .4byte 0x25E00000
.L_pool_06029E28:
    .4byte 0x25F80070
.L_pool_06029E2C:
    .4byte 0x25F80074
.L_pool_06029E30:
    .4byte 0x25F80080
.L_pool_06029E34:
    .4byte 0x25F80084
.L_pool_06029E38:
    .4byte 0x25F80090
.L_pool_06029E3C:
    .4byte 0x25F80092
.L_pool_06029E40:
    .4byte 0x25F80094
.L_pool_06029E44:
    .4byte 0x25F80096
