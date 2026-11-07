#!/usr/bin/env python3
"""
Aion 8.4 Game.dll DecryptTable extractor for Mac
Looks for known PAK decryption patterns in Game.dll
"""
import os, re, struct

dll_path = os.path.expanduser("~/Downloads/aion/bin64/Game.dll")
if not os.path.exists(dll_path):
    dll_path = os.path.expanduser("~/Downloads/Game.dll")

print(f"Reading {dll_path} ...")
data = open(dll_path,'rb').read()
print(f"Size: {len(data)//1024//1024} MB")

# Find version strings
vers = re.findall(rb"8\.\d+\.\d+\.\d+", data)
print(f"\nVersion strings found: {set(vers[:10])}")

# Find potential DecryptTable - in beyond-aion it's array of 256 bytes permutations
# Look for sequences with high entropy near "decrypt" keyword
hits=[]
for m in re.finditer(b"decrypt", data, re.I):
    off=m.start()
    ctx=data[max(0,off-200):off+500]
    # look for 256-byte table nearby with all bytes 0-255 permuted
    for i in range(len(ctx)-256):
        chunk=ctx[i:i+256]
        if len(set(chunk))>200:  # high entropy
            # check if it's permutation of 0-255
            if len(set(chunk))==256:
                hits.append((off, i, chunk.hex()[:64]))
                break

print(f"\nPossible decrypt tables near 'decrypt': {len(hits)}")
for h in hits[:5]:
    print(h)

# Find XTEA / Blowfish keys - 16 byte keys near "blowfish" "xtea" "key"
for keyword in [b"blowfish", b"xtea", b"crypt", b"packet"]:
    for m in re.finditer(keyword, data, re.I):
        off=m.start()
        snippet=data[off-100:off+200]
        # look for 16-byte high entropy block
        for j in range(0, len(snippet)-16, 4):
            chunk=snippet[j:j+16]
            if len(set(chunk))>=10 and not all(b==0 for b in chunk):
                if j>0 and j<150:
                    print(f"\nPossible key near {keyword.decode()} at 0x{off:X}: {chunk.hex()} ctx={snippet[j-20:j+36]}")
                    break

print("\n---")
print("For proper 8.4 PAK decryption use:")
print("  java -jar aion-geobuilder/target/geobuilder.jar ~/Downloads/aion")
print("It auto-detects DecryptTable from Game.dll, no need to extract manually")
