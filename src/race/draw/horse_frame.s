/* horse_frame: CCE's 06040A64-06040A7D
 * r0 = which of six poses, by CAR_DISTANCE. */
    .global horse_frame
horse_frame:
    mov.l @(44, gbr), r0
    shll2 r0
    shll r0
    mov r0, r1
    shll r0
    add r1, r0
    extu.w r0, r0
    shll r0
    mov r0, r1
    shll r0
    add r1, r0
    rts
    shlr16 r0
