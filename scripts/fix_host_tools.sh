#!/usr/bin/env bash
# Replace twrp-5.1's 32-bit prebuilt host tools (won't run on a 64-bit-only
# modern host) with wrappers around the system 64-bit equivalents.
# Re-run after a fresh repo sync. No sudo / no system change.
set -e
HERE="$(cd "$(dirname "$0")/.." && pwd)"
M="$HERE/manifest"

wrap_bison() {
  local p="$M/prebuilts/misc/linux-x86/bison/bison"
  [ -f "$p" ] || { echo "skip bison: $p missing"; return; }
  if head -c4 "$p" | grep -q ELF; then
    file "$p" | grep -q "32-bit" || { echo "skip bison: already 64-bit/wrapped"; return; }
    mv -f "$p" "$p.orig32"
  elif head -n1 "$p" | grep -q '^#!'; then
    echo "skip bison: already a wrapper"; return
  fi
  cat > "$p" <<'EOF'
#!/usr/bin/env bash
# system bison; force its own data dir (ignore AOSP's bundled 2.x skeletons)
export BISON_PKGDATADIR=/usr/share/bison
exec /usr/bin/bison "$@"
EOF
  chmod +x "$p"
  echo "wrapped bison -> /usr/bin/bison"
}

wrap_bison
echo "host-tool fixups done"
