/* FUN_060345D6: CCE's 060345D6-06034643
 * Nothing in the program leads here. */
    .global FUN_060345D6
FUN_060345D6:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_load_records_060346DC, r3
    jsr @r3
    nop
    mov.l .L_DAT_0603FD24_060346E0, r2
    mov.l .L_pool_060346E4, r3
    mov.l @r2, r1
    mov.l r1, @r3
    mov.l @(4, r2), r1
    mov.l r1, @(4, r3)
    mov.l @(8, r2), r1
    mov.l r1, @(8, r3)
    mov.l .L_DAT_0603FD30_060346E8, r0
    mov.l .L_pool_060346EC, r1
    mov.l @r0, r3
    mov.l r3, @r1
    mov.l @(4, r0), r3
    mov.l r3, @(4, r1)
    mov.l @(8, r0), r3
    mov.l r3, @(8, r1)
    mov.l @(12, r0), r3
    mov.l r3, @(12, r1)
    mov.l @(16, r0), r3
    mov.l r3, @(16, r1)
    mov.l @(20, r0), r3
    mov.l .L_clock_seconds_unused_060346F0, r14
    mov.l .L_rank_last_race_060346F4, r2
    jsr @r2
    mov.l r3, @(20, r1)
    mov #0x50, r3
    mov.l .L_pool_060346F8, r7
    mov #0x10, r6
    mov.l .L_draw_two_digits_060346FC, r2
    mov #0x3, r5
    mov.l r0, @r14
    mov.l r3, @-r15
    jsr @r2
    mov.l @r14, r4
    mov.l .L_pool_060346F8, r7
    mov #0x14, r6
    mov.l .L_draw_two_digits_spaced_06034700, r2
    mov #0x50, r3
    mov.l r3, @-r15
    mov #0x3, r5
    mov.l @r14, r0
    mov #0x1, r4
    rotl r0
    subc r0, r0
    jsr @r2
    and r0, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
