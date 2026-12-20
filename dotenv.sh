#!/bin/bash

# This script is run on the host as devcontainer 'initializeCommand' 
# (cf. https://containers.dev/implementors/json_reference/#lifecycle-scripts)

set -euo pipefail

trap "echo Exited with code $?." EXIT

projectName=${VEGITO_PROJECT_NAME:-vegito-local}
projectUser=${VEGITO_PROJECT_USER:-local-developer-id}
localDockerComposeProjectName=${VEGITO_COMPOSE_PROJECT_NAME:-$projectName-$projectUser}

DEV_GOOGLE_CLOUD_PROJECT_ID=${DEV_GOOGLE_CLOUD_PROJECT_ID:-moov-dev-439608}

GOOGLE_CLOUD_PROJECT_ID=${GOOGLE_CLOUD_PROJECT_ID:-${DEV_GOOGLE_CLOUD_PROJECT_ID}}

currentWorkingDir=${WORKING_DIR:-${PWD}}
dockerSocket="${VEGITO_DOCKER_SOCKET:-/var/run/docker.sock}"

# Docker
if [ -z "${DOCKER_GID:-}" ] && [ -S "${dockerSocket}" ]; then
    DOCKER_GID="$(stat -c '%g' "${dockerSocket}")"
fi

# KVM
if [ -z "${KVM_GID:-}" ] && [ -c /dev/kvm ]; then
    KVM_GID="$(stat -c '%g' /dev/kvm)"
fi

# Render
if [ -z "${RENDER_GID:-}" ] && [ -c /dev/dri/renderD128 ]; then
    RENDER_GID="$(stat -c '%g' /dev/dri/renderD128)"
fi

# Video
if [ -z "${VIDEO_GID:-}" ] && [ -c /dev/dri/card0 ]; then
    VIDEO_GID="$(stat -c '%g' /dev/dri/card0)"
fi

DOCKER_GID="${DOCKER_GID:-}"
KVM_GID="${KVM_GID:-}"
RENDER_GID="${RENDER_GID:-}"
VIDEO_GID="${VIDEO_GID:-}"

# Ensure the current working directory exists.
# Create default .env file with minimum required values to start.
localDotenvFile=${currentWorkingDir}/.env
[ -f ${localDotenvFile} ] || cat <<EOF > ${localDotenvFile}
######################################################################## 
# After setting up values in this file, rebuild the local containers.  #
########################################################################
#  
# Please set the values in this section according to your personnal values.
#------------------------------------------------------- 
# 
# Trigger the local project display name in Docker Compose.
COMPOSE_PROJECT_NAME=${localDockerComposeProjectName}
# Make sure to set the correct values for using your personnal credentials IAM permissions. 
VEGITO_PROJECT_USER=${VEGITO_PROJECT_USER:-${USER:-vegito-developer-id}}
# 
GOOGLE_CLOUD_PROJECT_ID=${DEV_GOOGLE_CLOUD_PROJECT_ID}
#------------------------------------------------------- 
# The following resources are used for the local development environment:
LOCAL_BUILDER_IMAGE=${LOCAL_BUILDER_IMAGE}
LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME=${LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME}
# 
LC_TIME=${LC_TIME:-}
TZ=${TZ:-UTC}
# 
DEV_GOOGLE_IDP_OAUTH_KEY_SECRET_ID=projects/${DEV_GOOGLE_CLOUD_PROJECT_ID}/secrets/google-idp-oauth-key/versions/latest
DEV_GOOGLE_IDP_OAUTH_CLIENT_ID_SECRET_ID=projects/${DEV_GOOGLE_CLOUD_PROJECT_ID}/secrets/google-idp-oauth-client-id/versions/latest
DEV_STRIPE_KEY_SECRET_SECRET_ID=projects/${DEV_GOOGLE_CLOUD_PROJECT_ID}/secrets/stripe-key/versions/latest
# 
VEGITO_DOCKER_SOCKET=${dockerSocket}
#
DOCKER_GID=${DOCKER_GID}
KVM_GID=${KVM_GID}
RENDER_GID=${RENDER_GID}
VIDEO_GID=${VIDEO_GID}
#
VEGITO_DOCKER_HARDWARE_PROFILE=${VEGITO_DOCKER_HARDWARE_PROFILE:-auto}
VEGITO_DOCKER_SOCKET_PROFILE=${VEGITO_DOCKER_SOCKET_PROFILE:-auto}
#
VEGITO_DOCKER_DEBIAN_DESKTOP_X_DISPLAY_MODE=${VEGITO_DOCKER_DEBIAN_DESKTOP_X_DISPLAY_MODE:-auto}
#
FIREBASE_ADMINSDK_SERVICEACCOUNT_ID=projects/${GOOGLE_CLOUD_PROJECT_ID}/secrets/firebase-adminsdk-service-account-key/versions/latest
FIREBASE_PROJECT_ID=${GOOGLE_CLOUD_PROJECT_ID}
# 
UI_CONFIG_FIREBASE_SECRET_ID=projects/${GOOGLE_CLOUD_PROJECT_ID}/secrets/firebase-config-web/versions/latest
UI_CONFIG_GOOGLEMAPS_SECRET_ID=projects/${GOOGLE_CLOUD_PROJECT_ID}/secrets/david-berichon-googlemaps-web-api-key/versions/latest
# 
FIREBASE_STORAGE_PUBLIC_PREFIX=https://firebasestorage.googleapis.com/v0/b/${GOOGLE_CLOUD_PROJECT_ID}.appspot.com/o
CDN_PUBLIC_PREFIX=https://cdn.mon-backend.com  # ton CDN public GCS
# 
STRIPE_KEY_PUBLISHABLE_SECRET_ID=projects/${GOOGLE_CLOUD_PROJECT_ID}/secrets/stripe-key/versions/latest
STRIPE_KEY_SECRET_SECRET_ID=projects/${GOOGLE_CLOUD_PROJECT_ID}/secrets/stripe-key/versions/latest
# 
GITHUB_ACTIONS_RUNNER_URL=https://github.com/vegito-app
#----------------------------------------------------------------|
#----------------------------------------------------------------|
# The following variables are used for propagating the containers|
# configurations between them each others selves.
#                                                                
VEGITO_EXAMPLE_APPLICATION_BACKEND_DEBUG_URL=http://example-application-backend:8888
VEGITO_EXAMPLE_APPLICATION_BACKEND_URL=http://example-application-backend:8080
CLARINET_RPC=http://clarinet-devnet:20443
FIREBASE_AUTH_EMULATOR_HOST=firebase-emulators:9099
FIREBASE_DATABASE_EMULATOR_HOST=firebase-emulators:9000
FIREBASE_PUBSUB_EMULATOR_HOST=firebase-emulators:8085
FIREBASE_STORAGE_EMULATOR_HOST=firebase-emulators:9199
FIRESTORE_EMULATOR_HOST=firebase-emulators:8090
VAULT_ADDR=http://vault-dev:8200
VAULT_DEV_LISTEN_ADDRESS=http://vault-dev:8200
VAULT_DEV_ROOT_TOKEN_ID=root
#----------------------------------------------------------------|
#________________________________________________________________|
EOF

