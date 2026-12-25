/* course_first_level: CCE's 0603DA78-0603DAEB
 * r0 = the ground map a course's cars start on. */
    .global course_first_level
course_first_level:
    mov.l .L_COURSE_0603DAAC, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt .L_0603DAE0
    cmp/eq #0x1, r0
    bt .L_0603DAE0
    cmp/eq #0x2, r0
    bt .L_0603DAE0
    cmp/eq #0x3, r0
    bt .L_0603DAE0
    cmp/eq #0x4, r0
    bt .L_0603DAE6
    bra .L_0603DAE8
    nop
.L_wpool_0603DA96:
    .2byte 0x0080
.L_wpool_0603DA98:
    .2byte 0x0088
.L_wpool_0603DA9A:
    .2byte 0x00A8
.L_wpool_0603DA9C:
    .2byte 0x0094
.L_wpool_0603DA9E:
    .2byte 0x0082
.L_wpool_0603DAA0:
    .2byte 0x0100
.L_wpool_0603DAA2:
    .2byte 0xFFFF
    .balign 4
.L_pool_0603DAA4:
    .4byte 0x060FD400
.L_pool_0603DAA8:
    .4byte AI_PATH_1
.L_COURSE_0603DAAC:
    .4byte COURSE
.L_pool_0603DAB0:
    .4byte DAT_06050160
.L_pool_0603DAB4:
    .4byte main_divide_long
.L_pool_0603DAB8:
    .4byte AI_POINT_SECTORS
.L_divide_long_0603DABC:
    .4byte divide_long
.L_long_to_double_0603DAC0:
    .4byte long_to_double
.L_pool_0603DAC4:
    .4byte 0x40F00000
.L_double_multiply_0603DAC8:
    .4byte double_multiply
.L_double_to_long_0603DACC:
    .4byte double_to_long
.L_pool_0603DAD0:
    .4byte 0x00010000
.L_pool_0603DAD4:
    .4byte 0x00C90000
.L_AI_CAR_COUNT_0603DAD8:
    .4byte AI_CAR_COUNT
.L_pool_0603DADC:
    .4byte AI_CARS_FIRST
.L_0603DAE0:
    mov.l .L_pool_0603DC4C, r4
    bra .L_0603DAE8
    nop
.L_0603DAE6:
    mov.l .L_pool_0603DC50, r4
.L_0603DAE8:
    rts
    mov r4, r0
