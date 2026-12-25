"""Two code caves cleaned up for real, to try the driving test on: rotation_clamp, a change to the car's slide,
and steering_choice's hook in the car's setup. In the before the car's code jumps to each in a cave and back;
here they are written where they are used, the caves and CCE's dead code beside them are gone, and what follows
has moved."""
import os
import subprocess

from proof import race

HOOK = """\
    mov.l .L_pool_rotation_clamp_clamp_at, r1
    jsr @r1
    nop
    bra .L_06036130
    nop
    nop
    .balign 4
.L_pool_rotation_clamp_clamp_at:
    .4byte rotation_clamp_clamp
    bra .L_06036130
    nop
"""
DEAD = """\
.L_06036124:
    neg r6, r6
    cmp/gt r6, r5
    bt .L_0603612E
    bra .L_06036130
    mov #0x0, r7
.L_0603612E:
    mov r5, r6
"""
CAVE = """\
rotation_clamp_clamp:
    mov #3, r4
    muls.w r4, r6
    neg r5, r5
    sts macl, r6
    mov.w .L_wpool_rotation_clamp_third, r1
    cmp/pz r5
    bf rotation_clamp_negative
    muls.w r1, r5
    sts macl, r1
    shlr16 r1
    sub r1, r5
    cmp/gt r5, r6
    bf rotation_clamp_done
    rts
    mov r5, r6
rotation_clamp_negative:
    neg r5, r5
    muls.w r1, r5
    sts macl, r1
    shlr16 r1
    sub r1, r5
    neg r5, r5
    neg r6, r6
    cmp/gt r6, r5
    bf rotation_clamp_done
    mov r5, r6
rotation_clamp_done:
    rts
    nop
.L_wpool_rotation_clamp_third:
    .2byte 0x5556
"""
IN_PLACE = CAVE.replace('rotation_clamp_clamp:\n', '').replace('    rts\n', '    bra .L_06036130\n').replace(
    '.L_wpool_rotation_clamp_third:\n    .2byte 0x5556\n', '.L_wpool_rotation_clamp_third:\n    .2byte 0x5556\n'
    '    .balign 4\n')
HOOK2 = """\
    bra steering_choice_gains_hook
    nop
DAT_060353EE:
"""
CAVE2 = """\
steering_choice_gains_hook:
    mov.l r0, @-r15
    sts.l pr, @-r15
    bsr steering_choice_steer_model
    nop
    lds.l @r15+, pr
    mov r0, r4
    mov.l @r15+, r0
    mov.l .L_pool_steering_choice_gh_back, r1
    jmp @r1
    nop
    .balign 4
.L_pool_steering_choice_gh_back:
    .4byte DAT_060353EE
"""
IN_PLACE2 = """\
    mov.l r0, @-r15
    sts.l pr, @-r15
    mov.l .L_steer_model_at, r1
    jsr @r1
    nop
    lds.l @r15+, pr
    mov r0, r4
    bra DAT_060353EE
    mov.l @r15+, r0
    .balign 4
.L_steer_model_at:
    .4byte steering_choice_steer_model
DAT_060353EE:
"""
# Slips a person could make while doing it
SLIPS = {
    'a rounding lost': ('    shlr16 r1\n    sub r1, r5\n    neg r5, r5\n', '    shlr16 r1\n    neg r5, r5\n'),
    'a limit the wrong way round': ('    cmp/gt r5, r6\n', '    cmp/gt r6, r5\n'),
    'a register that was in use': ('mov #3, r4\n    muls.w r4, r6', 'mov #3, r14\n    muls.w r14, r6'),
    'a third one too small': ('0x5556', '0x5555'),
    'a delay slot forgotten': ('    bra .L_06036130\n    nop\n', '    bra .L_06036130\n'),
}


def cleaned(slip=None):
    """The before's race.bin with that cave gone, and its labels."""
    race.before()
    text = open(os.path.join(race.OUT, 'race.s'), encoding='utf-8').read().replace('\t', '    ')
    new = IN_PLACE
    if slip:
        assert SLIPS[slip][0] in new
        new = new.replace(*SLIPS[slip], 1)
    for was, now in ((HOOK, new), (DEAD, '    .balign 4\n'), (CAVE, '    .balign 4\n'), (HOOK2, IN_PLACE2),
                     (CAVE2, '')):
        assert text.count(was) == 1, was
        text = text.replace(was, now)
    stem = os.path.join(race.OUT, f'cleaned{[None, *SLIPS].index(slip)}')
    open(stem + '.s', 'w', encoding='utf-8').write(text)
    for cmd in (['as', '-big', '-L', stem + '.s', '-o', stem + '.o'],
                ['ld', '-T', os.path.join(race.OUT, 'src', 'src', 'race', 'race.ld'), stem + '.o', '-o', stem + '.elf'],
                ['objcopy', '-O', 'binary', stem + '.elf', stem + '.bin']):
        subprocess.run([race.SH + cmd[0], *cmd[1:]], check=True)
    data = open(stem + '.bin', 'rb').read()
    labels = race.race_syms.elf_labels(stem + '.elf')
    # names of now for places the before has no label at: as far behind its last label as then
    old = {at: name for name, at in race.before()[1].items() if race.BASE <= at < race.END}
    last = {at: max(x for x in old if x <= at) for at in race.race_syms.NAMES}
    size = race.END - race.BASE
    assert len(data) <= size
    return data + bytes(size - len(data)), {label: labels[old[last[at]]] + at - last[at] for at, (_, label) in
                                           race.race_syms.NAMES.items()}
