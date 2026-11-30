#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

# The scientific wheels need a 64-bit C++ runtime on NixOS.
# Take the directory that the interpreter already uses for libgcc_s.
python_path="$(uv run python -c 'import sys; print(sys.executable)')"
runtime_lib="$(ldd "$python_path" 2>/dev/null | awk '/libgcc_s\.so/ {print $3; exit}')"

if [ -n "${runtime_lib}" ] && [ -e "${runtime_lib}" ]; then
  export LD_LIBRARY_PATH="$(dirname "${runtime_lib}")${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"
fi

exec uv run "$@"
