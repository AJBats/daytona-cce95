/* ai_off_ground_push: CCE's 0603F10E-0603F131
 * If there is no ground under a computer's car (T set), moves it half a unit back toward the
 * path. */
    .global ai_off_ground_push
ai_off_ground_push:
    tst r0, r0
    bt .L_0603F116
    rts
    nop
.L_0603F116:
    sts.l pr, @-r15
    mov.l @(76, gbr), r0
    mov.l .L_pool_0603F470, r7
    cmp/pz r0
    bf .L_0603F122
    neg r7, r7
.L_0603F122:
    add r7, r0
    mov.l @(12, r14), r5
    mov.l r0, @(76, gbr)
    bsr ai_place_in_lane
    extu.w r5, r5
    lds.l @r15+, pr
    rts
    sett
