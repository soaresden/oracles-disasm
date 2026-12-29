"""Pack normal and tight dialogue into one localized MBC3 text table.

The two layouts have identical command streams. Only glyphs and line breaks
are combined. A dictionary phrase never contains another dictionary reference
or a command, so the existing text stack needs no additional levels.
"""
from collections import Counter
from difflib import SequenceMatcher
import re

# Pointers $f000-$ffff refer to the shared 4 KiB pool in fixed ROM.
SHARED = 0xf000
COMMAND = re.compile(rb'(\x00|[\x06-\x0f].)', re.S)
# Keep command parameters and literal escapes out of the dictionary.
BOUNDARY = re.compile(rb'(\x00|[\x06-\x0f\xfe\xff].)', re.S)
LAYOUT = ((1, 32), (32, 1), (32, 0x9f))


def combine(normal, tight):
    left, right = COMMAND.split(normal), COMMAND.split(tight)
    if left[1::2] != right[1::2]:
        raise ValueError('Tight wrapping changed a command')
    result = bytearray()
    for i, (a, b) in enumerate(zip(left, right)):
        if i % 2:
            result += a
            continue
        if any(c >= 0xfb or 2 <= c <= 5 for c in a):
            raise ValueError('Reserved glyph in MBC3 text')
        if a == b:
            result += a
            continue
        for kind, start, end, first, last in SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
            x, y = a[start:end], b[first:last]
            if kind == 'equal':
                result += x
            elif x == b' ' * len(x) and y == b'\x9f' * len(x):
                result += b'\xfd' * len(x)
            elif (x, y) == (b'\x01', b' '):
                result.append(0xfb)
            elif (x, y) == (b' ', b'\x01'):
                result.append(0xfc)
            else:
                for c in x:
                    result.extend((0xfe, c))
                for c in y:
                    result.extend((0xff, c))
    return bytes(result)


def parse(runs, words, short):
    """Minimum byte cost segmentation; ties favour a literal or shorter phrase."""
    trie = {}
    for word in words:
        node = trie
        for c in word:
            node = node.setdefault(c, {})
        node[None] = (word, 1 if word in short else 2)
    for run in runs:
        costs = [0] * (len(run) + 1)
        choices = [None] * len(run)
        for i in reversed(range(len(run))):
            costs[i] = costs[i+1] + 1
            node = trie
            for j in range(i, len(run)):
                node = node.get(run[j])
                if not node:
                    break
                if None in node:
                    word, cost = node[None]
                    if cost + costs[j+1] < costs[i]:
                        costs[i] = cost + costs[j+1]
                        choices[i] = word
        i = 0
        while i < len(run):
            token = choices[i] or run[i:i+1]
            yield token
            i += len(token)


def dictionary(runs, short_codes):
    long_codes = [i for i in range(1024) if i not in short_codes]
    # Prune in stages: discarded long phrases increase the value of their parts.
    counts = Counter(s[i:i+n] for s in runs for n in range(2, min(15, len(s))+1)
                     for i in range(len(s)-n+1))
    words = [w for w in counts if counts[w] >= 5]
    short = set(sorted(words, key=lambda w: counts[w]*(len(w)-1), reverse=True)[:len(short_codes)])
    for limit in (6000, 3000, 1700, 1100, len(long_codes)):
        hits = Counter(w for w in parse(runs, words, short) if len(w) > 1)
        frequent = [w for w, _ in hits.most_common(len(short_codes))]
        short = set(frequent)
        # Each long reference costs two bytes, plus the phrase, terminator and pointer once.
        long = sorted((w for w in hits if w not in short and len(w) > 2),
                      key=lambda w: hits[w]*(len(w)-2)-len(w)-3, reverse=True)[:limit]
        words = frequent + long
    codes = dict(zip(frequent, short_codes))
    codes.update(zip(long, long_codes))
    return codes


