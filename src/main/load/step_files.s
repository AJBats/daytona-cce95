/* step_files: CCE's 06005A62-06005B1F
 * A step of the files being loaded in the background; closes the queue's files when all are in. The
 * main loop calls it every frame. */
    .global step_files
step_files:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_load_file_now_06005BF8, r4
    mov.l .L_gfs_step_06005BFC, r3
    jsr @r3
    nop
    tst r0, r0
    mov.l .L_load_result_06005BF0, r2
    bf/s .L_06005B0A
    mov.l r0, @r2
    mov #0x0, r11
    mov.l .L_queue_states_06005BCC, r4
    mov #0x0, r12
    mov.l .L_gfs_close_06005C00, r9
    mov r11, r10
    mov.l .L_queue_files_06005BD0, r8
    mov r4, r14
    add r8, r12
    mov r4, r13
.L_06005A94:
    mov.b @r13, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_06005AA2
    jsr @r9
    mov.l @r12, r4
    mov.b r11, @r14
.L_06005AA2:
    add #0x1, r10
    add #0x1, r14
    add #0x1, r13
    mov.b @r13, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf/s .L_06005AB8
    add #0x4, r12
    jsr @r9
    mov.l @r12, r4
    mov.b r11, @r14
.L_06005AB8:
    add #0x1, r10
    add #0x1, r14
    add #0x1, r13
    mov.b @r13, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf/s .L_06005ACE
    add #0x4, r12
    jsr @r9
    mov.l @r12, r4
    mov.b r11, @r14
.L_06005ACE:
    add #0x1, r10
    add #0x1, r14
    add #0x1, r13
    mov.b @r13, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf/s .L_06005AE4
    add #0x4, r12
    jsr @r9
    mov.l @r12, r4
    mov.b r11, @r14
.L_06005AE4:
    add #0x1, r10
    add #0x1, r14
    add #0x4, r12
    extu.w r10, r2
    mov #0x8, r3
    cmp/ge r3, r2
    bf/s .L_06005A94
    add #0x1, r13
    mov.l .L_queue_next_06005BC8, r4
    mov.w r11, @r4
.L_06005AF8:
    mov.w @r4, r0
    add #0x1, r0
    mov.w r0, @r4
    add #-0x1, r0
    extu.w r0, r0
    shll2 r0
    mov.l @(r0, r8), r3
    tst r3, r3
    bf .L_06005AF8
.L_06005B0A:
    mov.l .L_load_result_06005BF0, r2
    lds.l @r15+, pr
    mov.l @r2, r0
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
