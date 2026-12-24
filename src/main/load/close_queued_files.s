/* close_queued_files: CCE's 06005FC8-06006057
 * Closes the files in the queue that haven't started. */
    .global close_queued_files
close_queued_files:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x0, r11
    mov.l .L_queue_files_060060D8, r14
    mov r11, r10
    mov.l .L_queue_states_060060DC, r4
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov r4, r12
    mov.l .L_gfs_close_060060E0, r9
    mov r4, r13
    sts.l pr, @-r15
    mov #0x8, r8
.L_06005FE8:
    mov.b @r13, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf .L_06005FF6
    mov.b r11, @r12
    jsr @r9
    mov.l @r14, r4
.L_06005FF6:
    add #0x1, r10
    add #0x4, r14
    add #0x1, r13
    mov.b @r13, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf/s .L_0600600C
    add #0x1, r12
    mov.b r11, @r12
    jsr @r9
    mov.l @r14, r4
.L_0600600C:
    add #0x1, r10
    add #0x4, r14
    add #0x1, r13
    mov.b @r13, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf/s .L_06006022
    add #0x1, r12
    mov.b r11, @r12
    jsr @r9
    mov.l @r14, r4
.L_06006022:
    add #0x1, r10
    add #0x4, r14
    add #0x1, r13
    mov.b @r13, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf/s .L_06006038
    add #0x1, r12
    mov.b r11, @r12
    jsr @r9
    mov.l @r14, r4
.L_06006038:
    add #0x1, r10
    add #0x4, r14
    add #0x1, r12
    extu.b r10, r2
    cmp/ge r8, r2
    bf/s .L_06005FE8
    add #0x1, r13
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
