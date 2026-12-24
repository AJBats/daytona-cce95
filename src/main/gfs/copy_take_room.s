/* copy_take_room: CCE's 0600D706-0600D743
 * Takes room for it at the file's address. */
    .global copy_take_room
copy_take_room:
    mov #0x1, r3
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l @(44, r14), r2
    cmp/gt r3, r2
    bf .L_0600D71C
    mov.l @(12, r14), r5
    bra .L_0600D736
    mov.l @(8, r5), r5
.L_0600D71C:
    mov.l @(12, r14), r13
    mov.l @(32, r14), r2
    mov.l @(8, r13), r13
    sub r2, r13
    bsr copy_room_left
    mov r14, r4
    cmp/ge r0, r13
    bt .L_0600D730
    bra .L_0600D736
    mov r13, r5
.L_0600D730:
    bsr copy_room_left
    mov r14, r4
    mov r0, r5
.L_0600D736:
    bsr copy_make_room
    mov r14, r4
    mov.l r0, @(16, r14)
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
