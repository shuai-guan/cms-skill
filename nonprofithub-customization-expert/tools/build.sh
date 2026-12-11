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

for entry in "${TARGETS[@]}"; do
  GOOS="${entry%% *}"
  GOARCH="${entry##* }"
  OUT_DIR="${SCRIPT_DIR}/bin-${GOOS}-${GOARCH}"
  mkdir -p "${OUT_DIR}"
  BIN_NAME="nphub"
  if [ "${GOOS}" = "windows" ]; then
    BIN_NAME="nphub.exe"
  fi
  echo "Building ${GOOS}/${GOARCH} -> ${OUT_DIR}/${BIN_NAME}"
  (cd "${CLI_ROOT}" && CGO_ENABLED=0 GOOS="${GOOS}" GOARCH="${GOARCH}" go build -trimpath -ldflags="-s -w" -o "${OUT_DIR}/${BIN_NAME}" ./cmd/nphub)
done

chmod +x "${SCRIPT_DIR}/bin/nphub" "${SCRIPT_DIR}/install.sh"
