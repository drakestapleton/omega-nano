#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
OMC="${OMC:-$HOME/.local/bin/omc}"
[ -x "$OMC" ] || { echo "error: omc not found at $OMC" >&2; exit 2; }

mkdir -p bin
UNITS="om/sha2.om om/nano_state.om om/nano_fmt.om om/nano_refinery.om om/nano_infer.om om/nano_main.om"

{ printf 'target a64macos\nom2\n'; cat $UNITS; } | "$OMC" > bin/omega-nano-macos.tmp
chmod +x bin/omega-nano-macos.tmp
codesign --force --sign - bin/omega-nano-macos.tmp 2>/dev/null || true
mv -f bin/omega-nano-macos.tmp bin/omega-nano-macos

{ printf 'om2\n'; cat $UNITS; } | "$OMC" > bin/omega-nano-linux-arm64.tmp
chmod +x bin/omega-nano-linux-arm64.tmp
mv -f bin/omega-nano-linux-arm64.tmp bin/omega-nano-linux-arm64

{ printf 'target x86linux\nom2\n'; cat $UNITS; } | "$OMC" > bin/omega-nano-linux-x86_64.tmp
chmod +x bin/omega-nano-linux-x86_64.tmp
mv -f bin/omega-nano-linux-x86_64.tmp bin/omega-nano-linux-x86_64

echo "Built pure seeded OM-2 omega-nano binaries:"
for b in bin/omega-nano-macos bin/omega-nano-linux-arm64 bin/omega-nano-linux-x86_64; do
  sz=$(wc -c < "$b" | tr -d ' ')
  sha=$(shasum -a 256 "$b" | awk '{print $1}')
  kind=$(file -b "$b")
  printf "  %-30s %7s bytes  sha256=%s  (%s)\n" "$b" "$sz" "$sha" "$kind"
done
