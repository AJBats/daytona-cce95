/* fade_step: CCE's 0602E010-0602E0A9
 * Moves the whole screen's colour offset 3 a call: up to 0 (fade in) or down to -FFh (fade out). */
    .global fade_step
fade_step:
    mov.l r14, @-r15
    mov #0x3, r3
    mov.l .L_write_fade_0602E10C, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r13
    mov.l .L_fade_level_0602E108, r14
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_DAT_06040008_0602E100, r12
    mov.w r3, @r12
    mov.l .L_fade_state_0602E104, r10
    mov.w .L_wpool_0602E0FE, r11
    mov.b @r10, r0
    cmp/eq #0x0, r0
    bt/s .L_0602E09C
    mov.w @r14, r5
    cmp/eq #0x1, r0
    bt .L_0602E040
    cmp/eq #0x3, r0
    bt .L_0602E06E
    bra .L_0602E09C
    nop
.L_0602E040:
    cmp/eq r11, r5
    bf .L_0602E04A
    mov.l .L_pool_0602E110, r2
    jsr @r2
    nop
.L_0602E04A:
    mov.w @r12, r3
    mov.w @r14, r2
    add r3, r2
    mov.w r2, @r14
    mov.w @r14, r1
    cmp/pz r1
    bf .L_0602E09C
    mov.w r13, @r14
    mov.b r13, @r10
    mov.l .L_write_fade_0602E10C, r4
    lds.l @r15+, pr
    mov.l .L_pool_0602E114, r2
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602E06E:
    tst r5, r5
    bf .L_0602E078
    mov.l .L_pool_0602E110, r3
    jsr @r3
    nop
.L_0602E078:
    mov.w @r12, r3
    mov.w @r14, r2
    sub r3, r2
    mov.w r2, @r14
    mov.w @r14, r1
    cmp/gt r11, r1
    bt .L_0602E09C
    mov.w r11, @r14
    mov.b r13, @r10
    mov.l .L_write_fade_0602E10C, r4
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l .L_pool_0602E114, r2
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602E09C:
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
