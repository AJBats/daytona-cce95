/* course_picture_fade_step: CCE's 06034BB8-06034C3B
 * Moves NBG1's blend ratio (CCRNA, high byte) 3 a call; the course picture fades by it. */
    .global course_picture_fade_step
course_picture_fade_step:
    mov.l .L_DAT_06053982_06034C00, r6
    mov #0x0, r5
    mov.l .L_DAT_06053984_06034C04, r4
    mov.w @r4, r7
    mov.l .L_DAT_06053994_06034C08, r2
    shll8 r7
    mov.b @r6, r0
    mov.w @r2, r3
    cmp/eq #0x0, r0
    bt/s .L_06034C38
    or r3, r7
    cmp/eq #0x1, r0
    bt .L_06034C0C
    cmp/eq #0x2, r0
    bt .L_06034C22
    bra .L_06034C38
    nop
.L_wpool_06034BDA:
    .2byte 0xFF01
    .balign 4
.L_DAT_06053980_06034BDC:
    .4byte DAT_06053980
.L_fade_state_06034BE0:
    .4byte fade_state
.L_fade_level_06034BE4:
    .4byte fade_level
.L_write_fade_06034BE8:
    .4byte write_fade
.L_pool_06034BEC:
    .4byte main_add_vblank_routine
.L_pool_06034BF0:
    .4byte main_remove_vblank_routine
.L_pool_06034BF4:
    .4byte 0x25F80114
.L_pool_06034BF8:
    .4byte 0x25F80116
.L_pool_06034BFC:
    .4byte 0x25F80118
.L_DAT_06053982_06034C00:
    .4byte DAT_06053982
.L_DAT_06053984_06034C04:
    .4byte DAT_06053984
.L_DAT_06053994_06034C08:
    .4byte DAT_06053994
.L_06034C0C:
    mov.l .L_pool_06034D50, r3
    mov.w r7, @r3
    mov.w @r4, r2
    add #-0x3, r2
    mov.w r2, @r4
    mov.w @r4, r1
    cmp/pl r1
    bt .L_06034C38
    mov.w r5, @r4
    bra .L_06034C38
    mov.b r5, @r6
.L_06034C22:
    mov.l .L_pool_06034D50, r1
    mov.w r7, @r1
    mov #0x1F, r7
    mov.w @r4, r3
    add #0x3, r3
    mov.w r3, @r4
    mov.w @r4, r0
    cmp/ge r7, r0
    bf .L_06034C38
    mov.w r7, @r4
    mov.b r5, @r6
.L_06034C38:
    rts
    nop
