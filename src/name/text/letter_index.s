/* letter_index: CCE's 0602D498-0602D50B
 * The place of character r4 in the letters' picture: 0-9, A-Z, then ' " - and the full stop. 29h
 * for any other. */
    .global letter_index
letter_index:
    mov.l r14, @-r15
    mov #0x30, r3
    extu.b r4, r14
    cmp/ge r3, r14
    bf .L_0602D4B0
    mov #0x39, r1
    cmp/gt r1, r14
    bt .L_0602D4B0
    mov.w .L_wpool_0602D4EC, r0
    add r4, r0
    rts
    mov.l @r15+, r14
.L_0602D4B0:
    mov #0x41, r2
    cmp/ge r2, r14
    bf .L_0602D4C4
    mov #0x5A, r1
    cmp/gt r1, r14
    bt .L_0602D4C4
    mov.w .L_wpool_0602D4EE, r0
    add r4, r0
    rts
    mov.l @r15+, r14
.L_0602D4C4:
    mov r14, r0
    cmp/eq #0x22, r0
    bt .L_0602D4E0
    cmp/eq #0x27, r0
    bt .L_0602D4DA
    cmp/eq #0x2D, r0
    bt .L_0602D4E6
    cmp/eq #0x2E, r0
    bt .L_0602D500
    bra .L_0602D506
    nop
.L_0602D4DA:
    mov #0x24, r0
    rts
    mov.l @r15+, r14
.L_0602D4E0:
    mov #0x25, r0
    rts
    mov.l @r15+, r14
.L_0602D4E6:
    mov #0x26, r0
    rts
    mov.l @r15+, r14
.L_wpool_0602D4EC:
    .2byte 0x00D0
.L_wpool_0602D4EE:
    .2byte 0x00C9
    .balign 4
.L_pool_0602D4F0:
    .4byte 0x25F00000
.L_pool_0602D4F4:
    .4byte 0x25E09000
.L_pool_0602D4F8:
    .4byte 0x00000000
.L_pool_0602D4FC:
    .4byte 0x25E60000
.L_0602D500:
    mov #0x27, r0
    rts
    mov.l @r15+, r14
.L_0602D506:
    mov #0x29, r0
    rts
    mov.l @r15+, r14
