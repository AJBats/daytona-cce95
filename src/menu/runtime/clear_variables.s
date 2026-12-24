/* clear_variables: CCE's 06034D80-06034D97
 * Clears the menu's variables, 060418A4-06057957, when the program starts. */
    .global clear_variables
clear_variables:
    mov.l .L_backup_init_06034D94, r1
    mov.l .L_pool_06034D90, r2
    mov #0x0, r0
.L_06034D86:
    dt r2
    bf/s .L_06034D86
    mov.b r0, @-r1
    rts
    nop
    .balign 4
.L_pool_06034D90:
    .4byte 0x000160B4
.L_backup_init_06034D94:
    .4byte backup_init
