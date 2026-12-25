/* letter_in_front: CCE's 06029662-060296E3
 * 1 when one of the ring's 29 letters stands right in front (ring_angle is within half a step of
 * its place). */
    .global letter_in_front
letter_in_front:
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x0, r12
    mov.l .L_ring_stops_060296D8, r5
    mov.l r10, @-r15
    mov.l .L_ring_speed_060296DC, r10
    mov r5, r4
    mov.l .L_ring_angle_060296E0, r11
    mov r5, r6
    add #0x3A, r6
    cmp/hs r6, r4
    bt/s .L_060296A2
    mov #0x1, r5
.L_0602967C:
    mov.w @r4, r7
    mov #0x0, r3
    mov.w @r11, r1
    mov r7, r2
    mov.w @r10, r0
    cmp/gt r0, r3
    addc r3, r0
    shar r0
    add r0, r2
    cmp/ge r1, r2
    bf .L_0602969C
    mov r7, r2
    sub r0, r2
    cmp/ge r1, r2
    bt .L_0602969C
    mov r5, r12
.L_0602969C:
    add #0x2, r4
    cmp/hs r6, r4
    bf .L_0602967C
.L_060296A2:
    mov r12, r0
    mov.l @r15+, r10
    mov.l @r15+, r11
    rts
    mov.l @r15+, r12
.L_wpool_060296AC:
    .2byte 0x00FE
    .2byte 0xFFFF
    .balign 4
.L_pool_060296B0:
    .4byte SHARED_TOP_LAP
.L_pool_060296B4:
    .4byte MAP_NBG2
.L_pool_060296B8:
    .4byte SHARED_NEW_LAP_IS
.L_draw_time_060296BC:
    .4byte draw_time
.L_pool_060296C0:
    .4byte CHARS_TEXT
.L_pool_060296C4:
    .4byte NAMED_FASTEST_LAP_MAP
.L_draw_picture_060296C8:
    .4byte draw_picture
.L_pool_060296CC:
    .4byte NAMED_COURSE_RECORD_MAP
.L_pool_060296D0:
    .4byte SHARED_TOP_RECORDS
.L_pool_060296D4:
    .4byte SHARED_NEW_PLACE
.L_ring_stops_060296D8:
    .4byte ring_stops
.L_ring_speed_060296DC:
    .4byte ring_speed
.L_ring_angle_060296E0:
    .4byte ring_angle
