#!/usr/bin/env bash
# Fails if a file under lib/features/*/views/ imports a repository or supabase_flutter.
# Usage: bash scripts/check_layers.sh [lib_dir]
set -u
LIB="${1:-apps/app/lib}"
[ -d "$LIB" ] || { echo "no such directory: $LIB"; exit 2; }

bad=$(find "$LIB" -path '*/views/*' -name '*.dart' -print0 2>/dev/null \
  | xargs -0 -r grep -nE "import .*(repositories/|supabase_flutter)" 2>/dev/null)

if [ -n "$bad" ]; then
  echo "Layer violation: a View must not import a repository or supabase_flutter:"
  echo "$bad"
  exit 1
fi
echo "layers ok"
