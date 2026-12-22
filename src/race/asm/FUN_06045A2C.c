/* FUN_06045A2C  0x06045A2C-0x06045A7D  (generated naked asm shim) */
int FUN_06045A2C(void) asm {
        sts.l pr, @-r15
        bsr FUN_06045AC0
        mov.l @(28, r14), r1
        mov.l @(4, r10), r0
        mov.l @(4, r11), r1
        or r1, r0
        mov.l @(4, r12), r1
        or r1, r0
        mov.l @(4, r13), r1
        or r1, r0
        tst #0x2, r0
        bf .L_06045A78
        mov.w @(128, gbr), r0
        tst #0x10, r0
        bt .L_06045A4E
        bsr FUN_06045C9C
        mov r15, r7
    .L_06045A4E:
        bsr FUN_06045E44
        mov.w @(136, gbr), r0
        mov.l @(0, r10), r0
        mov.l @(0, r11), r1
        mov.l @(0, r12), r2
        mov.l @(0, r13), r3
        mov.l r0, @(12, r7)
        mov.l r1, @(16, r7)
        mov.l r2, @(20, r7)
        mov.l r3, @(24, r7)
        bsr FUN_06045D04
        mov.w @(128, gbr), r0
        /* == Ultimate: vdp1x == */
        /* The player car's effects (06040860, from the car's draw at 060407B4): a */
        /* spark at each corner whose flag is up (the model at *060565F4) and the */
        /* tire smoke (one of four frames, *06056650-*0605665C), through CCE's model */
        /* draw for models wholly in view (060457DC: the cars, their shadows and the */
        /* course blocks in view). Its quad and triangle routines (06045A2C, */
        /* 06045A7E) have no screen tests and linked their polygon themselves; they */
        /* end in the tail above instead (the depth to @(156,gbr) first), so the */
        /* block can leave the effects out. Through the course's model draw */
        /* (06045958) the nearest smoke puffs went missing (its near plane), so the */
        /* draw stays CCE's. */
        mov #4, r0
        mov.b r0, @(155, gbr)
        mov r4, r0
        bra vdp1x_face_tail
        mov.l r0, @(156, gbr)
        lds.l @r15+, pr
        add #0x4, r0
        rts
        mov.w r0, @(136, gbr)
    .L_06045A78:
        lds.l @r15+, pr
        rts
        nop
}
