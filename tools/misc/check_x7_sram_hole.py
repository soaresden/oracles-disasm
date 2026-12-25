#!/usr/bin/env python3
"""Check that the code copied to cartridge RAM leaves $BC00-$BDFF empty.

After a save state is saved or loaded, the EverDrive GB X7 (OS 1.06) maps its own
registers over that range in every SRAM bank, so nothing the game runs or reads may be there.
The SRAM code is ROM bank $41 of each game, copied to SRAM bank 1 at $A000.

Usage (after building): python3 tools/misc/check_x7_sram_hole.py ages.gbc seasons.gbc
"""
import sys

ok = True
for path in sys.argv[1:]:
    rom = open(path, 'rb').read()
    bank = rom[0x41 * 0x4000:0x42 * 0x4000]
    hole = bank[0x1c00:0x1e00]
    used = [i for i, b in enumerate(hole) if b not in (0x00, 0xff)]
    sym = path.rsplit('.', 1)[0] + '.sym'
    labels = []
    for line in open(sym):
        parts = line.split()
        if len(parts) == 2 and parts[0].startswith('41:'):
            addr = int(parts[0][3:], 16)
            if 0xbc00 <= addr < 0xbe00 and not parts[1].startswith('_sizeof'):
                labels.append('%s %04x' % (parts[1], addr))
    if used or labels:
        ok = False
        print('%s: $BC00-$BDFF is not empty: %d bytes, labels %s' % (path, len(used), labels[:5]))
    else:
        print('%s: $BC00-$BDFF empty' % path)
sys.exit(0 if ok else 1)
