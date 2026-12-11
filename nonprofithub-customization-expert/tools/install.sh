#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
INSTALL_BIN_DIR="${HOME}/.local/bin"
LAUNCHER_PATH="${INSTALL_BIN_DIR}/nphub"
MANAGED_MARKER="# managed-by: nonprofithub-customization-expert"

mkdir -p "${INSTALL_BIN_DIR}"
if [ -e "${LAUNCHER_PATH}" ] && ! grep -q "${MANAGED_MARKER}" "${LAUNCHER_PATH}" 2>/dev/null; then
  echo "Error: existing unmanaged binary at ${LAUNCHER_PATH}; refusing to overwrite." >&2
  exit 1
fi

cat > "${LAUNCHER_PATH}" <<EOF
#!/usr/bin/env sh
${MANAGED_MARKER}
export NPH_SKILL_ROOT="\${NPH_SKILL_ROOT:-${SKILL_ROOT}}"
exec "${SCRIPT_DIR}/bin/nphub" "\$@"
EOF
chmod +x "${LAUNCHER_PATH}" "${SCRIPT_DIR}/bin/nphub"

for rc in "${HOME}/.zshrc" "${HOME}/.bashrc"; do
  if [ -f "${rc}" ] && ! grep -q 'HOME/.local/bin' "${rc}" 2>/dev/null; then
    printf '\n# Added by nonprofithub-customization-expert\nexport PATH="$HOME/.local/bin:$PATH"\n' >> "${rc}"
  fi
done

echo "Installed nphub launcher -> ${LAUNCHER_PATH}"
echo "Skill root bound -> ${SKILL_ROOT}"
