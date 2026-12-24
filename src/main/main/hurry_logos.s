/* hurry_logos: CCE's 06007E0E-06007EA3
 * Ours, where CCE printed its exceptions: BKUP.BIN's logos go faster once a button is pressed. */

/* Ultimate, logo_skip:
 * Any button hurries the logos BKUP.BIN shows before the backup check: the
 * SEGA SPORTS logo and the trademark notice fading in (and, after the attract
 * times out, the logos it shows again). Assembled into patches/logo_skip.patch
 * by tools/mkpatch.py; BKUP.BIN's side is patches/logo_skip_bkup.s.
 *
 * BKUP.BIN's frame routine (06028000) steps a state (06036F28) through the
 * logos on frame counts (0603E2DE): states 1-3 a picture fading in (to exactly
 * 85), holding (past 120) and fading out (past 85), 4-6 the SEGA SPORTS logo
 * the same way (fading in past 85), 7 the trademark fading in (past 85). Its
 * fades (0602CE0C) step the brightness by 3 a frame, 85 frames from black.
 * Nothing else happens in those states; the backup check comes after (states
 * 11 and 12) and is not touched.
 *
 * Each frame the routine comes here before its switch, with the state in r0.
 * A button pressed in states 1-7 (060072C6, pressed this frame) starts the
 * hurry: from then on the frame counts go 5 a frame and the fades step 15, so
 * each wait and fade takes a fifth as long and the logos still show. State 0,
 * BKUP's first frame, clears it. Outside states 1-7 the fades step CCE's 3
 * (logo_skip_bkup.s takes the step's store out of the fade routine).
 *
 * Cave: CCE's exception message routine (06007E0E-06007EA3). Only CCE's
 * exception stubs (0600737C-060073A7) call it, and the crash screen's vectors
 * (patches/crash.s, installed after CCE's) replace those for good.
 */

    .global hurry_logos
    /* == Ultimate: logo_skip == */
hurry_logos:
    mov #0xF, r1
    cmp/hs r1, r0
    bt .L_06007E5A  /* outside the switch's table, as CCE */
    mov.l .L_DAT_06007E74_06007E60, r2
    tst r0, r0
    bf .L_06007E1E
    mov #0x0, r1
    mov.b r1, @r2  /* state 0, BKUP's first frame: no hurry yet */
.L_06007E1E:
    mov #0x3, r1  /* the fade's step, CCE's */
    add #-0x1, r0
    tst #0xF8, r0  /* states 1-8 (8 never comes): the logos */
    bf/s .L_06007E50
    add #0x1, r0
    mov.b @r2, r1
    tst r1, r1
    bf .L_06007E3C
    mov.l .L_DAT_060072C6_06007E64, r1
    mov.w @r1, r1  /* buttons pressed this frame */
    tst r1, r1
    bt/s .L_06007E50
    mov #0x3, r1
    mov #0x1, r1
    mov.b r1, @r2  /* any button: hurry from here on */
.L_06007E3C:
    mov.w @r14, r1  /* the frame count goes 5 a frame (the state adds 1) */
    add #0x4, r1
    cmp/eq #0x1, r0  /* state 1 waits for exactly 85 */
    bf .L_06007E4C
    mov #0x54, r2
    cmp/gt r2, r1
    bf .L_06007E4C
    mov r2, r1
.L_06007E4C:
    mov.w r1, @r14
    mov #0xF, r1  /* and the fades step 15 */
.L_06007E50:
    mov.l .L_pool_06007E68, r2
    mov.w r1, @r2
    mov.l .L_pool_06007E6C, r1
    jmp @r1
    nop
.L_06007E5A:
    mov.l .L_pool_06007E70, r1
    jmp @r1
    nop
    .balign 4
.L_DAT_06007E74_06007E60:
    .4byte DAT_06007E74
.L_DAT_060072C6_06007E64:
    .4byte DAT_060072C6
.L_pool_06007E68:
    .4byte 0x0603E2EC  /* the fade's step */
.L_pool_06007E6C:
    .4byte 0x060280D4  /* the switch */
.L_pool_06007E70:
    .4byte 0x060282E4  /* past it */
DAT_06007E74:
    .2byte 0x002B
    mov.l @r15+, r14
.L_wpool_06007E78:
    .2byte 0x25F0
    .2byte 0xFFFF
    .balign 4
.L_load_file_06007E7C:
    .4byte load_file
.L_wait_vblank_in_06007E80:
    .4byte wait_vblank_in
    .4byte display_on
    .4byte colour_offset_off
    .4byte print_text
    .4byte text_address
    .4byte DAT_06011A80
    .4byte DAT_06011A94
    .4byte DAT_06011AA4
    .4byte print_hex
