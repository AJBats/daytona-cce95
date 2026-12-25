/* FUN_0602E9AA: CCE's 0602E9AA-0602EA07
 * Nothing in the program leads here. */
    .global FUN_0602E9AA
FUN_0602E9AA:
    mov.w .L_wpool_0602E9B8, r6
    mov.w .L_wpool_0602E9B6, r5
    mov.l .L_course_picture_colours_0602EA00, r3
    mov.l .L_load_colours_0602EA04, r2
    jmp @r2
    mov.l @r3, r4
.L_wpool_0602E9B6:
    .2byte 0x0200
.L_wpool_0602E9B8:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_pool_0602E9BC:
    .4byte SELECT_DESERT_CHARS
.L_pool_0602E9C0:
    .4byte SELECT_DESERT_MAP
.L_pool_0602E9C4:
    .4byte SELECT_DESERT_SIZE
.L_pool_0602E9C8:
    .4byte SELECT
.L_pool_0602E9CC:
    .4byte SELECT_SEA_SIDE_MAP
.L_pool_0602E9D0:
    .4byte SELECT_SEA_SIDE_SIZE
.L_pool_0602E9D4:
    .4byte CHARS_PICTURE
.L_copy_bytes_0602E9D8:
    .4byte copy_bytes
.L_course_picture_size_0602E9DC:
    .4byte course_picture_size
.L_course_picture_data_0602E9E0:
    .4byte course_picture_data
.L_course_picture_rows_0602E9E4:
    .4byte course_picture_rows
.L_course_picture_x_0602E9E8:
    .4byte course_picture_x
.L_course_picture_columns_0602E9EC:
    .4byte course_picture_columns
.L_course_picture_y_0602E9F0:
    .4byte course_picture_y
.L_pool_0602E9F4:
    .4byte MAP_NBG1
.L_course_picture_map_0602E9F8:
    .4byte course_picture_map
.L_put_box_256_0602E9FC:
    .4byte put_box_256
.L_course_picture_colours_0602EA00:
    .4byte course_picture_colours
.L_load_colours_0602EA04:
    .4byte load_colours
