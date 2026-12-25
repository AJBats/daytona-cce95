/* section_sign_step: CCE's 0602E3F4-0602E537
 * Blinks the sign and the time shown after a section's end for some ticks. */
    .global section_sign_step
section_sign_step:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_PAUSED_0602E4D8, r3
    mov.b @r3, r0
    tst r0, r0
    bf .L_0602E4D0
    mov.l .L_pool_0602E4DC, r5
    mov.b @r5, r0
    tst r0, r0
    bt .L_0602E4D0
    mov.l .L_pool_0602E4E0, r6
    mov.b @r6, r3
    mov.l .L_pool_0602E4E4, r4
    add #-0x1, r3
    mov.b r3, @r6
    mov.b @r6, r2
    cmp/pz r2
    bt .L_0602E422
    mov #0x2, r2
    mov.b r2, @r6
    mov.b @r4, r0
    xor #0x1, r0
    mov.b r0, @r4
.L_0602E422:
    mov.b @r5, r3
    add #-0x1, r3
    mov.b r3, @r5
    mov.b @r5, r2
    tst r2, r2
    bf .L_0602E436
    mov #0x0, r5
    mov.l .L_pool_0602E4E8, r3
    mov.b r5, @r4
    mov.b r5, @r3
.L_0602E436:
    mov.b @r4, r0
    tst r0, r0
    bt .L_0602E4C2
    mov.l .L_pool_0602E4EC, r5
    mov #0x2, r7
    mov.l .L_pool_0602E4F0, r4
    mov.l .L_put_tiles_0602E4F4, r3
    jsr @r3
    mov #0x11, r6
    mov.l .L_PLAYER_RECORD_0602E4F8, r3
    mov.l @r3, r2
    mov.b @(1, r2), r0
    tst r0, r0
    bf .L_0602E4D0
    mov.l .L_pool_0602E4E8, r1
    mov.b @r1, r2
    tst r2, r2
    bt/s .L_0602E462
    mov #0x1, r7
    mov.l .L_pool_0602E4FC, r4
    bra .L_0602E464
    nop
.L_0602E462:
    mov.l .L_pool_0602E500, r4
.L_0602E464:
    mov.l .L_pool_0602E504, r5
    mov.l .L_put_tiles_0602E4F4, r3
    jsr @r3
    mov #0xA, r6
    mov.l .L_pool_0602E508, r14
    mov #0x0, r6
    mov.l .L_pool_0602E50C, r5
    mov.w .L_wpool_0602E4D6, r0
    mov.l .L_pool_0602E510, r2
    jsr @r2
    mov.l @r14, r1
    bsr draw_two_big_digits
    mov r0, r4
    mov #0x1, r6
    mov.l .L_pool_0602E514, r5
    mov.w .L_wpool_0602E4D6, r0
    mov.l .L_pool_0602E518, r2
    jsr @r2
    mov.l @r14, r1
    mov r0, r1
    mov.l .L_pool_0602E510, r3
    jsr @r3
    mov #0x64, r0
    bsr draw_two_big_digits
    mov r0, r4
    mov #0x1, r6
    mov.l .L_pool_0602E51C, r5
    mov.l @r14, r1
    mov.l .L_pool_0602E518, r3
    jsr @r3
    mov #0x64, r0
    bsr draw_two_big_digits
    mov r0, r4
    mov #0x2, r7
    mov.l .L_pool_0602E520, r5
    mov.l .L_pool_0602E524, r4
    mov.l .L_put_tiles_0602E4F4, r3
    jsr @r3
    mov r7, r6
    mov #0x2, r7
    mov.l .L_pool_0602E528, r5
    mov r7, r6
    mov.l .L_pool_0602E52C, r4
    lds.l @r15+, pr
    mov.l .L_put_tiles_0602E4F4, r2
    jmp @r2
    mov.l @r15+, r14
.L_0602E4C2:
    mov #0x5, r6
    mov.l .L_pool_0602E530, r4
    mov #0x12, r5
    lds.l @r15+, pr
    mov.l .L_clear_tiles_0602E534, r2
    jmp @r2
    mov.l @r15+, r14
.L_0602E4D0:
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0602E4D6:
    .2byte 0x1770
    .balign 4
.L_PAUSED_0602E4D8:
    .4byte PAUSED
.L_pool_0602E4DC:
    .4byte SECTION_SIGN_TICKS
.L_pool_0602E4E0:
    .4byte SECTION_SIGN_BLINK_TICKS
.L_pool_0602E4E4:
    .4byte SECTION_SIGN_SHOWN
.L_pool_0602E4E8:
    .4byte BEST_LAP_DONE
.L_pool_0602E4EC:
    .4byte HUD_SCREEN + 8*0x80 + 12*2
.L_pool_0602E4F0:
    .4byte SIGN_TIME_EXTENSION
.L_put_tiles_0602E4F4:
    .4byte put_tiles
.L_PLAYER_RECORD_0602E4F8:
    .4byte PLAYER_RECORD
.L_pool_0602E4FC:
    .4byte SIGN_BEST_LAP_SIGN
.L_pool_0602E500:
    .4byte SIGN_LAP_TIME_SIGN
.L_pool_0602E504:
    .4byte HUD_SCREEN + 10*0x80 + 15*2
.L_pool_0602E508:
    .4byte LAST_LAP_TIME
.L_pool_0602E50C:
    .4byte HUD_SCREEN + 11*0x80 + 11*2
.L_pool_0602E510:
    .4byte main_divide_unsigned
.L_pool_0602E514:
    .4byte HUD_SCREEN + 11*0x80 + 17*2
.L_pool_0602E518:
    .4byte main_modulo_unsigned
.L_pool_0602E51C:
    .4byte HUD_SCREEN + 11*0x80 + 23*2
.L_pool_0602E520:
    .4byte HUD_SCREEN + 11*0x80 + 15*2
.L_pool_0602E524:
    .4byte SIGN_BIG_MINUTE
.L_pool_0602E528:
    .4byte HUD_SCREEN + 11*0x80 + 21*2
.L_pool_0602E52C:
    .4byte SIGN_BIG_SECOND
.L_pool_0602E530:
    .4byte HUD_SCREEN + 8*0x80 + 11*2
.L_clear_tiles_0602E534:
    .4byte clear_tiles
