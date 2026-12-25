/* rows_to_settings: CCE's 060356A6-06035777
 * Copies the options' and the sound page's rows to the settings (002FC398 on). */
    .global rows_to_settings
rows_to_settings:
    mov #0x1, r6
    mov.l .L_pool_06035758, r7
    mov.l .L_pool_0603574C, r5
    mov.l .L_option_values_06035738, r4
    mov.b @r4, r3
    mov.l .L_pool_06035754, r2
    mov.b r3, @r5
    mov.b @(1, r4), r0
    mov.b r0, @(1, r5)
    mov.l .L_pool_06035750, r3
    mov.b @(2, r4), r0
    mov.b r0, @r3
    mov.b @(3, r4), r0
    mov.b r0, @r2
    mov.b @(4, r4), r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf/s .L_060356D0
    mov #0x0, r5
    bra .L_060356D2
    mov.b r5, @r7
.L_060356D0:
    mov.b r6, @r7
.L_060356D2:
    mov.l .L_pool_0603575C, r7
    mov.b @(5, r4), r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_060356E0
    bra .L_060356E2
    mov.b r5, @r7
.L_060356E0:
    mov.b r6, @r7
.L_060356E2:
    mov.b @(6, r4), r0
    mov.l .L_pool_06035760, r3
    mov.b r0, @r3
    mov.l .L_pool_06035764, r7
    mov.b @(7, r4), r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_060356F6
    bra .L_060356F8
    mov.b r5, @r7
.L_060356F6:
    mov.b r6, @r7
.L_060356F8:
    mov.l .L_pool_06035768, r7
    mov.b @(8, r4), r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_06035706
    bra .L_06035708
    mov.b r5, @r7
.L_06035706:
    mov.b r6, @r7
.L_06035708:
    mov.l .L_sound_option_values_06035744, r4
    mov.b @r4, r3
    mov.l .L_pool_0603576C, r2
    mov.b r3, @r2
    mov.b @(1, r4), r0
    mov.l .L_pool_06035770, r1
    mov.l .L_pool_06035774, r5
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
.L_set_default_records_06035730:
    .4byte set_default_records
.L_DAT_06041836_06035734:
    .4byte DAT_06041836
.L_option_values_06035738:
    .4byte option_values
.L_DAT_0604182D_0603573C:
    .4byte DAT_0604182D
.L_sound_option_values_1_06035740:
    .4byte sound_option_values_1
.L_sound_option_values_06035744:
    .4byte sound_option_values
.L_pool_06035748:
    .4byte main_console_sound_setting
.L_pool_0603574C:
    .4byte SHARED_HANDLING_1
.L_pool_06035750:
    .4byte SHARED_ARCADE_TYPE
.L_pool_06035754:
    .4byte SHARED_SKILL
.L_pool_06035758:
    .4byte SHARED_DIFFERENCES
.L_pool_0603575C:
    .4byte SHARED_SECTIONS_SHOWN
.L_pool_06035760:
    .4byte SHARED_GHOST_CAR
.L_pool_06035764:
    .4byte SHARED_DIFFERENCES_ATTACK
.L_pool_06035768:
    .4byte SHARED_SECTIONS_SHOWN_ATTACK
.L_pool_0603576C:
    .4byte SHARED_SOUND_OUTPUT
.L_pool_06035770:
    .4byte SHARED_MUSIC_VOLUME
.L_pool_06035774:
    .4byte SHARED_SONGS
