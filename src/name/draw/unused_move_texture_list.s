/* unused_move_texture_list: CCE's 06036334-06036379
 * Changes a list of texture records to where their pictures and colour tables have been put: r5 and
 * r6. */
    .global unused_move_texture_list
unused_move_texture_list:
    mov.w @r4, r7
    shlr2 r5
    shlr r5
    shlr2 r6
    shlr r6
    mov.w @(4, r4), r0
    mov r0, r1
    mov r5, r0
    mov.w r0, @(4, r4)
    sub r1, r5
    mov.w @(6, r4), r0
    mov r0, r1
    mov r6, r0
    mov.w r0, @(6, r4)
    sub r1, r6
    mov.w @(0, r4), r0
    mov r0, r7
    mov r4, r1
    add #0x8, r1
.L_0603635A:
    mov.w @(4, r1), r0
    add r5, r0
    mov.w r0, @(4, r1)
    mov.w @(0, r1), r0
    and #0x38, r0
    cmp/eq #0x8, r0
    bf/s .L_0603636E
    mov.w @(2, r1), r0
    add r6, r0
    mov.w r0, @(2, r1)
.L_0603636E:
    dt r7
    bf/s .L_0603635A
    add #0x8, r1
    rts
    nop
    /* Sine and cosine in turn, a word each. */
    .global sine_table
sine_table:
    .2byte 0x0000
