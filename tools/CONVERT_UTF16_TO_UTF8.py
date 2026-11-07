#!/usr/bin/env python3
import os, codecs
base = os.path.expanduser("~/Documents/Aion8.4-Clean/client_data_bxml_converted/World")
out_base = os.path.expanduser("~/Documents/Aion8.4-Clean/client_data_utf8/World")
os.makedirs(out_base, exist_ok=True)
for fname in os.listdir(base):
    fpath = os.path.join(base, fname)
    if not os.path.isfile(fpath):
        continue
    try:
        # try reading as utf-8 first
        with open(fpath, 'rb') as f:
            data = f.read()
        # detect utf-16 BOM
        if data[:2] in (b'\xff\xfe', b'\xfe\xff'):
            text = data.decode('utf-16')
        else:
            # try utf-8, fallback utf-16
            try:
                text = data.decode('utf-8')
            except:
                text = data.decode('utf-16', errors='ignore')
        # write utf-8
        out_path = os.path.join(out_base, fname)
        with open(out_path, 'w', encoding='utf-8') as out:
            out.write(text)
        print(f"OK {fname} -> {len(text)} chars")
    except Exception as e:
        print(f"FAIL {fname}: {e}")

print("Done")
