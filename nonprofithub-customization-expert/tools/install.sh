#!/usr/bin/env sh
set -eu

SCRIPT_DIR="$(CDPATH= cd "$(dirname "$0")" && pwd)"
SKILL_ROOT="$(CDPATH= cd "${SCRIPT_DIR}/.." && pwd)"
INSTALL_BIN_DIR="${HOME}/.local/bin"
LAUNCHER_PATH="${INSTALL_BIN_DIR}/nphub"
MANAGED_MARKER="# managed-by: nonprofithub-customization-expert"

version=$(awk -F '"' '$2 == "version" {print $4; exit}' "$SKILL_ROOT/config.json")
actual=$(sh "$SCRIPT_DIR/bin/nphub" --version)
if [ -z "$version" ] || [ "$actual" != "nphub $version" ]; then
  echo "Package version mismatch: expected nphub $version, found $actual" >&2
  exit 1
fi
mkdir -p "${INSTALL_BIN_DIR}"
if [ -L "$LAUNCHER_PATH" ] || { [ -e "${LAUNCHER_PATH}" ] && ! grep -Fxq "${MANAGED_MARKER}" "${LAUNCHER_PATH}" 2>/dev/null; }; then
  echo "Error: existing unmanaged binary at ${LAUNCHER_PATH}; refusing to overwrite." >&2
  exit 1
fi

quoted_root=$(printf '%s' "$SKILL_ROOT" | sed "s/'/'\\\\''/g")
cat > "${LAUNCHER_PATH}" <<EOF
#!/usr/bin/env sh
${MANAGED_MARKER}
root='$quoted_root'
export NPH_SKILL_ROOT="\${NPH_SKILL_ROOT:-\$root}"
exec "\$root/tools/bin/nphub" "\$@"
EOF
chmod +x "${LAUNCHER_PATH}" "${SCRIPT_DIR}/bin/nphub"

for rc in "${HOME}/.zshrc" "${HOME}/.bashrc"; do
  if [ -f "${rc}" ] && ! grep -q 'HOME/.local/bin' "${rc}" 2>/dev/null; then
    printf '\n# Added by nonprofithub-customization-expert\nexport PATH="$HOME/.local/bin:$PATH"\n' >> "${rc}"
  fi
done

echo "Installed nphub launcher -> ${LAUNCHER_PATH}"
echo "Skill root bound -> ${SKILL_ROOT}"
