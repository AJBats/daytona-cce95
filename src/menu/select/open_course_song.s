    /* == Ultimate: course_song == */
/* open_course_song: the song on the course select, as the page opens: nothing heard or changed yet,
 * the course's song drawn. */
    .global open_course_song
open_course_song:
    mov.l .L_course_song_wait_open, r2
    mov #0x0, r0
    mov.b r0, @r2
    mov.b r0, @(1, r2)
    mov.b r0, @(2, r2)
    mov.l .L_shared_course_open, r1
    mov.b @r1, r0
    bra draw_course_song
    mov.b r0, @(3, r2)
    .balign 4
.L_course_song_wait_open:
    .4byte course_song_wait
.L_shared_course_open:
    .4byte SHARED_COURSE
