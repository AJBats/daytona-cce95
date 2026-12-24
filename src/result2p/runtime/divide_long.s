/* divide_long: CCE's 06031C64-06031D37
 * The compiler's helper for a signed divide: r0 = r1 / r0. Dividing by 0 gives 0 and sets the main
 * program's math_error. */
    .global divide_long
divide_long:
    tst r0, r0
    mov.l r2, @-r15
    bt .L_06031D16
    mov.l r3, @-r15
    mov #0x0, r2
    mov.l r4, @-r15
    div0s r2, r1
    movt r4
    subc r3, r3
    subc r2, r1
    div0s r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    div0s r2, r3
    movt r2
    xor r4, r2
    rotcr r2
    bf .L_06031D0A
    div0s r0, r3
    shar r3
    div1 r0, r3
.L_06031D0A:
    add r4, r3
    mov r3, r0
    mov.l @r15+, r4
    mov.l @r15+, r3
    rts
    mov.l @r15+, r2
.L_06031D16:
    mov.l .L_pool_06031D24, r1
    mov.l .L_pool_06031D28, r2
    mov #0x0, r0
    mov.l r2, @r1
    rts
    mov.l @r15+, r2
    .2byte 0x0009
    .balign 4
.L_pool_06031D24:
    .4byte main_math_error
.L_pool_06031D28:
    .4byte 0x0000044E
    /* The dashes for a time there is none of. */
    .global no_time_text
no_time_text:
    .asciz "--'--\"--"
    .byte 0x00, 0x00, 0x00
