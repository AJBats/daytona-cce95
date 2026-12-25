/* play_sound_test: CCE's 0603256C-060325D3
 * Plays entry r4 of the sound test: music, or a sound from 23h on. */
    .global play_sound_test
play_sound_test:
    mov.l r14, @-r15
    mov r4, r14
    mov.l .L_pool_06032618, r3
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    jsr @r3
    mov #0x1, r4
    mov.l .L_sound_test_loaded_0603261C, r3
    mov.b @r3, r0
    cmp/eq #0x2, r0
    bf .L_06032590
    mov.l .L_pool_06032620, r1
    jsr @r1
    mov #0x0, r4
    mov #0x0, r3
    mov.l .L_sound_test_loaded_0603261C, r2
    mov.b r3, @r2
.L_06032590:
    mov.l .L_sound_test_bank_06032624, r12
    mov.l .L_sound_test_sound_06032628, r13
    mov.b @r12, r5
    mov.b @r13, r6
    mov.l .L_pool_0603262C, r3
    jsr @r3
    mov #0x0, r4
    exts.b r14, r2
    mov #0x23, r3
    cmp/ge r3, r2
    bt .L_060325B6
    mov r14, r6
    mov.l .L_pool_06032630, r1
    mov #0x0, r5
    jsr @r1
    mov r5, r4
    mov.b r14, @r13
    bra .L_060325C8
    mov #0x0, r3
.L_060325B6:
    mov #0x1, r5
    mov.l .L_pool_06032630, r1
    mov.w .L_wpool_060325F6, r6
    add r14, r6
    jsr @r1
    mov #0x0, r4
    add #-0x23, r14
    mov.b r14, @r13
    mov #0x1, r3
.L_060325C8:
    mov.b r3, @r12
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
