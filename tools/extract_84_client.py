#!/usr/bin/env python3
# Extract Aion 8.4 Gameforge client PAKs for server
import os, struct, zlib

client_root = os.path.expanduser("~/Downloads/aion")
out_root = os.path.expanduser("~/Downloads/aion_extracted")

def le32(b,p):
    return b[p] | (b[p+1]<<8) | (b[p+2]<<16) | (b[p+3]<<24)

def inflate(data, csize, usize):
    for nowrap in (True, False):
        try:
            d = zlib.decompressobj(-15 if nowrap else 15)
            out = d.decompress(data)
            if len(out)==usize or True:
                # try
                if len(out)>=usize:
                    return out[:usize]
        except:
            pass
    # try raw inflate
    try:
        return zlib.decompress(data)
    except:
        return None

def extract_pak(pak_path, out_dir):
    print(f"\n=== {pak_path} ===")
    try:
        b = open(pak_path,'rb').read()
    except Exception as e:
        print(f"  FAIL read: {e}")
        return 0
    pos=0
    count=0
    while pos+30 <= len(b):
        if not (b[pos]==0xAF and b[pos+1]==0xB4 and b[pos+2]==0xFC and b[pos+3]==0xFB):
            pos+=1
            continue
        csize=le32(b,pos+18)
        usize=le32(b,pos+22)
        nlen=le32(b,pos+26)
        if nlen<=0 or nlen>500 or pos+30+nlen+csize>len(b):
            pos+=1
            continue
        try:
            name=b[pos+30:pos+30+nlen].decode('utf-8')
        except:
            pos+=1
            continue
        if not all(32 <= ord(c) <= 126 or c in '/\\._-' for c in name):
            pos+=1
            continue
        dstart=pos+30+nlen
        raw=None
        if csize==0 or csize==usize:
            raw=b[dstart:dstart+usize]
        else:
            raw=inflate(b[dstart:dstart+csize], csize, usize)
        if raw is None:
            pos=dstart+csize
            continue
        out_path=os.path.join(out_dir, name.replace('/', os.sep))
        os.makedirs(os.path.dirname(out_path), exist_ok=True)
        try:
            open(out_path,'wb').write(raw)
            count+=1
            if count%200==0:
                print(f"  {count} files...")
        except Exception as e:
            print(f"  FAIL write {name}: {e}")
        pos=dstart+csize
    print(f"  Extracted {count} files from {os.path.basename(pak_path)}")
    return count

if not os.path.exists(client_root):
    print(f"Client not found at {client_root}")
    exit(1)

os.makedirs(out_root, exist_ok=True)

total=0
for root,dirs,files in os.walk(client_root):
    for f in files:
        if f.lower().endswith('.pak'):
            fp=os.path.join(root,f)
            total+=extract_pak(fp, out_root)

print(f"\nDONE. Total files extracted: {total}")
print(f"Output: {out_root}")
print("Check for:")
print(f"  {out_root}/Data/Items/  -> item_data")
print(f"  {out_root}/Data/Skills/ -> skill_data")
print(f"  {out_root}/models.mesh")
