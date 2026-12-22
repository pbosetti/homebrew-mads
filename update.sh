#!/usr/bin/env bash
# Usage: ./update.sh vX.Y.Z         -- point Formula/mads.rb at a released MADS tag.
#        ./update.sh vX.Y.Z normii  -- point Casks/normii.rb at a released Normii tag.
set -euo pipefail
tag="${1:?usage: $0 vX.Y.Z [normii]}"
cd "$(dirname "$0")"
if [ "${2:-mads}" = normii ]; then
  url="https://github.com/pbosetti/Normii/releases/download/${tag}/Normii-${tag}.dmg"
  sha=$(curl -fsSL "$url" | shasum -a 256 | cut -d' ' -f1)
  sed -i '' -E "s|^  version .*|  version \"${tag#v}\"|; s|^  sha256 .*|  sha256 \"${sha}\"|" Casks/normii.rb
  echo "Casks/normii.rb -> ${tag} (${sha})"
  exit
fi
asset="Mads-${tag}-Darwin-universal.tar.gz"
url="https://github.com/pbosetti/MADS/releases/download/${tag}/${asset}"
sha=$(curl -fsSL "$url" | shasum -a 256 | cut -d' ' -f1)
sed -i '' -E "s|^  url .*|  url \"${url}\"|; s|^  sha256 .*|  sha256 \"${sha}\"|" Formula/mads.rb
echo "Formula/mads.rb -> ${tag} (${sha})"