# Set this file according to the local development environment. The file is gitignored due to the local nature of the configuration.
# The file is created in the current working directory or the specified WORKING_DIR environment variable.
dockerComposeOverride=${WORKING_DIR:-${PWD}}/.docker-compose-services-override.yml
[ -f $dockerComposeOverride ] || cat <<'EOF' > $dockerComposeOverride
services:
  example-application-backend:
    env_file:
    - .env
  example-application-mobile:
    working_dir: ${PWD}/example-application/mobile
    env_file:
      - .env
    environment:
      LOCAL_ANDROID_EMULATOR_DATA: ${PWD}/example-application/tests/mobile_images
    volumes:
      - ${LOCAL_WORKSPACE:-${PWD}}:${PWD}:cached

  example-application-tests:
    working_dir: ${PWD}/example-application/tests
    environment:
      LOCAL_ROBOTFRAMEWORK_TESTS_DIR: ${PWD}/example-application/tests
    volumes:
      - ${LOCAL_WORKSPACE:-${PWD}}:${PWD}:cached

  android-studio:
    tty: true
    env_file:
      - .env
    image: ${LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME}:android-studio-latest
    environment:
      DISPLAY_RESOLUTION:
      DISPLAY:
      LOCAL_ANDROID_CONTAINER_EXEC: ""
      LOCAL_ANDROID_DEBUG_APK_PATH: mobile/build/app/outputs/flutter-apk/app-debug.apk
      LOCAL_ANDROID_EMULATOR_AVD_HEADLESS_ARGS:
      LOCAL_ANDROID_EMULATOR_AVD_NAME:
      LOCAL_ANDROID_EMULATOR_AVD_ON_START: true
      LOCAL_ANDROID_EMULATOR_DATA: ${PWD}/.${PWD}/example-application/tests/mobile_images
      LOCAL_ANDROID_PACKAGE_NAME: ${LOCAL_ANDROID_PACKAGE_NAME:-dev.vegito.app.android}
      LOCAL_ANDROID_STUDIO_CONTAINER_CACHE: ${PWD}/.containers/android-studio
      LOCAL_ANDROID_STUDIO_CONTAINER_INSTALL:
      LOCAL_ANDROID_STUDIO_ON_START:
      LOCAL_WORKSPACE_DIR: ${LOCAL_WORKSPACE_DIR:-${PWD}}
      XPRA_ARGS:
    volumes:
      - ${LOCAL_WORKSPACE_DIR:-${PWD}}:${PWD}:cached
    working_dir: ${PWD}/example-application/mobile
      
  clarinet-devnet:
    image: ${LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME}:clarinet-latest
    environment:
      LOCAL_CLARINET_CONTAINER_INSTALL: ${LOCAL_CLARINET_CONTAINER_INSTALL:-false}
      LOCAL_CLARINET_DEVNET_CONTAINER_CACHE: ${LOCAL_CLARINET_DEVNET_CONTAINER_CACHE:-${PWD}/.containers/clarinet-devnet}

  robotframework:
    working_dir: ${PWD}/example-application/tests
    environment:
      LOCAL_ROBOTFRAMEWORK_TESTS_DIR: ${PWD}/example-application/tests
      LOCAL_ROBOTFRAMEWORK_CONTAINER_CACHE: ${LOCAL_ROBOTFRAMEWORK_CONTAINER_CACHE:-${PWD}/.containers/robotframework}
      LOCAL_ROBOTFRAMEWORK_CACHES_REFRESH: ${LOCAL_ROBOTFRAMEWORK_CACHES_REFRESH:-false}
      VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_PACKAGE_NAME: ${VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_PACKAGE_NAME}
  
  firebase-emulators:
    image: ${LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME}:firebase-emulators-latest
  
  vault-dev:
    image: ${LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME}:vault-dev-latest
    working_dir: ${PWD}/example-application/
    command: |
      bash -c '
      set -euo pipefail
      ./vault-init.sh
      sleep infinity
      '

  nestor:
    image: ${LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME}:nestor-latest
