#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
CLI_ROOT="$(cd "${SKILL_DIR}/../.." && pwd)"

TARGETS=(
  "darwin amd64"
  "darwin arm64"
  "linux amd64"
  "linux arm64"
  "windows amd64"
  "windows arm64"
)

if [[ $# -gt 1 || ( $# -eq 1 && $1 != --check ) ]]; then
  echo "Usage: build.sh [--check]" >&2
  exit 2
fi
cd "$CLI_ROOT"
go test -count=1 ./...
expected=$(go run ./cmd/nphub --version)
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
stage="$work/skill candidate's build"
mkdir -p "$stage/tools/bin" "$stage/assets/class-compiler/lib" "$work/home"
for file in README.md SKILL.md config.json capability-matrix.json nphub-cli.config.json \
  tools/install.sh tools/install.ps1 tools/bin/nphub tools/bin/nphub.cmd \
  assets/class-compiler/manifest.json assets/class-compiler/lib/iris-highcode-sdk.jar; do
  cp "$SKILL_DIR/$file" "$stage/$file"
done

binaries=()
for entry in "${TARGETS[@]}"; do
  os="${entry%% *}"
  arch="${entry##* }"
  rel="bin-$os-$arch/nphub"
  if [[ $os == windows ]]; then rel+=.exe; fi
  binaries+=("$rel")
  echo "Building $os/$arch"
  CGO_ENABLED=0 GOOS="$os" GOARCH="$arch" go build -buildvcs=false -trimpath -ldflags="-s -w" -o "$stage/tools/$rel" ./cmd/nphub
  info=$(go version -m "$stage/tools/$rel")
  grep -q "GOOS=$os$" <<< "$info"
  grep -q "GOARCH=$arch$" <<< "$info"
done

# Exercise the actual installed launcher without touching the operator's profiles.
(
  cd "$work/home"
  export HOME="$PWD"
  unset NPH_SKILL_ROOT NPH_CONFIG_FILE NPH_ENV NPH_OVERRIDE_ENV
  sh "$stage/tools/install.sh"
  launcher="$HOME/.local/bin/nphub"
  [[ $("$launcher" --version) == "$expected" ]]
  "$launcher" doc list > modules.txt
  [[ $(wc -l < modules.txt) -ge 85 ]]
  "$launcher" doc config devguide > guide.txt
  test -s guide.txt
  mkdir "$work/rejected"
  printf '%s\n' '{"version":"0.0.0"}' > "$stage/config.json"
  if HOME="$work/rejected" sh "$stage/tools/install.sh" > rejected.log 2>&1; then
    echo "Installer accepted an incompatible executable" >&2
    exit 1
  fi
  grep -q "Package version mismatch" rejected.log
  test ! -e "$work/rejected/.local/bin/nphub"
)

host="bin-$(go env GOHOSTOS)-$(go env GOHOSTARCH)/nphub"
if [[ ${1:-} == --check ]]; then
  for rel in "${binaries[@]}"; do
    cmp "$stage/tools/$rel" "$SCRIPT_DIR/$rel"
  done
  cmp "$stage/tools/$host" dist/nphub
else
  mkdir -p dist
  for rel in "${binaries[@]}"; do
    mkdir -p "$SCRIPT_DIR/$(dirname "$rel")"
    install -m 755 "$stage/tools/$rel" "$SCRIPT_DIR/$rel"
  done
  install -m 755 "$stage/tools/$host" dist/nphub
fi
echo "Verified $expected for six targets and the local installation."
