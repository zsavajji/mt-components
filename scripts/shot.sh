#!/usr/bin/env bash
# Screenshot the phone into shots/NAME.png, turned to portrait (n9shot gives a landscape PPM).
#   scripts/shot.sh NAME [landscape]
set -euo pipefail
cd "$(dirname "$0")/.."
PHONE=${PHONE:-n9}
mkdir -p shots
ssh -l user "$PHONE" 'DISPLAY=:0 /home/user/n9shot' 2>/dev/null > "shots/$1.ppm"
python3 - "shots/$1" "${2:-}" <<'PY'
import sys
from PIL import Image
im = Image.open(sys.argv[1] + ".ppm")
if sys.argv[2] != "landscape":
    im = im.transpose(Image.Transpose.ROTATE_270)
im.save(sys.argv[1] + ".png")
PY
rm "shots/$1.ppm"
echo "shots/$1.png"