def expand(data, phrases, short_codes, tight):
    """Independent check of both layouts, including parameters that look like tags."""
    out = bytearray()
    it = iter(data)
    for c in it:
        if 2 <= c <= 5:
            out += expand(phrases[(c-2)*256 + next(it)], phrases, short_codes, tight)
        elif 6 <= c <= 15:
            out.extend((c, next(it)))
        elif c in short_codes:
            out += expand(phrases[c], phrases, short_codes, tight)
        elif 0xfb <= c <= 0xfd:
            out.append(LAYOUT[c-0xfb][tight])
        elif c >= 0xfe:
            literal = next(it)
            if c == 0xfe + tight:
                out.append(literal)
        else:
            out.append(c)
    return bytes(out)


def messages(groups, wrapped):
    # Unterminated strings fall through to the next record. Neither half
    # of such a chain may be moved to the fixed-bank pool.
    previous_ended = True
    for group in wrapped.values():
        originals = groups[group.index].textStructs
        if len(originals) != len(group.textStructs):
            raise ValueError('Mismatched text count in group %02x' % group.index)
        for normal, tight in zip(originals, group.textStructs):
            if normal.names != tight.names or normal.indices != tight.indices:
                raise ValueError('Mismatched text IDs: ' + normal.getPrimaryName())
            ended = normal.terminated and tight.terminated
            yield normal, tight, combine(normal.data, tight.data), previous_ended and ended
            previous_ended = ended


def pack(groups, wrapped, other, other_wrapped):
    here = list(messages(groups, wrapped))
    there = list(messages(other, other_wrapped))
    # Bank zero is identical in both games. Reserve the union of actual
    # glyphs (including rare accents), never command argument bytes.
    used = {c for normal, _, _, _ in here + there
            for run in COMMAND.split(normal.data)[::2] for c in run}
    short_codes = [i for i in range(0x7b, 0xfb) if i not in used]
    with open('build/cartTokens.bin', 'wb') as f:
        f.write(bytes(int(i in short_codes) for i in range(256)))

    # A shared record contains literal layout markers, not references to
    # either game's private dictionary. Sort to give both links the same pool.
    common = {s for _, _, s, movable in here if movable} & {
        s for _, _, s, movable in there if movable}
    offsets, pool = {}, bytearray()
    for s in sorted(common, key=lambda s: (-len(s), s)):
        if len(pool) + len(s) <= 0x10000 - SHARED:
            offsets[s] = SHARED + len(pool)
            pool += s
    with open('build/cartShared.bin', 'wb') as f:
        f.write(pool)
    shared = {}
    entries = []
    for normal, tight, s, movable in here:
        if movable and s in offsets:
            for name in normal.names:
                shared[name] = offsets[s]
            normal.compressedData = b''
            for mode, expected in enumerate((normal, tight)):
                if expand(s, {}, short_codes, mode) != expected.data:
                    raise ValueError('Shared text mismatch: ' + normal.getPrimaryName())
        else:
            entries.append((normal, tight, BOUNDARY.split(s)))
    runs = [s for _, _, parts in entries for s in parts[::2] if s]
    codes = dictionary(runs, short_codes)
    phrases = {v:k for k, v in codes.items()}
    for i in range(4):
        for entry in groups[i].textStructs:
            index = i*256 + entry.indices[0]
            entry.data = phrases.get(index, b'') + b'\x00'
    tokens = iter(parse(runs, codes, {phrases[i] for i in short_codes}))
    for normal, tight, parts in entries:
        data = bytearray()
        for i, part in enumerate(parts):
            if i % 2:
                data += part
                continue
            remaining = len(part)
            while remaining:
                word = next(tokens)
                remaining -= len(word)
                if len(word) == 1:
                    data += word
                elif codes[word] in short_codes:
                    data.append(codes[word])
                else:
                    data.extend((2 + (codes[word] >> 8), codes[word] & 255))
        for mode, expected in enumerate((normal, tight)):
            if expand(data, phrases, short_codes, mode) != expected.data:
                raise ValueError('Text mismatch: ' + normal.getPrimaryName())
        normal.compressedData = data
    print('MBC3: %d text records checked in both layouts; %d shared (%d bytes), %d short codes'
          % (len(here), len(offsets), len(pool), len(short_codes)))
    return shared
