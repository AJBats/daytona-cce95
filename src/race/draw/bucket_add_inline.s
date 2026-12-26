/* bucket_add_inline: ours, not in CCE
 * A macro: bucket_add's steps, for the routine itself and for draw_model_clipped's own loop. In: r4 = the depth, r0 =
 * the polygon's first command's slot, r14 = the render context. \last: how many slots after the first its last command
 * is: a register, or nothing for a polygon of one command. Out: r0 = the last command's slot. Uses r1 to r4.
 * The first command in a bucket also leaves the note that linking goes by (bucket_scan.s). */
    .macro bucket_add_inline last
    mov.l @(32, r14), r2
    shlr8 r4
    mov #-0x8, r1
    shlr2 r4
    and r1, r4
    add r4, r2
    mov.w @r2, r1
    extu.w r0, r3
    tst r1, r1
    bt/s .Lbucket_empty\@
    mov.w @(2, r2), r0
    mov.l .L_pool_bucket_commands\@, r1
    shll2 r0
    shll r0
    add r0, r1
    mov r3, r0
    bra .Lbucket_tail\@
    mov.w r0, @(2, r1)
    .balign 4
.L_pool_bucket_commands\@:
    .4byte COMMANDS
.Lbucket_empty\@:
    mov.l @(36, r14), r0  /* BUCKET_NOTES */
    shlr2 r4  /* the bucket's place / 8: a note a depth */
    shlr r4
    mov #1, r1
    mov.b r1, @(r0, r4)
    mov r3, r0
    mov.w r0, @r2
.Lbucket_tail\@:
    .ifnb \last
    add \last, r0
    .endif
    mov.w r0, @(2, r2)
    .endm
