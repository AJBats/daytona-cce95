/* unused_in_view_at: CCE's 0602CAEC-0602CB63
 * in_view for a place r6, r7 across and down from the matrix's position, up to 300 away. */
    .global unused_in_view_at
unused_in_view_at:
    mov.l @(44, r4), r0
    mov #-0x1, r3
    cmp/pl r0
    bf/s .L_0602CB4C
    shll8 r3
    mov.l .L_pool_0602CB5C, r1
    mov.l r0, @(0, r3)
    cmp/gt r0, r1
    bf .L_0602CB4C
    mov.l .L_DAT_0605788C_0602CB60, r1
    mov.w @r1, r1
    mov #0x0, r0
    mov.l r1, @(16, r3)
    mov.l r0, @(20, r3)
    mov.l @(12, r4), r1
    shlr r5
    mov.l @(28, r4), r2
    add r6, r1
    add r7, r2
    mov.l .L_DAT_06057800_0602CB58, r7
    mov.l @(24, r7), r6
    exts.w r6, r7
    swap.w r6, r6
    exts.w r6, r6
    mov.l @(28, r3), r3
    dmuls.l r3, r1
    sts mach, r1
    dmuls.l r3, r2
    sts mach, r2
    dmuls.l r3, r5
    sts mach, r5
    sub r5, r1
    cmp/ge r1, r6
    bf .L_0602CB4C
    neg r6, r6
    add r5, r1
    add r5, r1
    cmp/ge r6, r1
    bf .L_0602CB4C
    sub r5, r2
    cmp/ge r2, r7
    bf .L_0602CB4C
    neg r7, r7
    add r5, r2
    add r5, r2
    rts
    cmp/ge r7, r2
    nop
.L_0602CB4C:
    rts
    nop
    .balign 4
.L_pool_0602CB50:
    .4byte 0x01000000
.L_DAT_06057880_0602CB54:
    .4byte DAT_06057880
.L_DAT_06057800_0602CB58:
    .4byte DAT_06057800
.L_pool_0602CB5C:
    .4byte 0x012C0000
.L_DAT_0605788C_0602CB60:
    .4byte DAT_0605788C
