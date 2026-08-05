#!/usr/bin/env bash
set -euo pipefail

# Symlinks contents of skills/, agents/, commands/, hooks/ into ~/.claude/.
# Run again after adding new items. Use --uninstall to remove the symlinks.

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${HOME}/.claude"
DIRS=(skills agents commands hooks)

uninstall=0
if [[ "${1:-}" == "--uninstall" ]]; then
  uninstall=1
fi

for dir in "${DIRS[@]}"; do
  src_dir="${REPO_DIR}/${dir}"
  dest_dir="${CLAUDE_DIR}/${dir}"

  [[ -d "${src_dir}" ]] || continue
  mkdir -p "${dest_dir}"

  for entry in "${src_dir}"/*; do
    [[ -e "${entry}" ]] || continue
    name="$(basename "${entry}")"
    link="${dest_dir}/${name}"

    if [[ ${uninstall} -eq 1 ]]; then
      if [[ -L "${link}" && "$(readlink "${link}")" == "${entry}" ]]; then
        rm "${link}"
        echo "removed  ${link}"
      fi
      continue
    fi

    if [[ -e "${link}" && ! -L "${link}" ]]; then
      echo "skip     ${link} (exists and is not a symlink)"
      continue
    fi

    ln -sfn "${entry}" "${link}"
    echo "linked   ${link} -> ${entry}"
  done
done
