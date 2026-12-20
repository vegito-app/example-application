#!/bin/bash

set -euo pipefail

mkdir -p "${HOME}/.bashrc.d"

touch "${HOME}/.bashrc"

if ! grep -q "__BASHRC_D" "${HOME}/.bashrc"; then

    cat <<'EOF' >> "${HOME}/.bashrc"

# __BASHRC_D
if [ -d "${HOME}/.bashrc.d" ]; then
    for f in "${HOME}"/.bashrc.d/*.sh; do
        [ -r "$f" ] && source "$f"
    done
fi

EOF

fi

cat <<'EOF' > "${HOME}/.bashrc.d/90-vegito-secrets.sh"

export VAULT_ADDR="${VAULT_ADDR:-https://vault.vegito.app}"

VEGITO_SECRET_PATH="${VEGITO_SECRET_PATH:-secret/users/${VEGITO_PROJECT_USER:-local}/environment}"

vegito-secrets-load() {
    local secrets

    secrets="$(vault kv get \
        -format=json \
        "${VEGITO_SECRET_PATH}")" || return 1

    local key value

    for key in \
        VEGITO_DOCKERHUB_PAT \
        DBNDEV_DOCKERHUB_PAT \
        VEGITO_STRIPE_DEBUG_KEY \
        VSCODE_CONTINUE_OPENAI_API_KEY \
        HERMES_AGENT_OPENAI_API_KEY \
        MATTERMOST_OPENAI_API_KEY \
        MATTERMOST_HERMES_AGENT_BOT_TOKEN
    do
        value="$(jq -er --arg key "$key" \
            '.data.data[$key] | strings | select(length > 0)' \
            <<< "$secrets")" || {
                echo "Missing secret: $key" >&2
                return 1
            }

        export "$key=$value"
    done

    echo "🔐 Vegito secrets loaded."
}

vegito-secrets-unload() {
    unset VEGITO_DOCKERHUB_PAT
    unset DBNDEV_DOCKERHUB_PAT
    unset VEGITO_STRIPE_DEBUG_KEY
    unset VSCODE_CONTINUE_OPENAI_API_KEY
    unset HERMES_AGENT_OPENAI_API_KEY
    unset MATTERMOST_OPENAI_API_KEY
    unset MATTERMOST_HERMES_AGENT_BOT_TOKEN

    echo "🔒 Vegito secrets unloaded."
}

EOF

chmod 600 "${HOME}/.bashrc.d/90-vegito-secrets.sh"