"""What the race program does otherwise than the before on purpose. Two are in the driving: Max's and the secret car's slide.

The proof takes these places back to what the before has, in memory, and holds everything else to the before.
Each is known by its bytes, so one more change in the same place is a failure. The drives run the program as
it is, with these changes in it.
"""
import re
import struct

from proof import race

# (label, bytes past it, the before's, this program's, why). {label}: that label's address; {bra label}: the
# branch there, from the place's start.
CHANGES = (
    ('.L_sector_lookup_0602AEFC', 0, '{camera_block}', '{sector_fallback_sector_lookup}',
     'two players: a camera off the course\'s map gets a sector'),
    ('sector_fallback_sector_lookup', 0, '''
        4f22 d020 400b 0009 e060 00de 2008 8b36 54d8 55da d11d 6112 6212 5311 321c 331c 73d1 d61b ec30 5721 5825
        378c 4721 5822 5926 389c 4821 6973 3948 4911 8900 699b 6a83 3a58 4a11 8900 6aab 39ac 3962 8902 6693 6b73
        6183 32cc 3232 8be4 7ff4 2fb2 1f12 6ef3 d007 400b 0009 7f0c e060 00de 2008 8b04 de04 6ee2 d002 400b 0009
        4f26 000b 0009 {camera_block} {CAMERA_CAR} {SECTOR_MAP} 7fff ffff''', '''
        4f22 d021 400b 0009 e060 00de 2008 8b38 54d8 55da d11e 6112 6212 5711 321c 371c 6376 2338 89fc 331c e6ff
        ec30 5721 5825 378c 4721 5822 5926 389c 4821 6973 3948 4911 8900 699b 6a83 3a58 4a11 8900 6aab 39ac 3962
        8902 6693 6b73 6183 32cc 3232 8be4 7ff4 2fb2 1f12 6ef3 d007 400b 0009 7f0c e060 00de 2008 8b03 de04 d002
        400b 6ee2 4f26 000b 0009 {camera_block} {CAMERA_CAR} {SECTOR_MAP}''',
     'the nearest sector is looked for among the course\'s sectors, not past the last'),
    # The computer's cars, stepped while the slave still draws (src/race/ai/ai_early.s): all of it goes through these
    # four pointers. tools/same_race.py shows that the cars drive the same.
    ('.L_pool_06029F4C', 0, '{main_wait_slave}', '{ai_early_course_wait}',
     'one player: the master goes on when it has drawn its part of the course'),
    ('.L_ai_early_frame_end_at', 0, '{main_wait_slave}', '{ai_early_frame_end}',
     'one player: the master steps computer\'s cars while it waits for the slave\'s drawing'),
    ('.L_pool_0603E33C', 0, '{main_run_on_slave}', '{ai_early_start_slave}',
     'one player: the slave gets its cars once it has drawn'),
    ('.L_ai_cars_step_0603FC38', 0, '{ai_cars_step}', '{ai_early_task_step}',
     'one player: the task does what is left of the cars\' step'),
    # The search through a map square's pieces of ground. tools/ground_split.py and the drives show that it finds the
    # same ones; CCE's test of a piece still has the last word, and is in the proof.
    ('ground_find', 0x2C, '{bra ground_find_in_list}', '{bra ground_find_near}',
     'the piece of ground under a point is looked for in cut squares (src/race/course/ground_find_near.s)'),
    # The only changes in the driving, one car's byte each (docs/driving_model.md, the secret car's steering).
    ('DAT_0604D258', 2, '0002', '0202', 'Max slides as the Hornet does, with no lag'),
    ('DAT_0604D258', 8, '0002', '0202', 'the secret car slides as the Hornet does, with no lag'),
    # The save's extra part made room for a longer list of the disc's files (src/shared.s, DISC_DIRECTORY).
    ('.L_pool_steering_choice_sm_choice', 0, '002f e7c0', '002f d740', 'the STEERING choice is kept in another place'),
    ('.L_pool_edit_keys_ef_layouts', 0, '002f e7c2', '002f d742', 'the EDIT layouts are kept in another place'),
)

DRIVING = {('DAT_0604D258', 2): 0x0604D25A, ('DAT_0604D258', 8): 0x0604D260}      # the ones of them that are in the driving: where the before has the place

GALLOP, GRIP_STEP = 1, 0x06037028      # its number; where the before has the step of every car's grip limits but the Hornet's kind


def spelled(text, labels, at):
    text = re.sub(r'\{bra (\w+)\}', lambda m: struct.pack('>H', 0xA000 | (labels[m[1]] - at - 4) // 2 & 0xFFF).hex(), text)
    words = re.sub(r'\{(\w+)\}', lambda m: struct.pack('>I', labels[m[1]]).hex(), text)
    return bytes.fromhex(''.join(words.split()))


def places(new, labels):
    """(address, bytes) of each change that is in new."""
    out = []
    for label, past, _, now, _ in CHANGES:
        at = labels[label] + past
        now = spelled(now, labels, at)
        if new[at - race.BASE:at - race.BASE + len(now)] == now:
            out.append((at, len(now)))
    return out


def take_back(new, labels):
    """(new with the changes taken back, why each was made, what is wrong). A change that isn't in new is no
    fault: the proof then holds that place to the before as it is."""
    out, whys, bad = bytearray(new), [], []
    for label, past, before, now, why in CHANGES:
        try:
            at = labels[label] + past
            was, now = spelled(before, labels, at), spelled(now, labels, at)
            at -= race.BASE
        except KeyError as e:
            bad.append(f'{e.args[0]} is gone')
            continue
        assert len(was) == len(now), label
        have = new[at:at + len(now)]
        if have == now:
            out[at:at + len(now)] = was
            whys.append(why)
        elif have != was:
            bad.append(f'{label}+{past:X}: neither the before\'s nor the change written down here')
    return bytes(out), whys, bad


def driving_put_in(before, car=None):
    """The before with DRIVING's changes in it, for the drives to hold this program to. car: the Gallop's drives have
    its quicker grip limits too, which src/race/car/grip_filter.s gives to it alone (rewritten.py)."""
    out = bytearray(before)
    if car == GALLOP:
        at = GRIP_STEP - race.BASE
        assert out[at:at + 4] == bytes.fromhex('00000ac8')
        out[at:at + 4] = bytes.fromhex('000015ce')
    for label, past, was, now, _ in CHANGES:
        if (label, past) in DRIVING:
            at = DRIVING[label, past] - race.BASE
            was, now = spelled(was, {}, 0), spelled(now, {}, 0)
            assert out[at:at + len(was)] == was, label
            out[at:at + len(now)] = now
    return bytes(out)
