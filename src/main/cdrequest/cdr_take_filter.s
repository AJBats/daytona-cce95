/* cdr_take_filter: CCE's 0600EC26-0600EC57
 * Takes a free one of the 24 filters. */
    .global cdr_take_filter
cdr_take_filter:
    mov #0x0, r5
    mov.l .L_cdr_memory_0600EDF8, r6
    mov #0x1, r1
    mov #0x18, r7
.L_0600EC2E:
    mov.l @r6, r3
    add #0x18, r3
    add r5, r3
    mov.b @r3, r2
    tst r2, r2
    bf .L_0600EC48
    mov.l @r6, r3
    add #0x18, r3
    add r5, r3
    mov.b r1, @r3
    mov.l r5, @r4
    rts
    mov #0x0, r0
.L_0600EC48:
    add #0x1, r5
    cmp/ge r7, r5
    bf .L_0600EC2E
    mov #-0x1, r3
    mov.l r3, @r4
    mov #-0x3, r0
    rts
    nop
