/* FUN_0602A2FC  0x0602A2FC-0x0602A36F  (generated naked asm shim) */

/* Ultimate, course_split (from DaytonaDecompV2 patches/course_split.s):
 * The course blocks a sector lists are shared 7 to 9 between the master and
 * the slave instead of 9 to 7. Assembled into patches/course_split.patch by
 * tools/mkpatch.py.
 *
 * CCE shares the course's drawing between the CPUs by polygon count
 * (06029E90 for the run of blocks ahead, 0602A2FC for the blocks a sector
 * lists), the master taking blocks until it has 9/16 of the polygons. For
 * the run that comes out even (the slave tests each of its blocks and
 * skips or fast-draws whole ones; the master's are the near ones and can't
 * be). For the listed blocks it doesn't: in the Three Seven attract's
 * grandstand shot (calibrated Mednafen) the master drew 3.6 ms of them to
 * the slave's 2.2, then the slave waited for it. The master now stops at
 * 7/16 of the listed blocks' polygons.
 */

int FUN_0602A2FC(void) asm {
        mov.l r0, @-r15
        mov.l r5, @-r15
        mov.l r7, @-r15
        mov.l r3, @-r15
        mov #0x0, r5
    .L_0602A306:
        mov.w @r3+, r0
        shll2 r0
        mov.l .L_pool_0602A36C, r2
        mov.l @r2, r2
        add r0, r2
        mov.l @r2, r2
        tst r2, r2
        bt/s .L_0602A31C
        nop
        mov.w @r2, r2
        add r2, r5
    .L_0602A31C:
        dt r7
        bf/s .L_0602A306
        nop
        mov r5, r0
        shll2 r0
        shll r0
        /* == Ultimate: course_split == */
        add r5, r0  /* was sub r5,r0: r5 x 9 / 16 off the total, not x 7 / 16 */
        shlr2 r0
        shlr2 r0
        sub r0, r5
        mov.l @r15+, r3
        mov.l r3, @-r15
        mov #0x0, r1
        mov #0x0, r7
    .L_0602A338:
        mov.w @r3+, r0
        shll2 r0
        mov.l .L_pool_0602A36C, r2
        mov.l @r2, r2
        add r0, r2
        tst r2, r2
        mov.l @r2, r2
        tst r2, r2
        bt/s .L_0602A350
        nop
        mov.w @r2, r2
        add r2, r7
    .L_0602A350:
        mov #0x1, r2
        add r2, r1
        cmp/ge r5, r7
        bf/s .L_0602A338
        nop
        mov.l @r15+, r3
        mov.l @r15+, r7
        mov.l @r15+, r5
        mov.l @r15+, r0
        mov r7, r2
        sub r1, r2
        mov r1, r7
        rts
        nop
    .L_pool_0602A36C:
        .4byte 0x06051738
}
