#!/usr/bin/env bash
# Restore the site's photos and favicon before `next build`.
#
# This repository was published through a text-only API, so the photos are not
# committed here as full files. They are stored as base64 text chunks on
# paste.rs; every chunk is listed below together with SHA-256 checksums.
#
# Two modes:
#   1. Local:  if assets-b64/<b64 file> exists in the repo, it is used directly.
#   2. Net:    the chunks are downloaded, concatenated, checksum-verified and
#              decoded into public/images/ and app/favicon.ico.
#
# The script fails loudly (non-zero exit) if any checksum does not match,
# so a broken image can never reach a deployment silently.
set -euo pipefail
cd "$(dirname "$0")/.."

UA="lanjaron-site-build"

# portable base64 decode + sha256 (Linux / macOS)
if base64 -d </dev/null >/dev/null 2>&1; then B64D="base64 -d"; else B64D="base64 -D"; fi
if command -v sha256sum >/dev/null 2>&1; then SHA256="sha256sum"; else SHA256="shasum -a 256"; fi

fetch() { # $1=url -> stdout
  curl -fsSL -m 180 -A "$UA" --retry 3 --retry-delay 5 --retry-all-errors "$1"
}

check() { # $1=file $2=expected sha256 $3=label
  local got
  got=$($SHA256 "$1" | cut -d' ' -f1)
  if [ "$got" != "$2" ]; then
    echo "ERROR: checksum mismatch for $3 (got $got, expected $2)" >&2
    exit 1
  fi
}

restore() { # $1=b64name $2=target $3=b64sha $4=webpsha  rest=chunk urls
  local b64name="$1" target="$2" b64sha="$3" webpsha="$4"; shift 4
  local urls=("$@")
  local tmp
  tmp="$(mktemp)"
  if [ -f "assets-b64/$b64name" ]; then
    echo "  $b64name: using local copy from assets-b64/"
    cat "assets-b64/$b64name" > "$tmp"
  else
    echo "  $b64name: fetching ${#urls[@]} chunk(s) from paste.rs"
    for u in "${urls[@]}"; do
      fetch "$u" >> "$tmp"
      sleep 1
    done
  fi
  check "$tmp" "$b64sha" "$b64name (base64 text)"
  $B64D "$tmp" > "$target"
  check "$target" "$webpsha" "$target"
  rm -f "$tmp"
  echo "  restored $target"
}

mkdir -p public/images
echo "Restoring images..."
restore buffet.webp.b64            public/images/buffet.webp \
  a59c9522e2058b627473cdcd9a802e7c1302a2615751d330f1f96f38a3d9476c \
  8125049ef5a6c117e8471b1a735c6bfcb2c94b007e52ee3353d191876a6a92df \
  https://paste.rs/MhDmd https://paste.rs/79SDC
restore opera.webp.b64             public/images/opera.webp \
  b7e41dd4212a689fbe094a20762267de76f0037bdf8e6e4eaae7555023ad8a38 \
  4befd3699b7d907225b185463a99ded06dacff3cf83e63bde1815d7c2a028342 \
  https://paste.rs/pKnRP https://paste.rs/bzH4A
restore douceurs.webp.b64          public/images/douceurs.webp \
  c543a88b9a322479022ce99a9a59e33a8af77e7e4db84ba68ac15c46d035aaff \
  0272de145b898b043ac94b7834942e82991382ace0e76105b517e0a9478d970b \
  https://paste.rs/4FU6P https://paste.rs/wOKdF
restore pastilla-prestige.webp.b64 public/images/pastilla-prestige.webp \
  91b106f704d38ef4db765fffcfc20ab3cde18702e5973c96b185a1f24688ac17 \
  4b24758340830b365d25ebff8474b759e0056c798335627051a6de9bebf704d9 \
  https://paste.rs/UiDRe https://paste.rs/bA8Ry
restore hero.webp.b64              public/images/hero.webp \
  633cce69be52a200976841bbf7f937c6b6d645082c43da1e3297a88185540981 \
  8a6271a26ddc93b05e83b5297acffba41b634a8dc12f377c38b226c2fe3ca5d2 \
  https://paste.rs/LgQDd https://paste.rs/nidhp https://paste.rs/DICTl
restore ftour.webp.b64             public/images/ftour.webp \
  67f97fd56c738dc5438fb5b223252e58f2933a7acc8d8664f97fd20d63bc9790 \
  d4dd3d5eecc4e227d7e3f1896402634916a28352de29935017a855d0aef0a888 \
  https://paste.rs/IMYnp https://paste.rs/2ZRvL https://paste.rs/L8dhe
restore fondant.webp.b64           public/images/fondant.webp \
  1ea67cb0e358855d48cc10535513383c422e430850d179c1a7fedfe178e8f616 \
  b89423ab76e099702e4f32ad04dab4cb6177085a674b61841fbd88ca4db9066b \
  https://paste.rs/rlaRV
restore favicon.ico.b64            app/favicon.ico \
  860a02a4bdbae147185ece52ca78277d3bbabe58ccfd65109e04f49c93bf66ca \
  c28fdd2a4f31e2dc64f653962286da5c82a4cdfc518b242d32812c624e9a19a4 \
  https://paste.rs/peqHw
echo "Done."
