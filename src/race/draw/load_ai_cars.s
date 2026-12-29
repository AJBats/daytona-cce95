/* load_ai_cars: CCE's 06040480-060405CB
 * Loads the course's computer's cars, r4 which set: their models and pictures. With SHARED_DRONES at 0, DUSA's
 * cars (tools/drone_paint.py), whose windows have a picture of their own, at 1 CCE's; the single car of a race without computer's cars stays CCE's. */
    .global load_ai_cars
load_ai_cars:
    mov.l r14, @-r15
    mov.l r11, @-r15
    mov.l .L_SHARED_DRONES, r1
    mov.b @r1, r0
    cmp/eq #0x1, r0
    bt/s .L_paint_known
    mov #0x0, r11
    mov.l .L_dusa_names_at, r11
    mov.l .L_pool_0604053C, r1
    sub r1, r11         /* from CCE's names to DUSA's */
.L_paint_known:
    mov r4, r0
    mov.l .L_pool_06040538, r5
    cmp/eq #0x0, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.l .L_load_models_060404FC, r12
    mov.l .L_load_textures_06040504, r13
    mov.l .L_pool_060404F4, r14
    bt .L_060404AA
    cmp/eq #0x1, r0
    bt .L_060404BA
    cmp/eq #0x2, r0
    bt .L_060404CA
    cmp/eq #0x3, r0
    bt .L_060404BA
    cmp/eq #0x4, r0
    bt .L_060404BA
    bra .L_06040554
    nop
.L_060404AA:
    mov #0x27, r3
    mov.l .L_pool_0604053C, r4
    add r11, r4
    mov.b r3, @r5
    jsr @r12
    mov r14, r5
    mov.l .L_pool_06040540, r4
    add r11, r4
    bra .L_06040562
    mov r14, r5
.L_060404BA:
    mov #0x13, r3
    mov.l .L_pool_06040544, r4
    add r11, r4
    mov.b r3, @r5
    jsr @r12
    mov r14, r5
    mov.l .L_pool_06040548, r4
    add r11, r4
    bra .L_06040562
    mov r14, r5
.L_060404CA:
    mov #0x1D, r3
    mov.l .L_pool_0604054C, r4
    add r11, r4
    mov.b r3, @r5
    jsr @r12
    mov r14, r5
    mov.l .L_pool_06040550, r4
    add r11, r4
    bra .L_06040562
    mov r14, r5
.L_wpool_060404DA:
    .2byte 0xFFFF
    .balign 4
.L_pool_060404DC:
    .4byte CAR_MODEL_33
.L_pool_060404E0:
    .4byte CAR_MODEL_34
.L_pool_060404E4:
    .4byte CAR_MODEL_35
.L_pool_060404E8:
    .4byte CAR_MODEL_36
.L_pool_060404EC:
    .4byte CAR_MODEL_37
.L_pool_060404F0:
    .4byte CAR_MODEL_38
.L_pool_060404F4:
    .4byte CAR_MODELS
.L_pool_060404F8:
    .4byte DAT_06050B78
.L_load_models_060404FC:
    .4byte load_models
.L_pool_06040500:
    .4byte DAT_06050B84
.L_load_textures_06040504:
    .4byte load_textures
.L_pool_06040508:
    .4byte CAR_MODEL_B7
.L_pool_0604050C:
    .4byte CAR_MODEL_B8
.L_pool_06040510:
    .4byte CAR_MODELS
.L_move_texture_list_06040514:
    .4byte move_texture_list
.L_pool_06040518:
    .4byte CAR_MODEL_1
.L_pool_0604051C:
    .4byte WHEEL_PICTURE
.L_pool_06040520:
    .4byte CARS_PLAYED
.L_TWO_CARS_06040524:
    .4byte TWO_CARS
.L_pool_06040528:
    .4byte SHARED_CAR_PICTURES
.L_pool_0604052C:
    .4byte CAR_MODEL_2
.L_pool_06040530:
    .4byte CAR_MODEL_3
.L_pool_06040534:
    .4byte CAR_MODEL_4
.L_pool_06040538:
    .4byte AI_CARS_WITH_BODY
.L_pool_0604053C:
    .4byte DAT_06050B90
.L_pool_06040540:
    .4byte DAT_06050B9C
.L_pool_06040544:
    .4byte DAT_06050BA8
.L_pool_06040548:
    .4byte DAT_06050BB4
.L_pool_0604054C:
    .4byte DAT_06050BC0
.L_pool_06040550:
    .4byte DAT_06050BCC
.L_SHARED_DRONES:
    .4byte SHARED_DRONES
.L_dusa_names_at:
    .4byte .L_dusa_names
/* DUSA's paint: the files' names, 12 bytes each, in CCE's order from DAT_06050B90 on. */
.L_dusa_names:
    .ascii "DUCAR39.MDL\0DUCAR39.TEX\0DUCAR19.MDL\0DUCAR19.TEX\0DUCAR29.MDL\0DUCAR29.TEX\0"
.L_06040554:
    mov.l .L_pool_060405A4, r4
    mov #0x1, r3
    mov #0x0, r11       /* always CCE's */
    mov.b r3, @r5
    jsr @r12
    mov r14, r5
    mov r14, r5
    mov.l .L_pool_060405A8, r4
.L_06040562:
    jsr @r13
    nop
    mov.l .L_pool_060405AC, r3
    mov.l .L_pool_060405B0, r2
    mov.l @r3, r6
    mov.l @r2, r5
    mov.l .L_pool_060405B4, r1
    mov.l .L_move_texture_list_060405B8, r3
    jsr @r3
    mov.l @r1, r4
    mov.l .L_pool_060405BC, r2
    mov.l .L_pool_060405C0, r3
    mov.l @r2, r4
    mov.w .L_wpool_0604059E, r1
    mov.l r4, @r3
    tst r11, r11
    bf/s .L_glass_known  /* DUSA's: the file has the windows' picture */
    mov.w @(4, r4), r0
    mov.w r1, @r4
    mov.l .L_pool_060405C4, r1
    mov.l .L_pool_060405C8, r2
    mov.l @r1, r0
    mov.w @(2, r0), r0
    mov.w r0, @(2, r4)
    mov.w @r2, r0
    mov.w r0, @(4, r4)
    mov.w .L_wpool_060405A0, r0
    mov.w r0, @(6, r4)
    mov.w @(4, r4), r0
.L_glass_known:
    mov.l .L_AI_GLASS_PICTURE, r1
    mov.w r0, @r1
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    mov.l @r15+, r11
    rts
    mov.l @r15+, r14
.L_wpool_0604059E:
    .2byte 0x1488
.L_wpool_060405A0:
    .2byte 0x0420
.L_wpool_060405A2:
    .2byte 0xFFFF
    .balign 4
.L_pool_060405A4:
    .4byte DAT_06050BD8
.L_pool_060405A8:
    .4byte DAT_06050BE4
.L_AI_GLASS_PICTURE:
    .4byte AI_GLASS_PICTURE
.L_pool_060405AC:
    .4byte CAR_MODEL_BB
.L_pool_060405B0:
    .4byte CAR_MODEL_BC
.L_pool_060405B4:
    .4byte CAR_MODEL_3E
.L_move_texture_list_060405B8:
    .4byte move_texture_list
.L_pool_060405BC:
    .4byte CAR_MODEL_28
.L_pool_060405C0:
    .4byte AI_WHEEL_TEXTURE
.L_pool_060405C4:
    .4byte CAR_MODEL_1
.L_pool_060405C8:
    .4byte WHEEL_PICTURE
