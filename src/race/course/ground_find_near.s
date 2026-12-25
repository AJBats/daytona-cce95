/* ground_find_near: ours, not in CCE
 * ground_find's search of a map square: the first piece of its list that has the point in it, or the list's last.
 *
 * CCE tried every piece of the square's list, all its edges: 7 us each. Where the ground has many small pieces that was
 * half the tick: a square of Dinosaur Canyon lists 221, and a car on it asks nine times a tick.
 *
 * tools/ground_split.py cuts crowded squares into quarters, again and again: the list's place then holds a word
 * below 0 and how far on from it each quarter's own list or cut is, a word each: lower x first, higher z first. A quarter's
 * list has every piece that reaches into it, in the square's order, and the square's last piece at its end. And a
 * piece is left at the first edge that has the point on another side than its first edge had. The piece found, or the
 * last one, then goes through CCE's own test, which leaves the edges' signs in r8 to r11 for wall_depth. So the answer is the
 * same as CCE's, bit for bit. */
    .global ground_find_near
ground_find_near:  /* r0: the square's list; r4, r5: the point */
    mov.l r12, @-r15
    mov.l r13, @-r15
    mov.w @r0, r1
    cmp/pz r1
    bt .L_ground_near_list
    mov.l .L_ground_near_middle, r2
    mov r4, r8
    add r2, r8  /* from the map's left */
    mov r2, r9
    sub r5, r9  /* from its far side */
    shlr r8  /* the square's number is bits 25 to 30, the half of it bit 24: that to the top */
    shlr r9
    shll8 r8
    shll8 r9
.L_ground_near_cut:
    mov #0x0, r3
    shll r9
    rotcl r3
    shll r8
    rotcl r3
    add #0x1, r3
    shll r3
    add r0, r3
    mov.w @r3, r1
    extu.w r1, r1
    add r1, r0
    mov.w @r0, r1
    cmp/pz r1
    bf .L_ground_near_cut
.L_ground_near_list:
    mov r0, r6
    mov.w @r6+, r13
    mov.l r14, @-r15
.L_ground_near_next:
    dt r13
    mov.w @r6+, r0
    mov.w .L_ground_near_size, r1
    bt .L_ground_near_this  /* the last: found or not */
    mulu.w r1, r0
    mov.l .L_ground_near_pieces, r14
    sts macl, r1
    add r1, r14
    mov.l @(4, r14), r8
    mov.l @(8, r14), r9
    mov.l @(12, r14), r2
    mov.l @(16, r14), r3
    sub r4, r8  /* r8, r9: the first corner from the point; r2, r3: the second */
    sub r5, r9
    sub r4, r2
    sub r5, r3
    dmuls.l r8, r3
    sts macl, r7
    sts mach, r12
    dmuls.l r2, r9
    sts macl, r1
    clrt
    subc r1, r7
    sts mach, r1
    subc r1, r12  /* r12: the first edge's side */
    mov.l @(20, r14), r10
    mov.l @(24, r14), r11
    sub r4, r10  /* r10, r11: the third */
    sub r5, r11
    dmuls.l r2, r11
    sts macl, r7
    sts mach, r2
    dmuls.l r10, r3
    sts macl, r1
    clrt
    subc r1, r7
    sts mach, r1
    subc r1, r2
    xor r12, r2
    cmp/pz r2
    bf .L_ground_near_next
    mov.l @r14, r1
    mov r0, r2  /* the piece's number */
    mov r1, r0
    tst #0x1, r0
    bt .L_ground_near_four
    cmp/pz r12
    bf .L_ground_near_next  /* of three edges, only the one way round */
    bra .L_ground_near_close
    mov r2, r0
.L_ground_near_four:
    mov r2, r0
    mov.l @(28, r14), r2
    mov.l @(32, r14), r3
    sub r4, r2  /* r2, r3: the fourth */
    sub r5, r3
    dmuls.l r10, r3
    sts macl, r7
    sts mach, r10
    dmuls.l r2, r11
    sts macl, r1
    clrt
    subc r1, r7
    sts mach, r1
    subc r1, r10
    xor r12, r10
    cmp/pz r10
    bf .L_ground_near_next
    mov r2, r10
    mov r3, r11
.L_ground_near_close:  /* from the last corner back to the first */
    dmuls.l r10, r9
    sts macl, r7
    sts mach, r10
    dmuls.l r8, r11
    sts macl, r1
    clrt
    subc r1, r7
    sts mach, r1
    subc r1, r10
    xor r12, r10
    cmp/pz r10
    bf .L_ground_near_next
.L_ground_near_this:
    mov.l @r15+, r14
    mov.l .L_ground_near_pieces, r7
    mov.w .L_ground_near_size, r12
    bra ground_find_test
    mov #0x1, r13
.L_ground_near_size:
    .2byte 0x0034
    .balign 4
.L_ground_near_middle:
    .4byte 0x40000000
.L_ground_near_pieces:
    .4byte GROUND_PIECES
    .space 12  /* what follows keeps its place in the cache's lines */