EOF

dockerGcloudName=${VEGITO_LOCAL_DOCKER_GCLOUD_NAME:-dev}
dockerComposeGcloudsOverride=${WORKING_DIR:-${PWD}}/.docker-compose-gcloud-override.yml
[ -f $dockerComposeGcloudsOverride ] || cat <<EOF > $dockerComposeGcloudsOverride
x-gcloud-adc-environment: &gcloud-adc-environment
  GOOGLE_APPLICATION_CREDENTIALS: /run/gcloud/application_default_credentials.json

x-gcloud-adc: &gcloud-adc
  environment:
    <<: *gcloud-adc-environment
  volumes:
    - gcloud-adc:/run/gcloud:ro

services:
  dev:
    <<: *gcloud-adc
  example-application-backend:
    <<: *gcloud-adc

  firebase-emulators:
    <<: *gcloud-adc

volumes:
  gcloud-adc:
EOF

dockerNetworkName=${VEGITO_LOCAL_DOCKER_NETWORK_NAME:-dev}
dockerComposeNetworksOverride=${WORKING_DIR:-${PWD}}/.docker-compose-networks-override.yml
[ -f $dockerComposeNetworksOverride ] || cat <<EOF > $dockerComposeNetworksOverride
networks:
  dev:
    driver: bridge

services:
  dev:
    networks:
      dev:
        aliases:
          - devcontainer
    ports:
      # Docker daemon
      - 2375
      # Xpra
      - 5901
      # VNC
      - 5900

  example-application-backend:
    networks:
      dev:
        aliases:
          - application-backend
    ports:
      # HTTP
      - 8080

  example-application-mobile:
    networks:
      dev:
        aliases:
          - application-mobile
    ports:
      # VNC
      - 5900
      # Xpra
      - 5901
      # ADB
      # - 5037

  example-application-tests:
    networks:
      dev:
        aliases:
          - application-tests

  firebase-emulators:
    networks:
      dev:
        aliases:
          - firebase-emulators
    ports:
      # UI
      - 4000
      # Hub
      # - 4400
      # Firebase Reserved
      # - 4500
      # Functions
      # - 5001
      # Pub/Sub
      # - 8085
      # Firestore
      # - 8090
      # Database
      # - 9000
      # Login CLI
      # - 9005
      # Auth
      # - 9099
      # Firebase Reserved
      # - 9150
      # Storage
      # - 9199
      # Firebase Triggers
      # - 9299

  clarinet-devnet:
    networks:
      dev:
        aliases:
          - clarinet-devnet
    ports:
      # Docker daemon
      - 2375

  android-studio:
    networks:
      dev:
        aliases:
          - android-studio
    ports:
      # VNC
      # - 5900
      # Xpra
      - 5901
      # ADB
      # - 5037
      # Flutter Tools
      - 9100
  vault-dev:
    networks:
      dev:
        aliases:
          - vault-dev
    ports:
      # Server HTTP API
      # - 8200
      # UI
      - 8201

  robotframework:
    networks:
      dev:
        aliases:
          - robotframework
    ports:
      # HTTP
      - 8080

  nestor:
    networks:
      dev:
        aliases:
          - nestor
    ports:
      # Xpra
      - "5901"
      # Docker rootless DIND socket
      - "2976"
EOF

./dev/profile.sh
