/* The CPU trace (make disc TRACE=1, tools/cpu_trace_build.py): stamps the timer as a stage starts and as it ends,
 * on both CPUs. In the crash screen's place in memory, so a trace disc has no crash screen.
 *
 * No code of the game changes or moves: the constants its calls load point at a door here (door, one a stage, in
 * what the build appends) in place of the stage's routine: the race program's on the disc, the main program's from
 * trace_init on, as it calls them before this is loaded. The door notes the start, calls the routine
 * with every register, the stack and T as the caller left them, and notes the end as it returns. The doors of
 * the interrupts' routines, which end in rte, are irq_doors.
 *
 * A stamp is a long in the CPU's own ring: the stage's number x 2, + 1 at its end, in the high word, and the
 * CPU's free-running timer in the low one (128 cycles a count, 4.47 us; timer_start zeroes it on the master each race
 * tick and on the slave before its sectors, and is a stage itself, so nothing is lost there). The rings are in low
 * work RAM that a race leaves free (docs/ram_map.md), and nothing is written while trace_on is 0.
 *
 * The replay disc (REPLAY defined, tools/replay_build.py) times whole races with nobody reading along: there a
 * CPU's stamps go from where src/replay/replay.c says up to an end, and stop. trace_init loads that program too.
 */
    .equ RING_SIZE, 0x8000
    .equ RINGS, 0x002C8000          /* the master's, then the slave's; each at a multiple of its size */
    .equ CONTEXT_SIZE, 104
    .equ FRC, 0xFFFFFE12
    .equ SET_INTERRUPT, 0x06000310  /* the BIOS's, as init_vblank uses it */

    .global trace_header, trace_init, trace_on, trace_contexts
trace_header:
    .long 0x43525348                /* what load_crash_screen looks for */
    .long trace_init
trace_init:                         /* at boot, once this is in memory */
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l main_calls_at, r1
1:  mov.l @r1+, r2                  /* the main program's calls: its constant, the door */
    tst r2, r2
    bt 2f
    mov.l @r1+, r3
    bra 1b
    mov.l r3, @r2
2:  mov.l set_interrupt_at, r14     /* and the interrupts, which are running already */
    mov.l vblank_in_door, r5
    mov.l @r14, r3
    jsr @r3
    mov #0x40, r4
    mov.l vblank_out_door, r5
    mov.l @r14, r3
    jsr @r3
    mov #0x41, r4
    .ifdef REPLAY
    mov.l replay_name_at, r4
    mov.l replay_through, r5
    mov.l load_file_at, r3
    jsr @r3
    nop
    mov.l replay_through, r1
    mov.l @(4, r1), r3              /* replay_init, from its header */
    jsr @r3
    nop
    .endif
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .balign 4
    .ifdef REPLAY
replay_name_at:     .long replay_name
replay_through:     .long REPLAY_AT + 0x20000000
load_file_at:       .long LOAD_FILE
replay_name:        .asciz "REPLAY.BIN"
    .balign 4
    .endif
main_calls_at:      .long trace_main_calls
set_interrupt_at:   .long SET_INTERRUPT
vblank_in_door:     .long VBLANK_IN_DOOR
vblank_out_door:    .long VBLANK_OUT_DOOR
trace_on:
    .long 0

/* A door leaves room for a PC and an SR on the stack, pushes r0 and r1, and comes here with its number in r0.
 * The rte at the end takes the PC and the SR, so that nothing is left changed. */
    .global trace_enter
trace_enter:
    mov.l r2, @-r15
    mov.l r3, @-r15
    stc sr, r1
    mov.l r1, @(20, r15)
    mov #-16, r2
    ldc r2, sr                      /* no interrupt between here and the rte */
    mov r0, r2
    shll2 r2
    mov.l targets_at, r1
    add r2, r1
    mov.l @r1, r1
    mov.l r1, @(16, r15)            /* on to the stage's routine */
    mov.l contexts_at, r1
    mov.l master_stack, r2          /* the master's stack has this bit, the slave's hasn't */
    tst r2, r15
    bf 1f
    add #CONTEXT_SIZE, r1
1:  mov.l @(4, r1), r2
    sts pr, r3
    mov.l r3, @r2
    mov.l r0, @(4, r2)
    add #8, r2
    mov.l r2, @(4, r1)
    mov.l leave_at, r3
    lds r3, pr
    bra stamp
    shll r0

    .global trace_leave
