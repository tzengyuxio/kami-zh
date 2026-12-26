#!/usr/bin/env python3
"""Write a blank 1.44 MB FAT12 floppy image.

    python3 tools/floppy.py OUT.img

The game wants real floppies in A: and B: (it reads the BPB), so the patcher
installs two of these; the DOSBox-X settings copy BDISK.VER onto A: at start.
"""
import struct
import sys

SECTORS = 2880

boot = b"\xeb\x3c\x90" + b"MSDOS5.0" + struct.pack(
    "<HBHBHHBHHHIIBBBI11s8s",
    512, 1, 1, 2, 224, SECTORS, 0xF0, 9, 18, 2, 0, 0,
    0, 0, 0x29, 0, b"NO NAME    ", b"FAT12   ")
fat = b"\xf0\xff\xff".ljust(9 * 512, b"\0")
image = boot.ljust(510, b"\0") + b"\x55\xaa" + fat + fat
with open(sys.argv[1], "wb") as f:
    f.write(image.ljust(SECTORS * 512, b"\0"))
