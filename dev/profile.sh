#!/bin/bash

set -euo pipefail

currentWorkingDir="${1:-${PWD}}"

scriptDir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

echo "🔧 Configuring Vegito development environment..."

# ------------------------------------------------------------
# Hardware profile selection
# ------------------------------------------------------------
"${scriptDir}/hardware/profile.sh" "${currentWorkingDir}"

# ------------------------------------------------------------
# Docker profile selection
# ------------------------------------------------------------
"${scriptDir}/docker/profile.sh" "${currentWorkingDir}"

echo "✅ Development environment profiles configured."