#!/usr/bin/env bash
# Publish an image to the SIP email media repo and print its permanent public URL.
# Usage: scripts/publish.sh <image-file> <folder: alerts|newsletters|events|graphics> [new-name]
# Images are resized to 1200px wide JPEG (good for 600px emails on retina screens).
set -euo pipefail
src="$1"; folder="$2"; name="${3:-$(basename "${src%.*}")}"
year="$(date +%Y)"
dest="$folder/$year/$name.jpg"
cd "$(dirname "$0")/.."
mkdir -p "$folder/$year"
python3 - "$src" "$dest" <<'PY'
import sys
from PIL import Image
im = Image.open(sys.argv[1]).convert("RGB")
im.thumbnail((1200, 1200))
im.save(sys.argv[2], quality=82, optimize=True, progressive=True)
PY
git add "$dest"
git commit -m "Add $dest"
git push origin main
echo "https://raw.githubusercontent.com/SIP-Arts-Foundation-Inc/sip-email-media/main/$dest"
