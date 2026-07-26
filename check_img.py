import os
import struct

def get_png_dimensions(filepath):
    with open(filepath, 'rb') as f:
        f.read(8)  # Skip PNG signature
        f.read(4)  # Skip IHDR chunk length
        f.read(4)  # Skip IHDR chunk type
        width = struct.unpack('>I', f.read(4))[0]
        height = struct.unpack('>I', f.read(4))[0]
        return width, height

files = [
    r'c:\Rager\zheji_app\images\icon\机票样式.png',
    r'c:\Rager\zheji_app\images\icon\票据.png'
]

for f in files:
    if os.path.exists(f):
        w, h = get_png_dimensions(f)
        print(f"{os.path.basename(f)}: {w}x{h}, ratio={w/h:.4f}")
    else:
        print(f"NOT FOUND: {f}")
