#!/usr/bin/env bash
# Fails if an upstream merge silently undid the GRIM branding layer. Run after every sync.
set -u; cd "$(git rev-parse --show-toplevel)"; fail=0
chk(){ if ! grep -q -- "$2" "$1" 2>/dev/null; then echo "BRAND CHECK FAILED: $1 lacks '$2'"; fail=1; fi; }
chk setup/lib/theme.ts '203;109;55'
chk README.md 'GRIM Agents'
chk assets/setup-splash.txt 'GRIMSTAC'
[ -f assets/nanoclaw-icon.png ] && cmp -s assets/nanoclaw-icon.png brand/out/mark-512.png || { echo "BRAND CHECK FAILED: assets/nanoclaw-icon.png is not the GRIMSTAC mark"; fail=1; }
[ $fail = 0 ] && echo "brand check ok"; exit $fail
