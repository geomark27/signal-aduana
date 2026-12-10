#!/usr/bin/env bash
# Guía para publicar una versión: mira el estado real (ramas, versión, PR, tag y release) y dice
# qué pasos ya están hechos y cuál es el siguiente comando. Solo lee: no cambia nada.
set -euo pipefail
cd "$(dirname "$0")/.."

ok() { echo " ✓ $*"; }
todo() { echo " · $*"; }
next_shown=false
next() {
  echo " ➜ $1"
  shift
  for line in "$@"; do echo "      $line"; done
  next_shown=true
}
step() { if $next_shown; then todo "$1"; else next "$@"; fi; }
newer() { [[ $1 != "$2" && $(printf '%s\n%s\n' "$1" "$2" | sort -V | tail -1) == "$1" ]]; }
version_of() { git show "$1:Cargo.toml" 2>/dev/null | sed -n 's/^version = "\(.*\)"$/\1/p' | head -1; }

git fetch --quiet --prune --tags origin main develop 2>/dev/null \
  || echo "(sin conexión con origin: el estado puede estar desactualizado)"
gh_ok=false
command -v gh >/dev/null && gh auth status >/dev/null 2>&1 && gh_ok=true

last_tag=$(git tag -l 'v[0-9]*' --sort=-v:refname | head -1)
last=${last_tag#v}
dev=$(version_of origin/develop)
main=$(version_of origin/main)
branch=$(git branch --show-current)
local_ver=$(sed -n 's/^version = "\(.*\)"$/\1/p' Cargo.toml | head -1)
task=$(sed -nE 's/^tarea\/([0-9]+\.[0-9]+)-.*/\1/p' <<<"$branch")

echo "Publicar una versión · última publicada: ${last_tag:-ninguna} · en develop: $dev · estás en: ${branch:-HEAD suelto}"
echo

# 1. La versión nueva tiene que estar en develop, subida dentro de una tarea.
if [[ -z $last ]] || newer "$dev" "$last"; then
  ok "1. Versión $dev subida en develop"
  target=$dev
elif [[ -n $task ]] && newer "$local_ver" "${last:-0.0.0}"; then
  next "1. Llevar a develop la versión $local_ver de tu tarea $task" \
    "make commit             (un solo commit con todo)" \
    "make ship               (sube, abre el PR y lo fusiona: responde s)" \
    "make finish n=$task     (vuelve a develop al día)"
  target=$local_ver
elif [[ -n $task ]]; then
  if bash scripts/changelog-notes.sh Unreleased >/dev/null 2>&1; then notes="CHANGELOG [Unreleased] tiene notas ✓"
  else notes="antes anota los cambios visibles en [Unreleased] de CHANGELOG.md"; fi
  next "1. Subir la versión en tu tarea $task ($notes)" \
    "make bump bump=minor    (funciones nuevas; bump=patch si son solo correcciones)" \
    "make commit             (un solo commit con todo)" \
    "make ship               (sube, abre el PR y lo fusiona: responde s)" \
    "make finish n=$task     (vuelve a develop al día)"
  target=""
else
  next "1. Subir la versión dentro de una tarea" \
    "make tarea n=N.M tema=version-X-Y-Z   (N.M = el siguiente número libre del plan)" \
    "anota los cambios visibles en [Unreleased] de CHANGELOG.md, si faltan" \
    "make bump bump=minor    (o bump=patch) · make commit · make ship · make finish n=N.M"
  target=""
fi

# 2. main tiene que tener todo lo de develop.
pending=$(git rev-list --count origin/main..origin/develop 2>/dev/null || echo "?")
if [[ $pending == 0 && -n ${target:-} && $main == "$target" ]]; then
  ok "2. main tiene todo lo de develop"
else
  pr=""
  if $gh_ok; then
    pr=$(gh pr list --base main --head develop --state open --json number --jq '.[0].number // empty' 2>/dev/null || true)
  fi
  if [[ -n $pr ]]; then
    step "2. Fusionar el PR #$pr develop → main (ya está abierto)" \
      "gh pr merge $pr --merge     (o en GitHub: «Create a merge commit»; nunca squash ni rebase)"
  else
    step "2. Llevar develop a main" \
      "make promote            (crea el PR develop → main; responde s)" \
      "gh pr merge <número> --merge   (o en GitHub: «Create a merge commit»)"
  fi
fi

# 3. El tag de la versión de main.
if [[ -n $main ]] && git ls-remote --exit-code --tags origin "refs/tags/v$main" >/dev/null 2>&1 \
  && [[ -n ${target:-} && $main == "$target" ]]; then
  ok "3. Tag v$main creado"
  tagged=true
else
  step "3. Crear el release" \
    "make release            (pone el tag y crea el borrador; responde s. DRY_RUN=1 make release lo ensaya)"
  tagged=false
fi

# 4. GitHub Actions compila el instalador y publica el release.
if $tagged && $gh_ok; then
  draft=$(gh release view "v$main" --json isDraft --jq .isDraft 2>/dev/null || echo "")
  if [[ $draft == false ]]; then
    ok "4. Release v$main publicado con su instalador"
    echo
    echo "Listo. En Windows: Preferencias → Actualizaciones → «Buscar actualizaciones» (o espera el aviso)."
    exit 0
  fi
  run=$(gh run list --workflow release.yml --limit 1 --json status,conclusion --jq '.[0] | "\(.status) \(.conclusion)"' 2>/dev/null || echo "")
  case $run in
    "completed failure"*|"completed cancelled"*)
      step "4. El workflow de release falló: revísalo" "gh run view --log-failed" ;;
    *)
      step "4. GitHub compila y publica (unos 8 minutos)" "gh run watch      (para seguirlo; luego vuelve a correr make publicar)" ;;
  esac
else
  step "4. GitHub compila el instalador y publica el release (unos 8 minutos)"
fi
