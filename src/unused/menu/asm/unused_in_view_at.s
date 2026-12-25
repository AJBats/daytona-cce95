/* unused_in_view_at: CCE's 0603A470-0603A4E3
 * The same code as the backup program's unused_in_view_at.
 * Nothing in the program leads here. */
    .global unused_in_view_at
unused_in_view_at:
    mov.l @(44, r4), r0
    mov #-0x1, r3
    cmp/pl r0
    bf/s .L_0603A4D0
    shll8 r3
    mov.l .L_pool_0603A4D4, r1
    mov.l r0, @(0, r3)
    cmp/gt r0, r1
    bf .L_0603A4D0
    mov.l .L_DAT_0605788C_0603A4E0, r1
    mov.w @r1, r1
    mov #0x0, r0
    mov.l r1, @(16, r3)
    mov.l r0, @(20, r3)
    mov.l @(12, r4), r1
    shlr r5
    mov.l @(28, r4), r2
    add r6, r1
    add r7, r2
    mov.l .L_DAT_06057800_0603A4DC, r7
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
    bf .L_0603A4D0
    neg r6, r6
    add r5, r1
    add r5, r1
    cmp/ge r6, r1
    bf .L_0603A4D0
    sub r5, r2
    cmp/ge r2, r7
    bf .L_0603A4D0
    neg r7, r7
    add r5, r2
    add r5, r2
    rts
    cmp/ge r7, r2
    nop
.L_0603A4D0:
    rts
    nop
    .balign 4
.L_pool_0603A4D4:
    .4byte 0x012C0000
.L_DAT_06057880_0603A4D8:
    .4byte DAT_06057880
.L_DAT_06057800_0603A4DC:
    .4byte DAT_06057800
.L_DAT_0605788C_0603A4E0:
    .4byte DAT_0605788C
