#!/usr/bin/env bash
# Pull images using an existing, locally configured KTD checkout.
set -euo pipefail
: "${KTD_HOME:?Set KTD_HOME}" "${SYNC_REPO:?Set SYNC_REPO}" "${PROJECTS_DIR:?Set PROJECTS_DIR}"
test -d "$SYNC_REPO" && test -d "$PROJECTS_DIR" || exit 2
cd -- "$KTD_HOME"
export LOCAL_USER_ID="$(id -u)"
export PATH="$KTD_HOME/bin:$PATH"
exec "$KTD_HOME/bin/ktd" pull
