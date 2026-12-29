    /* == Ultimate: course_song == */
/* clear_course_song: takes the L arrow off the text layer. The car select clears the layer from column
 * 2E on; the arrow starts a column before that. */
    .global clear_course_song
clear_course_song:
    sts.l pr, @-r15
    mov #0x10, r3
    mov.l .L_map_nbg2_clear, r1
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov #0x2D, r4
    mov #0x32, r5
    mov #0x2F, r6
    mov.l .L_clear_box_clear, r2
    jsr @r2
    mov #0x34, r7
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_map_nbg2_clear:
    .4byte MAP_NBG2
.L_clear_box_clear:
    .4byte clear_box
