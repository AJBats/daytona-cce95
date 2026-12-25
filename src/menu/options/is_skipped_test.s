/* is_skipped_test: CCE's 06032E78-06032EC3
 * 1 if r4 is in the list 0603FCF4: the entries the sound test steps over. */
    .global is_skipped_test
is_skipped_test:
    mov #0x0, r5
    mov r5, r1
    mov r5, r7
    mov #0x4, r0
    mov.l .L_skipped_sound_tests_06032F48, r5
    mov #0x1, r6
.L_06032E84:
    mov.b @r5, r2
    extu.b r4, r3
    cmp/eq r2, r3
    bf/s .L_06032E90
    add #0x1, r7
    mov r6, r1
.L_06032E90:
    add #0x1, r5
    extu.b r4, r2
    mov.b @r5, r3
    cmp/eq r3, r2
    bf/s .L_06032E9E
    add #0x1, r7
    mov r6, r1
.L_06032E9E:
    add #0x1, r5
    mov.b @r5, r2
    extu.b r4, r3
    cmp/eq r2, r3
    bf/s .L_06032EAC
    add #0x1, r7
    mov r6, r1
.L_06032EAC:
    add #0x1, r5
    extu.b r4, r2
    mov.b @r5, r3
    cmp/eq r3, r2
    bf/s .L_06032EBA
    add #0x1, r7
    mov r6, r1
.L_06032EBA:
    cmp/hs r0, r7
    bf/s .L_06032E84
    add #0x1, r5
    rts
    mov r1, r0
