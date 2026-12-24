/* DAT_0603E2C0: CCE's 0603E2C0-0603EB4B, data */
    .global DAT_0603E2C0
DAT_0603E2C0:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_0603E2C4:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
DAT_0603E2D0:
    .byte 0x00
DAT_0603E2D1:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* Ticks since the step began. */
    .global state_ticks
state_ticks:
    .2byte 0x0000
DAT_0603E2E0:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* 0 still, 1 in, 3 out. */
    .global fade_state
fade_state:
    .2byte 0x0000
    /* The colour offset fade_step writes, -FFh to 0. */
    .global fade_level
fade_level:
    .2byte 0x0000
    /* What a step of the fade is. */
    .global fade_speed
fade_speed:
    .2byte 0x0000
DAT_0603E2EE:
    .2byte 0x0000
DAT_0603E2F0:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_0603E2F4:
    .2byte 0x0000
DAT_0603E2F6:
    .2byte 0x0000
    /* What mode_fade_step adds a call. */
    .global mode_fade_speed
mode_fade_speed:
    .2byte 0x0000
DAT_0603E2FA:
    .2byte 0x0000
DAT_0603E2FC:
    .2byte 0x0000
DAT_0603E2FE:
    .2byte 0x0000
DAT_0603E300:
    .2byte 0x0000
DAT_0603E302:
    .2byte 0x0000
DAT_0603E304:
    .space 48
DAT_0603E334:
    .space 1024
DAT_0603E734:
    .space 960
DAT_0603EAF4:
    .space 64
DAT_0603EB34:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
DAT_0603EB3C:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_0603EB40:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_0603EB44:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_0603EB48:
    .byte 0x00, 0x00, 0x00, 0x00
