/* letter_index: CCE's 06029420-06029493
 * The place of character r4 in the letters' picture: 0-9, A-Z, then ' " - and the full stop. 29h
 * for any other. */
    .global letter_index
letter_index:
    mov.l r14, @-r15
    mov #0x30, r3
    extu.b r4, r14
    cmp/ge r3, r14
    bf .L_06029438
    mov #0x39, r1
    cmp/gt r1, r14
    bt .L_06029438
    mov.w .L_wpool_06029474, r0
    add r4, r0
    rts
    mov.l @r15+, r14
.L_06029438:
    mov #0x41, r2
    cmp/ge r2, r14
    bf .L_0602944C
    mov #0x5A, r1
    cmp/gt r1, r14
    bt .L_0602944C
    mov.w .L_wpool_06029476, r0
    add r4, r0
    rts
    mov.l @r15+, r14
.L_0602944C:
    mov r14, r0
    cmp/eq #0x22, r0
    bt .L_06029468
    cmp/eq #0x27, r0
    bt .L_06029462
    cmp/eq #0x2D, r0
    bt .L_0602946E
    cmp/eq #0x2E, r0
    bt .L_06029488
    bra .L_0602948E
    nop
.L_06029462:
    mov #0x24, r0
    rts
    mov.l @r15+, r14
.L_06029468:
    mov #0x25, r0
    rts
    mov.l @r15+, r14
.L_0602946E:
    mov #0x26, r0
    rts
    mov.l @r15+, r14
.L_wpool_06029474:
    .2byte 0x00D0
.L_wpool_06029476:
    .2byte 0x00C9
    .balign 4
.L_pool_06029478:
    .4byte COLOUR_RAM
.L_pool_0602947C:
    .4byte CHARS_DIGITS
.L_pool_06029480:
    .4byte SELECT_SMALL_DIGITS_MAP
.L_pool_06029484:
    .4byte MAP_NBG2
.L_06029488:
    mov #0x27, r0
    rts
    mov.l @r15+, r14
.L_0602948E:
    mov #0x29, r0
    rts
    mov.l @r15+, r14
