/* FUN_0602E8E4: CCE's 0602E8E4-0602E8F3
 * Nothing in the program leads here. */
    .global FUN_0602E8E4
FUN_0602E8E4:
    mov.l .L_course_picture_size_0602E9DC, r3
    mov.w @r3, r6
    mov.l .L_pool_0602E9D4, r5
    extu.w r6, r6
    mov.l .L_course_picture_data_0602E9E0, r2
    mov.l .L_copy_bytes_0602E9D8, r1
    jmp @r1
    mov.l @r2, r4
