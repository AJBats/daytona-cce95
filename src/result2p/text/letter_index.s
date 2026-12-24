/* letter_index: CCE's 06029754-060297B5
 * The place of character r4 in the letters' pictures: 0-9, A-Z, then ' " and -. 28h for any other. */
    .global letter_index
letter_index:
    mov.l r14, @-r15
    mov #0x30, r3
    extu.b r4, r14
    cmp/ge r3, r14
    bf .L_06029778
    mov #0x39, r1
    cmp/gt r1, r14
    bt .L_06029778
    mov.w .L_wpool_0602976E, r0
    add r4, r0
    rts
    mov.l @r15+, r14
.L_wpool_0602976C:
    .2byte 0x2000
.L_wpool_0602976E:
    .2byte 0x00D0
    .balign 4
.L_pool_06029770:
    .4byte 0x25E00000
.L_letter_maps_06029774:
    .4byte letter_maps
.L_06029778:
    mov #0x41, r2
    cmp/ge r2, r14
    bf .L_0602978C
    mov #0x5A, r1
    cmp/gt r1, r14
    bt .L_0602978C
    mov.w .L_wpool_060298A4, r0
    add r4, r0
    rts
    mov.l @r15+, r14
.L_0602978C:
    mov r14, r0
    cmp/eq #0x22, r0
    bt .L_060297A4
    cmp/eq #0x27, r0
    bt .L_0602979E
    cmp/eq #0x2D, r0
    bt .L_060297AA
    bra .L_060297B0
    nop
.L_0602979E:
    mov #0x24, r0
    rts
    mov.l @r15+, r14
.L_060297A4:
    mov #0x25, r0
    rts
    mov.l @r15+, r14
.L_060297AA:
    mov #0x26, r0
    rts
    mov.l @r15+, r14
.L_060297B0:
    mov #0x28, r0
    rts
    mov.l @r15+, r14
