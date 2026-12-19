#!/usr/bin/env bash
# Vysází životopis do všech kombinací varianta × jazyk. Linuxový protějšek
# build.ps1; stejná matice, stejné názvy výstupů, stejné přepínače typstu.
#
# Veřejné varianty jdou do public/assets/resume/ — tedy tam, kam už odkazuje
# hero.cvUrl v src/data/content.ts. Cílené životopisy (--target) jdou do
# cv/out/, což je mimo git i mimo web.
#
#   ./cv/build.sh                                # všech 8 PDF
#   ./cv/build.sh --variant gis --lang en --open
#   ./cv/build.sh --png
#   ./cv/build.sh --target cv/targeted/acme.typ --lang en
set -euo pipefail

CV_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$CV_ROOT")"
PUBLIC_OUT="$REPO_ROOT/public/assets/resume"
PRIVATE_OUT="$CV_ROOT/out"
ENTRY="$CV_ROOT/cv.typ"

VARIANTS=()
LANGS=()
TARGET=""
PNG=0
OPEN=0

while [ $# -gt 0 ]; do
  case "$1" in
    --variant|-v) VARIANTS+=("$2"); shift 2 ;;
    --lang|-l)    LANGS+=("$2");    shift 2 ;;
    --target|-t)  TARGET="$2";      shift 2 ;;
    --png)        PNG=1;            shift ;;
    --open|-o)    OPEN=1;           shift ;;
    -h|--help)    sed -n '2,14p' "${BASH_SOURCE[0]}"; exit 0 ;;
    *) echo "neznámý přepínač '$1'" >&2; exit 2 ;;
  esac
done

[ ${#VARIANTS[@]} -eq 0 ] && VARIANTS=(general ai geoai gis academic)
[ ${#LANGS[@]} -eq 0 ] && LANGS=(cz en)

for v in "${VARIANTS[@]}"; do
  case "$v" in
    general|ai|geoai|gis|academic) ;;
    *) echo "neznámá varianta '$v'; k dispozici: general ai geoai gis academic" >&2; exit 2 ;;
  esac
done
for l in "${LANGS[@]}"; do
  case "$l" in cz|en) ;; *) echo "neznámý jazyk '$l'; k dispozici: cz en" >&2; exit 2 ;; esac
done

# ── typst ───────────────────────────────────────────────────────────────────
# Instalace bez sudo končí v ~/.local/bin, což v neinteraktivním shellu nemusí
# být v PATH — proto fallback.
TYPST="$(command -v typst || true)"
[ -z "$TYPST" ] && [ -x "$HOME/.local/bin/typst" ] && TYPST="$HOME/.local/bin/typst"
if [ -z "$TYPST" ]; then
  echo "typst nenalezen. Nainstaluj:" >&2
  echo "  curl -sL https://github.com/typst/typst/releases/latest/download/typst-x86_64-unknown-linux-musl.tar.xz | tar xJ -C /tmp" >&2
  echo "  install -Dm755 /tmp/typst-x86_64-unknown-linux-musl/typst ~/.local/bin/typst" >&2
  exit 1
fi
echo "typst: $TYPST"
"$TYPST" --version

mkdir -p "$PUBLIC_OUT" "$PRIVATE_OUT"

EXT=pdf
[ "$PNG" -eq 1 ] && EXT=png

built=0
total=0
first=""
failed=()

build_one() {
  local variant="$1" lang="$2" out="$3"; shift 3
  local label; label="$(basename "$out")"
  total=$((total + 1))
  printf -- '-> %-40s' "$label"

  local args=(compile --root "$REPO_ROOT"
              --input "variant=$variant" --input "lang=$lang"
              # Jen fonty zabudované v binárce (Libertinus Serif). Bez toho by
              # sazba dopadla jinak na jiném stroji.
              --ignore-system-fonts)
  [ "$PNG" -eq 1 ] && args+=(--format png --ppi 150)
  args+=("$@" "$ENTRY" "$out")

  if "$TYPST" "${args[@]}"; then
    built=$((built + 1))
    [ -z "$first" ] && first="$out"
    if [ "$PNG" -eq 1 ]; then
      echo "  ok"
    else
      echo "  ok  $(( ($(stat -c%s "$out") + 512) / 1024 )) KB"
    fi
  else
    echo "  CHYBA"
    failed+=("$label")
  fi
}

if [ -n "$TARGET" ]; then
  target="$(cd "$(dirname "$TARGET")" && pwd)/$(basename "$TARGET")"
  [ -f "$target" ] || { echo "soubor '$TARGET' neexistuje" >&2; exit 1; }
  slug="$(basename "$target" .typ)"
  for l in "${LANGS[@]}"; do
    name="Petr_Mikeska_CV_${slug}"
    [ "$l" = en ] && name="${name}_en"
    [ "$PNG" -eq 1 ] && name="${name}_{p}"
    build_one targeted "$l" "$PRIVATE_OUT/${name}.${EXT}" --input "targeted-file=$target"
  done
else
  for v in "${VARIANTS[@]}"; do
    for l in "${LANGS[@]}"; do
      name="Petr_Mikeska_CV"
      [ "$v" != general ] && name="${name}_${v}"
      [ "$l" = en ] && name="${name}_en"
      [ "$PNG" -eq 1 ] && name="${name}_{p}"
      build_one "$v" "$l" "$PUBLIC_OUT/${name}.${EXT}"
    done
  done
fi

echo
echo "hotovo $built / $total"
if [ ${#failed[@]} -gt 0 ]; then
  echo "selhalo: ${failed[*]}" >&2
  exit 1
fi
[ "$OPEN" -eq 1 ] && [ -n "$first" ] && xdg-open "$first" >/dev/null 2>&1 &
exit 0
