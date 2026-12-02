#!/bin/sh
# SPDX-License-Identifier: BSD-3-Clause
# install-hooks.sh — Install awesome-os/github-hooks into a bare local forge or client/runner repo.
set -eu

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
HOOKS_DIR="${ROOT}/hooks"
CONF_PATH="${ROOT}/forge-mirror.conf"

if [ "${1:-}" = "--forge" ] && [ -n "${2:-}" ]; then
  FORGE="$2"
  mkdir -p "${FORGE}/hooks"
  cp "${HOOKS_DIR}/post-receive" "${FORGE}/hooks/post-receive"
  chmod +x "${FORGE}/hooks/post-receive"
  cp "${CONF_PATH}" "${FORGE}/forge-mirror.conf"
  echo "[github-hooks] Installed server-side post-receive + forge-mirror.conf into ${FORGE}"
  exit 0
fi

chmod +x "${HOOKS_DIR}/post-receive" "${HOOKS_DIR}/pre-push"
if [ "${1:-}" = "--global" ]; then
  git config --global core.hooksPath "${HOOKS_DIR}"
  echo "[github-hooks] Configured global core.hooksPath = ${HOOKS_DIR}"
else
  git config core.hooksPath "${HOOKS_DIR}"
  echo "[github-hooks] Configured repo core.hooksPath = ${HOOKS_DIR}"
fi
