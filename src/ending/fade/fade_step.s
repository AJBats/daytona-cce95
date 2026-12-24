/* fade_step: CCE's 06028320-060283B9
 * A step of the fade, 4 at a time: up to 0 (fade in) or down to -FFh (fade out). When it gets there
 * it stops. */
    .global fade_step
fade_step:
    mov.l r14, @-r15
    mov #0x4, r3
    mov.l .L_write_fade_06028424, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r13
    mov.l .L_fade_level_06028420, r14
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_fade_speed_06028418, r12
    mov.w r3, @r12
    mov.l .L_fade_state_0602841C, r10
    mov.w .L_wpool_06028416, r11
    mov.b @r10, r0
    cmp/eq #0x0, r0
    bt/s .L_060283AC
    mov.w @r14, r5
    cmp/eq #0x1, r0
    bt .L_06028350
    cmp/eq #0x3, r0
    bt .L_0602837E
    bra .L_060283AC
    nop
.L_06028350:
    cmp/eq r11, r5
    bf .L_0602835A
    mov.l .L_pool_06028428, r2
    jsr @r2
    nop
.L_0602835A:
    mov.w @r12, r3
    mov.w @r14, r2
    add r3, r2
    mov.w r2, @r14
    mov.w @r14, r1
    cmp/pz r1
    bf .L_060283AC
    mov.w r13, @r14
    mov.b r13, @r10
    mov.l .L_write_fade_06028424, r4
    lds.l @r15+, pr
    mov.l .L_pool_0602842C, r2
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602837E:
    tst r5, r5
    bf .L_06028388
    mov.l .L_pool_06028428, r3
    jsr @r3
    nop
.L_06028388:
    mov.w @r12, r3
    mov.w @r14, r2
    sub r3, r2
    mov.w r2, @r14
    mov.w @r14, r1
    cmp/gt r11, r1
    bt .L_060283AC
    mov.w r11, @r14
    mov.b r13, @r10
    mov.l .L_write_fade_06028424, r4
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l .L_pool_0602842C, r2
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_060283AC:
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
