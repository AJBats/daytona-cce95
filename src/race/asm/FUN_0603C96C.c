/* FUN_0603C96C  0x0603C96C-0x0603C993  (generated naked asm shim) */
int FUN_0603C96C(void) asm {
    .L_pool_attract_count:
        .4byte 0x00000000
        /* == Ultimate: attract == */
        /* The demo's clock. CCE's race loop runs at 30 Hz only while a tick's work */
        /* fits in two frames; on a Saturn the busier shots take three, and a clock */
        /* counting ticks ran behind the song. So from the cut src/attract.c points */
        /* the VBlank-IN vector here: count the frame, then the handler it replaced */
        /* (title_start chains its own in front; title_leave, in the race's */
        /* teardown, gives the vector back, patches/title.s). src/attract.c reads */
        /* the count and the saved handler at these addresses. */
    attract_demo_vbl:
        mov.l r0, @-r15
        mov.l r1, @-r15
        mova .L_pool_attract_vbl_count, r0
        mov.l @r0, r1
        add #1, r1
        mov.l r1, @r0
        mov.l @(4, r0), r0
        mov.l @r15+, r1
        jmp @r0
        mov.l @r15+, r0
    .L_pool_attract_vbl_count:
        .4byte 0x00000000  /* 0603C984 */
    .L_pool_attract_vbl_saved:
        .4byte 0x00000000  /* 0603C988 */
        mov.l @r15+, r14
    .L_wpool_0603C98E:
        .2byte 0xFFFF
    .L_pool_0603C990:
        .4byte FUN_06048180
}
