#!/bin/bash
set -euo pipefail


container_firebase_emulators_install_success=false
# 🧹 Function called at the end of the script to check for success
check_success() {
    if [ $container_firebase_emulators_install_success = true ]; then
        echo "♻️ Debian container installed successfully."
    else
        echo "❌ Debian container installation failed."
    fi
}

# 🚨 Register cleanup function to run on script exit
trap check_success EXIT

# Bashrc enhancements for better usability
mkdir -p ~/.bashrc.d

if ! grep -q "__BASHRC_D" ~/.bashrc; then

cat <<'EOF' >> ~/.bashrc
# __BASHRC_D
if [ -d "${HOME}/.bashrc.d" ]; then
    for f in "${HOME}"/.bashrc.d/*.sh; do
        [ -r "$f" ] && source "$f"
    done
fi

EOF
fi

cat <<'EOF' > ~/.bashrc.d/100-firebase-emulators.sh

# Firebase Emulator Suite helpers

alias firebase-version='firebase --version'
alias firebase-projects='firebase projects:list'
alias firebase-emulators-init='firebase init emulators'
alias firebase-emulators-setup='firebase setup:emulators:firestore && firebase setup:emulators:database && firebase setup:emulators:pubsub && firebase setup:emulators:storage && firebase setup:emulators:ui'

firebase-emulators-start() {
    firebase emulators:start \
        --project="${GOOGLE_CLOUD_PROJECT_ID:?Missing GOOGLE_CLOUD_PROJECT_ID}" \
        --only="${LOCAL_FIREBASE_EMULATORS_SERVICES:-auth,functions,firestore,storage,pubsub,database}" \
        "$@"
}

firebase-emulators-export() {
    firebase emulators:export "${1:-./data}" "${@:2}"
}

firebase-emulators-status() {
    curl -fsS http://127.0.0.1:4400/emulators | jq .
}

EOF

local_container_cache="${LOCAL_FIREBASE_EMULATORS_CACHE:-${LOCAL_DIR:-${PWD}}/.firebase-emulators}"

export FIREBASE_EMULATORS_PATH="${local_container_cache}/emulators"

mkdir -p "${FIREBASE_EMULATORS_PATH}"

container_firebase_emulators_install_success=true
