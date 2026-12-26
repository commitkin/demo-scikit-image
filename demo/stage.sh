#!/bin/sh
set -eu
echo '48a64c25c6da000ffdb5fcc34ebafe9ba3b1c9b61d7984ea7ca6dc54f9312dfa  src/_skimage2/data/foo3x5x4indexed.png' | sha256sum --check
cp /opt/build/src/_skimage2/_shared/*.so src/_skimage2/_shared/
ln -s src/_skimage2 src/skimage src/skimage2 .
python -c 'import PIL, sys, platform
from PIL import Image
from pathlib import Path
from _skimage2.io._plugins import pil_plugin
print(sys.version, platform.machine(), "Pillow", PIL.__version__, PIL.__file__)
assert Path(PIL.__file__).is_relative_to(sys.prefix)
assert Path(pil_plugin.__file__).resolve() == Path("src/_skimage2/io/_plugins/pil_plugin.py").resolve()
with Image.open("src/_skimage2/data/foo3x5x4indexed.png") as png:
    print("palette", png.palette.mode, "metadata key", "transparency" in png.info, "has_transparency_data", png.has_transparency_data)
    print("decoded shape", pil_plugin.pil_to_ndarray(png).shape)'
