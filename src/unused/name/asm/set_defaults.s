/* set_defaults: CCE's 0602C670-0602C7A3
 * The same code as the backup program's set_defaults.
 * Nothing in the program leads here. */
    .global set_defaults
set_defaults:
    sts.l pr, @-r15
    mov.l .L_unused_set_default_records_0602C75C, r3
    jsr @r3
    nop
    mov.l .L_DAT_0603C372_0602C760, r5
    mov #0xC, r7
    mov.l .L_DAT_0603FFE0_0602C764, r4
    mov #0x0, r6
.L_0602C680:
    mov.b @r5, r2
    add #0x3, r6
    mov.b r2, @r4
    add #0x1, r5
    mov.b @r5, r3
    cmp/hs r7, r6
    add #0x1, r4
    add #0x1, r5
    mov.b r3, @r4
    add #0x1, r4
    mov.b @r5, r2
    add #0x1, r5
    mov.b r2, @r4
    bf/s .L_0602C680
    add #0x1, r4
    mov #0x1, r6
    mov.l .L_DAT_0603C369_0602C768, r5
    mov #0xA, r7
    mov.l .L_DAT_0603FFED_0602C76C, r4
.L_0602C6A6:
    add #0x3, r6
    mov.b @r5, r2
    cmp/hs r7, r6
    mov.b r2, @r4
    add #0x1, r5
    mov.b @r5, r3
    add #0x1, r4
    mov.b r3, @r4
    add #0x1, r5
    mov.b @r5, r2
    add #0x1, r4
    mov.b r2, @r4
    add #0x1, r5
    bf/s .L_0602C6A6
    add #0x1, r4
    mov.l .L_DAT_0603FFEC_0602C770, r2
    mov.l .L_pool_0602C774, r3
    mov.b @r3, r0
    and #0x1, r0
    mov.b r0, @r2
    bra .L_0602C6D2
    lds.l @r15+, pr
.L_0602C6D2:
    mov #0x1, r6
    mov.l .L_pool_0602C784, r7
    mov.l .L_pool_0602C778, r5
    mov.l .L_DAT_0603FFE0_0602C764, r4
    mov.b @r4, r3
    mov.l .L_pool_0602C780, r2
    mov.b r3, @r5
    mov.b @(1, r4), r0
    mov.b r0, @(1, r5)
    mov.l .L_pool_0602C77C, r3
    mov.b @(2, r4), r0
    mov.b r0, @r3
    mov.b @(3, r4), r0
    mov.b r0, @r2
    mov.b @(4, r4), r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf/s .L_0602C6FC
    mov #0x0, r5
    bra .L_0602C6FE
    mov.b r5, @r7
.L_0602C6FC:
    mov.b r6, @r7
.L_0602C6FE:
    mov.l .L_pool_0602C788, r7
    mov.b @(5, r4), r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0602C70C
    bra .L_0602C70E
    mov.b r5, @r7
.L_0602C70C:
    mov.b r6, @r7
.L_0602C70E:
    mov.b @(6, r4), r0
    mov.l .L_pool_0602C78C, r3
    mov.b r0, @r3
    mov.l .L_pool_0602C790, r7
    mov.b @(7, r4), r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0602C722
    bra .L_0602C724
    mov.b r5, @r7
.L_0602C722:
    mov.b r6, @r7
.L_0602C724:
    mov.l .L_pool_0602C794, r7
    mov.b @(8, r4), r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0602C732
    bra .L_0602C734
    mov.b r5, @r7
.L_0602C732:
    mov.b r6, @r7
.L_0602C734:
    mov.l .L_DAT_0603FFEC_0602C770, r4
    mov.b @r4, r3
    mov.l .L_pool_0602C798, r2
    mov.b r3, @r2
    mov.b @(1, r4), r0
    mov.l .L_pool_0602C79C, r1
    mov.l .L_pool_0602C7A0, r5
    mov.b r0, @r1
    mov.b @(2, r4), r0
    mov.b r0, @r5
    mov.b @(3, r4), r0
    mov.b r0, @(1, r5)
    mov.b @(4, r4), r0
    mov.b r0, @(2, r5)
    mov.b @(5, r4), r0
    mov.b r0, @(3, r5)
    mov.b @(6, r4), r0
    rts
    mov.b r0, @(4, r5)
    .2byte 0xFFFF
    .balign 4
.L_unused_set_default_records_0602C75C:
    .4byte unused_set_default_records
.L_DAT_0603C372_0602C760:
    .4byte DAT_0603C372
.L_DAT_0603FFE0_0602C764:
    .4byte DAT_0603FFE0
.L_DAT_0603C369_0602C768:
    .4byte DAT_0603C369
.L_DAT_0603FFED_0602C76C:
    .4byte DAT_0603FFED
.L_DAT_0603FFEC_0602C770:
    .4byte DAT_0603FFEC
.L_pool_0602C774:
    .4byte main_console_sound_setting
.L_pool_0602C778:
    .4byte SHARED_HANDLING_1
.L_pool_0602C77C:
    .4byte SHARED_ARCADE_TYPE
.L_pool_0602C780:
    .4byte SHARED_SKILL
.L_pool_0602C784:
    .4byte SHARED_DIFFERENCES
.L_pool_0602C788:
    .4byte SHARED_SECTIONS_SHOWN
.L_pool_0602C78C:
    .4byte SHARED_GHOST_CAR
.L_pool_0602C790:
    .4byte SHARED_DIFFERENCES_ATTACK
.L_pool_0602C794:
    .4byte SHARED_SECTIONS_SHOWN_ATTACK
.L_pool_0602C798:
    .4byte SHARED_SOUND_OUTPUT
.L_pool_0602C79C:
    .4byte SHARED_MUSIC_VOLUME
.L_pool_0602C7A0:
    .4byte SHARED_SONGS
