/* FUN_06005200: CCE's 06005200-06005307 */

/* Ultimate, crash:
 * The crash screen (src/crash.c, tools/crash.py) loaded at boot.
 *
 * CCE's kernel calls its init (06005308) once, from its entry (0600521A),
 * with interrupts on. It comes here instead: the init as before, then
 * DAYTONA/CRASH.BIN through the kernel's own file load (060058B4) into low
 * work RAM at 00200000, which the init has just cleared and nothing uses
 * until the first race (its replay buffer), and from there to CRASH_AT.
 * The load reads whole sectors, and the file's room ends where the main
 * program's code starts (060191A8), hence the stop on the way. Then the
 * scratch is cleared again, the cache's lines for the blob are purged, and
 * the blob's crash_init installs the exception vectors and the VBlank
 * watchdog. A disc without the file gets no crash screen.
 * Cave: 06005950-06005A62, a file load with error text that nothing calls
 * (no calls, branches or pointers to it in any of CCE's programs).
 */

    .global FUN_06005200
FUN_06005200:
    mov.w .L_wpool_060052B8, r3
    ldc r3, sr
    mov.l .L_FUN_060072DC_060052BC, r2
    jsr @r2
    nop
    mov.l .L_FUN_0600735C_060052C0, r1
    jsr @r1
    nop
    mov.l .L_DAT_0601336C_060052C4, r3
    mov #0x0, r12
    mov.b r12, @r3
    mov r12, r2
    ldc r2, sr
    /* == Ultimate: crash == */
    bsr FUN_06005950  /* was bsr 06005308, CCE's init */
    nop
    mov r12, r14
    mov.l .L_DAT_06011F90_060052C8, r3
    mov.b r14, @r3
    mov.l .L_FUN_06005760_060052CC, r8
    mov.l .L_DAT_060133F7_060052D0, r9
    mov.l .L_DAT_06011F84_060052D4, r10
    mov.l .L_DAT_06011F89_060052D8, r11
    mov.l .L_pool_060052DC, r13
.L_0600522E:
    mov #0x0, r3
    ldc r3, sr
    mov.l .L_FUN_0601927A_060052E0, r2
    jsr @r2
    mov r14, r4
    mov.l .L_FUN_06007300_060052E4, r3
    mov r13, r5
    jsr @r3
    mov #0x1, r4
    jsr @r8
    nop
.L_06005244:
    mov.b r12, @r11
    mov.b @r9, r0
    tst r0, r0
    bt .L_06005264
    mov.l .L_DAT_0601336C_060052C4, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_0600525E
    mov.l .L_FUN_060195C8_060052E8, r2
    jsr @r2
    nop
    bra .L_06005264
    nop
.L_0600525E:
    mov.l .L_FUN_06007ED0_060052EC, r2
    jsr @r2
    nop
.L_06005264:
    mov.l .L_FUN_06007300_060052E4, r3
    mov r13, r5
    jsr @r3
    mov #0x0, r4
    mov.l .L_FUN_06013C78_060052F0, r2
    jsr @r2
    mov r0, r14
    mov.l .L_FUN_06006200_060052F4, r3
    jsr @r3
    nop
    mov.l .L_FUN_06007CE4_060052F8, r2
    jsr @r2
    nop
    mov.l .L_FUN_060078D6_060052FC, r3
    jsr @r3
    nop
    mov.l .L_FUN_06005A62_06005300, r2
    jsr @r2
    nop
    mov.l .L_DAT_06011F90_060052C8, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_06005298
    bsr FUN_06005478
    nop
    mov r0, r14
.L_06005298:
    mov #0x1, r3
    jsr @r8
    mov.b r3, @r11
    mov.l @r10, r2
    add #0x1, r2
    mov.l r2, @r10
    mov.b @r9, r0
    tst r0, r0
    bt .L_060052B0
    mov.l .L_FUN_0600802E_06005304, r3
    jsr @r3
    nop
.L_060052B0:
    tst r14, r14
    bt .L_06005244
    bra .L_0600522E
    nop
.L_wpool_060052B8:
    .2byte 0x00F0
    .2byte 0xFFFF
    .balign 4
.L_FUN_060072DC_060052BC:
    .4byte FUN_060072DC
.L_FUN_0600735C_060052C0:
    .4byte FUN_0600735C
.L_DAT_0601336C_060052C4:
    .4byte DAT_0601336C
.L_DAT_06011F90_060052C8:
    .4byte DAT_06011F90
.L_FUN_06005760_060052CC:
    .4byte FUN_06005760
.L_DAT_060133F7_060052D0:
    .4byte DAT_060133F7
.L_DAT_06011F84_060052D4:
    .4byte DAT_06011F84
.L_DAT_06011F89_060052D8:
    .4byte DAT_06011F89
.L_pool_060052DC:
    .4byte 0x06028000
.L_FUN_0601927A_060052E0:
    .4byte FUN_0601927A
.L_FUN_06007300_060052E4:
    .4byte FUN_06007300
.L_FUN_060195C8_060052E8:
    .4byte FUN_060195C8
.L_FUN_06007ED0_060052EC:
    .4byte FUN_06007ED0
.L_FUN_06013C78_060052F0:
    .4byte FUN_06013C78
.L_FUN_06006200_060052F4:
    .4byte FUN_06006200
.L_FUN_06007CE4_060052F8:
    .4byte FUN_06007CE4
.L_FUN_060078D6_060052FC:
    .4byte FUN_060078D6
.L_FUN_06005A62_06005300:
    .4byte FUN_06005A62
.L_FUN_0600802E_06005304:
    .4byte FUN_0600802E
