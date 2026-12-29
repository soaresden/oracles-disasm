#!/usr/bin/env python3
"""CART_MBC3: packs both games in a 2 MiB MBC3 rom.

Usage: packCart2MiB.py <ages.gbc> <seasons.gbc> <ages.sym> <out.gbc> <ages.log> <seasons.log>
Each game keeps its own bank numbers; a bank that is the same in both games is stored
once, and cartBankTable (bank 0) gives the place of each one. Also writes <out>.map
(one line per bank: game, bank of the game, bank of the rom).
"""
from collections import Counter
import re
import sys

BANK, MAX = 0x4000, 0x80


def fail(text):
    raise SystemExit('ERROR: ' + text)


ages, seasons = (open(p, 'rb').read() for p in sys.argv[1:3])
m = re.search(r'^00:([0-9a-f]{4}) cartBankTable$', open(sys.argv[3]).read(), re.M)
table = int(m[1], 16) if m else fail('no cartBankTable: not built with CART_MBC3')
diff = [i for i in range(BANK) if ages[i] != seasons[i] and i not in (0x14e, 0x14f)]
if diff or table & 0xff:
    fail('bank 0 differs (%s) or table not aligned (%04x)' % (' '.join('%04x' % i for i in diff[:16]), table))

# One final virtual text bank per game may spill into free 256-byte pages.
# The text table itself stays in $43, so pointer reads are unchanged.
SPILL = (0x4a, 0x48)
PAGE = 256
banks = {}      # {(game, bank): content}
for game, data in enumerate((ages, seasons)):
    for bank in range(1, len(data) // BANK):
        content = data[bank * BANK:(bank + 1) * BANK]
        if not content.strip(b'\x00') or not content.strip(b'\xff'):
            continue
        if bank == SPILL[game]:
            continue
        if bank > SPILL[game]:
            fail('unexpected data beyond the last text bank: $%02x' % bank)
        banks[game, bank] = content

needed = len(set(banks.values())) + 1
if needed > MAX:
    fail('doesn\'t fit in 2 MiB: %d banks needed, %d available' % (needed, MAX))

# vblankDmaFunction writes the bank of the queue to both the rom bank and SVBK registers,
# so banks 1-7 (which may be wram banks there) must keep their lower 3 bits in the rom.
rom, place, mapping, free = {0: ages[:BANK]}, {}, {}, list(range(1, MAX))
for game, bank in sorted(banks, key=lambda k: (k[1] >= 8, k)):
    content = banks[game, bank]
    if content not in place:
        same = [i for i in free if i % 8 == bank % 8]
        if not free or (bank < 8 and not same):
            fail('doesn\'t fit in 2 MiB')
        place[content] = bank if bank in free else (same or free)[0]
        free.remove(place[content])
        rom[place[content]] = content
    mapping[game, bank] = place[content]
    if bank < 8 and mapping[game, bank] % 8 != bank:
        fail('bank $%02x: lower bits not kept' % bank)
print('%d banks of the games in %d of %d banks' % (len(mapping) + 1, len(rom), MAX))

out = bytearray(b''.join(rom.get(i, b'\xff' * BANK) for i in range(MAX)))
for (game, bank), where in mapping.items():
    out[table + game * 0x80 + bank] = where

# Only use whole pages reported free by this link, never a scan for zeroes.
# Shared physical banks must remain identical for both games.
copies = Counter(mapping.values())
for game, data in enumerate((ages, seasons)):
    log = open(sys.argv[5 + game]).read()
    holes = re.findall(r'Free space at \$([0-9a-f]+)-\$([0-9a-f]+)', log, re.I)
    if not holes or 'MEM_INSERT: Overwrite' in log:
        fail('missing or unsafe linker map for game %d' % game)
    slots = []
    start = SPILL[game] * BANK
    end = start + BANK
    for first, last in holes:
        first, last = int(first, 16), int(last, 16) + 1
        if first <= end <= last:
            end = max(start, first)
        for pos in range((first + PAGE - 1) // PAGE * PAGE, min(last, 0x43 * BANK) - PAGE + 1, PAGE):
            bank, offset = divmod(pos, BANK)
            dest = mapping.get((game, bank))
            if dest and copies[dest] == 1:
                slots.append((bank, offset, dest * BANK + offset))
    count = (end - start + PAGE - 1) // PAGE
    if count > len(slots):
        fail('game %d needs %d text pages, only %d available' % (game, count, len(slots)))
    print('%s: %d spill pages in %d free pages' % (('ages', 'seasons')[game], count, len(slots)))
    for i, (bank, offset, dest) in enumerate(slots[:count]):
        page = table + 0x100 + game * 0x80 + 2 * i
        out[page:page+2] = bytes((bank, 0x40 + offset // PAGE))
        src = start + i * PAGE
        out[dest:dest+PAGE] = data[src:src+PAGE]

out[0x147], out[0x148] = 0x13, 0x06      # MBC3+RAM+BATTERY, 2 MiB
out[0x14d] = (-sum(out[0x134:0x14d]) - 25) & 0xff
out[0x14e:0x150] = b'\0\0'
out[0x14e:0x150] = (sum(out) & 0xffff).to_bytes(2, 'big')
open(sys.argv[4], 'wb').write(out)
with open(sys.argv[4] + '.map', 'w') as f:
    for (game, bank), where in sorted(mapping.items()):
        f.write('%s %02x %02x\n' % (('ages', 'seasons')[game], bank, where))
print('->', sys.argv[4], len(out))
