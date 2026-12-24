/* test_memory_4: CCE's 27D8-27DB
 * Tests 4 Mbit of sound memory. */
    .global test_memory_4
test_memory_4:
    moveq #6, d6
    bra.s .L_27DE
