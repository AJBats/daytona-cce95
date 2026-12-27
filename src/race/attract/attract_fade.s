/* attract_fade: ours, not in CCE
 * The attract's opening, which waits for its song and cuts to the picture, and the demo's clock, a
 * VBlank task. */

    .balign 4
    /* == Ultimate: attract == */
attract_attract_fade:
    mov.l .L_pool_attract_attract_at, r3
    mov.b @r3, r0
    tst r0, r0
    bt attract_to_fade
    mov.b @(8, r3), r0  /* the music track asked for (06013364) */
    cmp/eq #32, r0
    bf attract_to_fade  /* the trademark notice, before the song is asked for */
    mov.l .L_pool_attract_state_at, r1
    mov.b @r1, r0
    cmp/eq #1, r0
    bf attract_to_fade
    mov.l .L_pool_attract_offsets_at, r2
    mov.w @r2, r3  /* current */
    mov.w @(12, r2), r0  /* target */
    cmp/ge r0, r3
    bt attract_to_fade  /* not fading in (a fade out, or none) */
    mova .L_pool_attract_count, r0
    mov.b @r0, r0
    mov #6, r2  /* ticks in the dark before the cut, however soon the song plays: */
    cmp/hs r2, r0  /* the first picture is then drawn whole, and on screen under the dark */
    bf attract_wait
    mov.l .L_pool_attract_cd_at, r3
    mov.w @r3, r0  /* CR1: status in the high byte */
    shlr8 r0
    and #15, r0
    cmp/eq #3, r0
    bf attract_wait
    mov.w @(8, r3), r0  /* CR3 */
    tst #255, r0
    bf attract_show
attract_wait:
    mova .L_pool_attract_count, r0
    mov.b @r0, r3
    add #1, r3
    mov #120, r2
    cmp/hs r2, r3
    bt attract_show
    rts
    mov.b r3, @r0
attract_show:
    mov.l .L_pool_attract_tvstat_at, r2
attract_vblank:
    mov.w @r2, r0
    tst #8, r0  /* VBLANK */
    bt attract_vblank
    mov #2, r0
    bra attract_to_fade
    mov.b r0, @r1  /* state 2: the engine sets the offsets to their */
    /* targets at once, writes VDP2, and goes idle */
attract_to_fade:
    mova .L_pool_attract_count, r0
    mov #0, r1
    mov.b r1, @r0  /* the next attract waits afresh */
    mov.l .L_pool_attract_fade_at, r0
    jmp @r0
    nop
    .balign 4
.L_pool_attract_attract_at:
    .4byte IS_ATTRACT  /* the attract's demo, 1-5; +8 the music track */
.L_pool_attract_state_at:
    .4byte FADE_STATE
.L_pool_attract_offsets_at:
    .4byte FADE_OFFSETS
.L_pool_attract_cd_at:
    .4byte CD_CR1
.L_pool_attract_tvstat_at:
    .4byte VDP2_TVSTAT
.L_pool_attract_fade_at:
    .4byte fade_step
    .balign 4
.L_pool_attract_count:
    .4byte 0x00000000
    /* == Ultimate: attract == */
    /* The demo's clock. CCE's race loop runs at 30 Hz only while a tick's work */
    /* fits in two frames; on a Saturn the busier shots take three, and a clock */
    /* counting ticks ran behind the song. So from the cut src/attract.c points */
    /* the VBlank-IN vector here: count the frame, then the handler it replaced */
    /* (title_start chains its own in front; title_leave, in the race's */
    /* teardown, gives the vector back, title). src/attract.c reads */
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
    .balign 4
.L_pool_attract_vbl_count:
    .4byte 0x00000000  /* 0603C984 */
.L_pool_attract_vbl_saved:
    .4byte 0x00000000  /* 0603C988 */
    .balign 4
