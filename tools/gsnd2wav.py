#!/usr/bin/env python3
"""Convert GSND resources (Sound Driver FFSynthRec: mode.w=0, rate Fixed, 8-bit unsigned samples) to WAV."""
import sys, os, struct, wave
sys.path.insert(0, os.path.dirname(__file__))
from rsrc import macbinary, resources
src, outdir = sys.argv[1], sys.argv[2]
os.makedirs(outdir, exist_ok=True)
for rt, rid, rn, attr, rd in resources(macbinary(src)[4]):
    mode, rate = struct.unpack('>hI', rd[:6])
    hz = round(22254.5454 * rate / 65536)
    with wave.open(os.path.join(outdir, f'{rid}_{rn}.wav'), 'wb') as w:
        w.setnchannels(1); w.setsampwidth(1); w.setframerate(hz); w.writeframes(rd[6:])
    print(f'{rid:6d} {rn:32s} mode={mode} rate=0x{rate:08x} ({hz} Hz) {len(rd)-6} samples {((len(rd)-6)/hz):.2f}s')