trace_leave:                        /* where the stage's routine returns to */
    add #-8, r15
    mov.l r0, @-r15
    mov.l r1, @-r15
    mov.l r2, @-r15
    mov.l r3, @-r15
    stc sr, r1
    mov.l r1, @(20, r15)
    mov #-16, r2
    ldc r2, sr
    mov.l contexts_at, r1
    mov.l master_stack, r2
    tst r2, r15
    bf 1f
    add #CONTEXT_SIZE, r1
1:  mov.l @(4, r1), r2
    add #-8, r2
    mov.l r2, @(4, r1)
    mov.l @r2, r3
    lds r3, pr
    mov.l @(4, r2), r0
    mov.l first_irq_at, r2
    cmp/hs r2, r0
    bf 2f
    mov.l rte_at, r3                /* an interrupt's: its own rte is still to come */
2:  mov.l r3, @(16, r15)
    shll r0
    add #1, r0

stamp:                              /* r0 the stamp's high word, r1 the CPU's context */
    mov.l on_at, r2
    mov.l @r2, r2
    tst r2, r2
    bt 3f
    mov.l @r1, r2
    .ifdef REPLAY
    mov.l @(8, r1), r3
    cmp/hs r3, r2
    bt 3f                           /* no room left */
    .endif
    mov.w r0, @r2
    mov.l frc_at, r3
    mov.b @r3+, r0                  /* the high byte first: it holds the low one still */
    mov.b @r3, r3
    mov.b r0, @(2, r2)
    mov r3, r0
    mov.b r0, @(3, r2)
    add #4, r2
    .ifndef REPLAY
    mov.l ring_mask, r3
    tst r3, r2
    bf 4f
    mov.l ring_size, r3
    sub r3, r2
4:
    .endif
    mov.l r2, @r1
3:  mov.l @r15+, r3
    mov.l @r15+, r2
    mov.l @r15+, r1
    mov.l @r15+, r0
    rte
    nop

trace_rte:
    rte
    nop
    .balign 4
targets_at:     .long trace_targets
    .ifdef REPLAY
contexts_at:    .long trace_contexts + 0x20000000   /* the master sets both CPUs', so not through a cache */
    .else
contexts_at:    .long trace_contexts
    .endif
master_stack:   .long 0x1000
leave_at:       .long trace_leave
rte_at:         .long trace_rte
first_irq_at:   .long TRACE_FIRST_IRQ
on_at:          .long trace_on + 0x20000000
frc_at:         .long FRC
    .ifndef REPLAY
ring_mask:      .long RING_SIZE - 1
ring_size:      .long RING_SIZE
    .endif

    .balign 16
trace_contexts:                     /* where the CPU's next stamp goes, its stack of (PR, stage), that stack */
    .ifdef REPLAY                   /* and before the stack where its stamps end */
    .long 0, trace_contexts + 12, 0
    .space CONTEXT_SIZE - 12
    .long 0, trace_contexts + CONTEXT_SIZE + 12, 0
    .space CONTEXT_SIZE - 12
    .else
    .long RINGS
    .long trace_contexts + 8
    .space CONTEXT_SIZE - 8
    .long RINGS + RING_SIZE
    .long trace_contexts + CONTEXT_SIZE + 8
    .space CONTEXT_SIZE - 8
    .endif

    .macro door number
    .balign 4
trace_door_\number:
    add #-8, r15
    mov.l r0, @-r15
    mov.l r1, @-r15
    mov.l 9f, r1
    jmp @r1
    mov #\number, r0
9:  .long trace_enter
    .endm

    .macro irq_door number          /* under the routine's rte: an SR, and trace_leave to go on at */
    .balign 4
trace_door_\number:
    add #-8, r15
    mov.l r0, @-r15
    stc sr, r0
    mov.l r0, @(8, r15)
    mov.l 9f, r0
    mov.l r0, @(4, r15)
    bra trace_irq_\number
    mov.l @r15+, r0
    .balign 4
9:  .long trace_leave
trace_irq_\number:
    add #-8, r15
    mov.l r0, @-r15
    mov.l r1, @-r15
    mov.l 9f, r1
    jmp @r1
    mov #\number, r0
    .balign 4
9:  .long trace_enter
    .endm
