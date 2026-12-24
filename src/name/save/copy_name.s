/* copy_name: CCE's 0603A928-0603A943
 * Copies the string r5 to r4 by the kernel. */
    .global copy_name
copy_name:
    sts.l pr, @-r15
    mov r5, r1
    mov.l .L_pool_0603A938, r3
    jsr @r3
    mov r4, r0
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_0603A938:
    .4byte main_copy_text
    /* How far the ring turns a tick. */
    .global ring_speed
ring_speed:
    .2byte 0x0100
    /* How many sections each course has, a byte each: 2, 3, 4, 3, 3, as in the race's own table. */
    .global course_sections
course_sections:
    .byte 0x02, 0x03, 0x04, 0x03, 0x03, 0x00
