#!/usr/bin/env bash
# Grader-sim for coco-mademoiselle-copycat: snapshot the staged tree, extract
# it read-only, run main.ts TWICE as uid 65534 with a bare env and Node 22,
# into two different output dirs. Requires exit 0 both times and byte-identical
# output, plus the 1-800 char gate. Never chmods the output dir itself beyond
# the initial 777 on creation.
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
NODE_SRC="$HOME/workspace/make-fun/tools/node22"
NODE_DIR="/tmp/node22-sim"
if [ ! -x "$NODE_DIR/bin/node" ]; then
  rm -rf "$NODE_DIR"
  cp -r "$NODE_SRC" "$NODE_DIR"
fi
# Always open the tree up: uid 65534 runs as "other", so it needs a+rX
# even when the copy already exists from an earlier run.
chmod -R a+rX "$NODE_DIR"
NODE="$NODE_DIR/bin/node"
echo "node: $("$NODE" --version)"

TREE="$(cd "$REPO" && git write-tree)"
echo "staged tree: $TREE"

WORK="$(mktemp -d /tmp/coco-mademoiselle-copycat-sim-XXXXXX)"
# mktemp makes 0700; uid 65534 must be able to traverse into the work dir.
chmod 755 "$WORK"
trap 'chmod -R u+w "$WORK" 2>/dev/null || true; rm -rf "$WORK"' EXIT

mkdir -p "$WORK/repo"
(cd "$REPO" && git archive "$TREE" | tar -x -C "$WORK/repo")
find "$WORK/repo" -type d -exec chmod 0555 {} +
find "$WORK/repo" -type f -exec chmod 0444 {} +
echo "extracted read-only snapshot to $WORK/repo"

for i in 1 2; do
  OUT="$WORK/out$i"
  mkdir -p "$OUT"
  chmod 777 "$OUT"
  setpriv --reuid=65534 --regid=65534 --clear-groups \
    env -i MAKEFUN_OUTPUT_DIR="$OUT" \
    "$NODE" "$WORK/repo/main.ts"
  echo "run $i exit: $?"
done

if cmp -s "$WORK/out1/entry.txt" "$WORK/out2/entry.txt"; then
  echo "byte-identical: yes"
else
  echo "byte-identical: NO" >&2
  exit 1
fi
sha256sum "$WORK/out1/entry.txt" "$WORK/out2/entry.txt"
node -e "const s=require('fs').readFileSync(process.argv[1],'utf8'); console.log('chars:', s.length); if (s.length < 1 || s.length > 800 || !s.trim()) { console.error('GATE FAIL'); process.exit(1); } console.log('gate: pass')" "$WORK/out1/entry.txt"
echo "GRADER-SIM PASS"
