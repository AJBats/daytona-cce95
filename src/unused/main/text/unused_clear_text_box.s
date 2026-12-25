/* unused_clear_text_box: CCE's 06006CB0-06006CE9
 * Clears a box of the text screen, r5 rows of r4 columns. */
    .global unused_clear_text_box
unused_clear_text_box:
    mov.l r12, @-r15
    mov #0x0, r7
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.w .L_wpool_06006CE8, r10
    bra .L_06006CD8
    mov r7, r12
.L_06006CBE:
    mov r6, r11
    extu.w r4, r0
    cmp/pl r0
    bf/s .L_06006CD4
    mov r7, r1
.L_06006CC8:
    mov.w r7, @r11
    add #0x1, r1
    extu.w r1, r2
    cmp/ge r0, r2
    bf/s .L_06006CC8
    add #0x2, r11
.L_06006CD4:
    add r10, r6
    add #0x1, r12
.L_06006CD8:
    extu.w r12, r2
    extu.w r5, r3
    cmp/ge r3, r2
    bf .L_06006CBE
    mov.l @r15+, r10
    mov.l @r15+, r11
    rts
    mov.l @r15+, r12
.L_wpool_06006CE8:
    .2byte 0x0080
