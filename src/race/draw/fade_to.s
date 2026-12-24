/* fade_to: CCE's 0602FA88-0602FACB
 * Starts a fade to two given color offsets. */
    .global fade_to
fade_to:
    mov.l .L_pool_0602FAC8, r1
    mov #0x1, r3
    mov.l .L_FADE_STATE_0602FAC4, r0
    add #-0x4, r15
    mov #0x7F, r2
    mov.w r2, @r1
    mov.b r3, @r0
    mov r5, r0
    mov.l .L_pool_0602FABC, r1
    mov.l r1, @r15
    mov.w r4, @r1
    mov.w r0, @(2, r1)
    mov r6, r0
    mov.w r0, @(4, r1)
    mov.l @r15, r4
    add #0x6, r4
    mov.w r7, @r4
    mov.w @(6, r15), r0
    mov.w r0, @(2, r4)
    mov.w @(10, r15), r0
    mov.w r0, @(4, r4)
    rts
    add #0x4, r15
.L_wpool_0602FAB6:
    .2byte 0xFFFF
    .balign 4
.L_pool_0602FAB8:
    .4byte 0x25F80114
.L_pool_0602FABC:
    .4byte DAT_06051F64
.L_FADE_OFFSETS_0602FAC0:
    .4byte FADE_OFFSETS
.L_FADE_STATE_0602FAC4:
    .4byte FADE_STATE
.L_pool_0602FAC8:
    .4byte 0x25F80110
