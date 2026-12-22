/* key_config_setup: CCE's 06034D90-06034F3B
 * Fills a player's key config: where the pad is read and which button does what, by the
 * controller and the key type, right and left changed over when mirrored. */
    .global key_config_setup
key_config_setup:
    sts.l macl, @-r15
    mov #0x64, r3
    mov.w .L_CAR_CONTROLLER_06034F0C, r0
    mov.w @(r0, r4), r2
    mov.l .L_PAD_COPIES_06034F1C, r6
    mov #CAR_PLAYER, r0
    muls.w r3, r2
    mov.b @(r0, r4), r7
    mov.l .L_PLAYER_CONFIG_06034F14, r0
    sts macl, r5
    exts.w r5, r5
    mov r7, r2
    mov r7, r1
    shll r2
    shll2 r1
    add r1, r2
    exts.b r2, r2
    mov.b @(r0, r2), r2
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov r2, r1
    mov.l @(r0, r4), r3
    shll2 r2
    add r1, r2
    shll2 r2
    mov.l .L_pool_06034F18, r1
    exts.b r2, r2
    add r1, r5
    add r2, r5
    mov r7, r2
    shll r7
    add r2, r7
    shll2 r7
    exts.b r7, r7
    add r6, r7
    mov r7, r2
    add #0x2, r2
    mov.l r2, @r3
    mov.l @(r0, r4), r3
    mov #CAR_PLAYER, r0
    mov.b @(r0, r4), r2
    mov.w .L_CAR_CONTROLLER_06034F0C, r0
    mov r2, r1
    shll r2
    add r1, r2
    shll2 r2
    exts.b r2, r2
    add r6, r2
    mov.l r2, @(KEYS_HELD_PTR, r3)
    mov.w @(r0, r4), r3
    mov #0x1, r2
    extu.w r3, r3
    cmp/ge r2, r3
    bf/s .L_06034E16
    mov r5, r7
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov.l @(r0, r4), r1
    mov #CAR_PLAYER, r0
    mov.b @(r0, r4), r3
    mov r3, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    add r6, r3
    mov r3, r2
    add #0x8, r2
    mov.l r2, @(KEYS_STICK_PTR, r1)
.L_06034E16:
    mov.w .L_CAR_CONTROLLER_06034F0C, r0
    mov.w @(r0, r4), r0
    extu.w r0, r0
    cmp/eq #0x2, r0
    bf/s .L_06034E98
    add #4, r7
    mov.w @r7, r2
    mov.w .L_wpool_06034F10, r3
    extu.w r2, r2
    cmp/eq r3, r2
    bf .L_06034E64
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov.l @(r0, r4), r1
    mov #CAR_PLAYER, r0
    mov.b @(r0, r4), r2
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov r2, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.b r2, r2
    add r6, r2
    mov r2, r3
    add #0xA, r3
    mov.l r3, @(KEYS_GAS_TRIGGER_PTR, r1)
    mov.l @(r0, r4), r2
    mov #CAR_PLAYER, r0
    mov.b @(r0, r4), r3
    mov r3, r1
    shll r3
    add r1, r3
    shll2 r3
    exts.b r3, r3
    add r3, r6
    mov r6, r3
    add #0xB, r3
    mov.l r3, @(KEYS_BRAKE_TRIGGER_PTR, r2)
    bra .L_06034E98
    nop
.L_06034E64:
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov.l @(r0, r4), r1
    mov #CAR_PLAYER, r0
    mov.b @(r0, r4), r2
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov r2, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.b r2, r2
    add r6, r2
    mov r2, r3
    add #0xB, r3
    mov.l r3, @(KEYS_GAS_TRIGGER_PTR, r1)
    mov.l @(r0, r4), r2
    mov #CAR_PLAYER, r0
    mov.b @(r0, r4), r3
    mov r3, r1
    shll r3
    add r1, r3
    shll2 r3
    exts.b r3, r3
    add r3, r6
    mov r6, r3
    add #0xA, r3
    mov.l r3, @(KEYS_BRAKE_TRIGGER_PTR, r2)
.L_06034E98:
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov #KEYS_GEAR_3, r1
    mov.l @(r0, r4), r2
    mov.w @r5, r0
    mov.w r0, @(KEYS_SHIFT_UP, r2)
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov.l @(r0, r4), r3
    mov.w @(2, r5), r0
    mov.w r0, @(KEYS_SHIFT_DOWN, r3)
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov.l @(r0, r4), r3
    mov.w @r7, r0
    mov.w r0, @(KEYS_GAS, r3)
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov.l @(r0, r4), r3
    mov.w @(6, r5), r0
    mov.w r0, @(KEYS_BRAKE, r3)
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov.l @(r0, r4), r3
    mov.w @(8, r5), r0
    mov.w r0, @(KEYS_GEAR_1, r3)
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov.l @(r0, r4), r3
    mov.w @(10, r5), r0
    mov.w r0, @(KEYS_GEAR_2, r3)
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov.l @(r0, r4), r3
    mov.w @(12, r5), r0
    add r3, r1
    mov.w r0, @r1
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov #KEYS_GEAR_4, r1
    mov.l @(r0, r4), r3
    mov r5, r7
    mov.w @(14, r5), r0
    add r3, r1
    mov.w r0, @r1
    add #0x12, r7
    mov r5, r6
    mov #CAR_PLAYER, r0
    mov.b @(r0, r4), r3
    mov.l .L_MIRRORED_06034F20, r0
    mov.b @(r0, r3), r1
    tst r1, r1
    bt/s .L_06034F24
    add #0x10, r6
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov.l @(r0, r4), r2
    mov.w @r7, r3
    mov #KEYS_RIGHT, r0
    mov.w r3, @(r0, r2)
    mov.w .L_CAR_KEYS_06034F0E, r0
    mov.w @r6, r3
    mov.l @(r0, r4), r2
    mov #KEYS_LEFT, r0
    mov.w r3, @(r0, r2)
    bra .L_06034F38
    nop
.L_CAR_CONTROLLER_06034F0C:
    .2byte CAR_CONTROLLER
.L_CAR_KEYS_06034F0E:
    .2byte CAR_KEYS
.L_wpool_06034F10:
    .2byte 0x0080
.L_wpool_06034F12:
    .2byte 0xFFFF
    .balign 4
.L_PLAYER_CONFIG_06034F14:
    .4byte PLAYER_CONFIG
.L_pool_06034F18:
    .4byte DAT_0604F870
.L_PAD_COPIES_06034F1C:
    .4byte PAD_COPIES
.L_MIRRORED_06034F20:
    .4byte MIRRORED
.L_06034F24:
    mov.w .L_CAR_KEYS_06035034, r0
    mov.l @(r0, r4), r1
    mov.w @r6, r3
    mov #KEYS_RIGHT, r0
    mov.w r3, @(r0, r1)
    mov.w .L_CAR_KEYS_06035034, r0
    mov.w @r7, r3
    mov.l @(r0, r4), r2
    mov #KEYS_LEFT, r0
    mov.w r3, @(r0, r2)
.L_06034F38:
    rts
    lds.l @r15+, macl
