#!/bin/bash

set -euo pipefail

currentWorkingDir="${1:-${PWD}}"

dockerDir="${currentWorkingDir}/dev/docker"
dockerSocket="${VEGITO_DOCKER_SOCKET:-/var/run/docker.sock}"
dockerProfile="${VEGITO_DOCKER_SOCKET_PROFILE:-auto}"

dockerOverride="${currentWorkingDir}/.docker-compose-docker-override.yml"

if [ "$dockerProfile" = "auto" ]; then
    if [ -S "$dockerSocket" ]; then
        dockerProfile="socket"
    else
        dockerProfile="generic"
    fi
fi

case "$dockerProfile" in
    socket|generic)
        ;;
    *)
        echo "❌ Invalid Docker profile: ${dockerProfile}" >&2
        exit 1
        ;;
esac

dockerProfileFile="${dockerDir}/${dockerProfile}.yml"

if [ ! -f "$dockerProfileFile" ]; then
    echo "❌ Docker profile not found: ${dockerProfileFile}" >&2
    exit 1
fi

if [ -e "$dockerOverride" ] && [ ! -L "$dockerOverride" ]; then
    echo "❌ Existing Docker override is a regular file: ${dockerOverride}" >&2
    exit 1
fi

ln -sfn \
    "dev/docker/${dockerProfile}.yml" \
    "$dockerOverride"

echo "🔧 Selected Docker profile: ${dockerProfile}"
echo "🔗 ${dockerOverride} -> dev/docker/${dockerProfile}.yml"