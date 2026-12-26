#!/usr/bin/env bash
# Start a local test instance only after the operator confirms the context.
set -euo pipefail
if [[ "${1:-}" != "--start-test-instance" ]]; then
  echo "Review the deployment guide before using --start-test-instance." >&2
  exit 2
fi
: "${KTD_HOME:?Set KTD_HOME}" "${SYNC_REPO:?Set SYNC_REPO}" "${PROJECTS_DIR:?Set PROJECTS_DIR}"
test -d "$SYNC_REPO" && test -d "$PROJECTS_DIR" || exit 2
cd -- "$KTD_HOME"
export LOCAL_USER_ID="$(id -u)"
export PATH="$KTD_HOME/bin:$PATH"
"$KTD_HOME/bin/ktd" --persistent-db up -d
exec "$KTD_HOME/bin/ktd" --persistent-db --wait-ready 600
