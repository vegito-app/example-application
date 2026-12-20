
export LOCAL_FIREBASE_EMULATORS_IMAGE_BASE ?= $(LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME):firebase-emulators
export LOCAL_FIREBASE_EMULATORS_IMAGE_VERSION ?= $(LOCAL_FIREBASE_EMULATORS_IMAGE_BASE)-$(VERSION)

export LOCAL_FIREBASE_EMULATORS_DIR ?= $(LOCAL_DIR)/firebase-emulators
FIREBASE_EMULATORS = cd $(LOCAL_FIREBASE_EMULATORS_DIR) && firebase
# This is a comma separated list of emulator names.
# Valid options are: ["auth","functions","firestore","database","hosting","pubsub","storage","eventarc","dataconnect"]
export LOCAL_FIREBASE_EMULATORS_SERVICES ?= auth,functions,firestore,storage,pubsub,database
export LOCAL_FIREBASE_EMULATORS_AUTH_FUNCTIONS_DIR ?= $(LOCAL_DIR)/firebase-emulators/auth_functions
export LOCAL_FIREBASE_EMULATORS_DATA ?= $(LOCAL_DIR)/firebase-emulators/data
export LOCAL_FIREBASE_EMULATORS_CONFIG_JSON ?= $(LOCAL_DIR)/firebase-emulators/firebase.json

include $(LOCAL_DIR)/firebase-emulators/pubsub.mk

local-firebase-emulators-config-json: $(LOCAL_FIREBASE_EMULATORS_CONFIG_JSON)
.PHONY: local-firebase-emulators-config-json	

$(LOCAL_FIREBASE_EMULATORS_CONFIG_JSON):
	@echo "📝 Generating firebase.json configuration for Firebase emulators..."
	@$(LOCAL_FIREBASE_EMULATORS_DIR)/firebase-emulators-config-create-json.sh

local-firebase-emulators-install: \
local-firebase-emulators-auth-functions-npm-install \
local-firebase-emulators-config-json \
local-firebase-emulators-data
.PHONY: local-firebase-emulators-install

local-firebase-emulators-auth-functions-npm-install:
	@echo "Installing dependencies in $(LOCAL_FIREBASE_EMULATORS_AUTH_FUNCTIONS_DIR)"
	@cd $(LOCAL_FIREBASE_EMULATORS_AUTH_FUNCTIONS_DIR) && npm install
.PHONY: local-firebase-emulators-auth-functions-npm-install

local-firebase-emulators-init: local-firebase-emulators-data
	@echo "Initializing Firebase emulators"
	@$(FIREBASE_EMULATORS) init emulators 
.PHONY: local-firebase-emulators-init

comma := ,

LOCAL_FIREBASE_EMULATORS_SERVICES_LIST := \
    $(subst $(comma), ,$(LOCAL_FIREBASE_EMULATORS_SERVICES))

LOCAL_FIREBASE_EMULATORS_DATA_DIRECTORIES = \
    $(LOCAL_FIREBASE_EMULATORS_SERVICES_LIST:%=$(LOCAL_FIREBASE_EMULATORS_DATA)/%_export)

local-firebase-emulators-data: $(LOCAL_FIREBASE_EMULATORS_DATA_DIRECTORIES)
.PHONY: local-firebase-emulators-data

$(LOCAL_FIREBASE_EMULATORS_DATA_DIRECTORIES):
	@echo "🗂️ Creating Firebase emulators data directory at $@"
	@mkdir -p $@

local-firebase-emulators-functions-serve:
	@echo "🚀 Starting Firebase functions emulator"
	@cd $(LOCAL_FIREBASE_EMULATORS_DIR)/auth_functions && \
	unset GOOGLE_APPLICATION_CREDENTIALS && \
	npm run serve
.PHONY: local-firebase-emulators-functions-serve

LOCAL_FIREBASE_EMULATORS_CONFIG ?= $(LOCAL_FIREBASE_EMULATORS_DIR)/firebase.json

local-firebase-emulators-start: local-firebase-emulators-install
	@echo "🚀 Starting Firebase emulators with services: $(LOCAL_FIREBASE_EMULATORS_SERVICES)"
	@$(FIREBASE_EMULATORS) emulators:start \
	  --config=$(LOCAL_FIREBASE_EMULATORS_CONFIG) \
	  --project=$(GOOGLE_CLOUD_PROJECT_ID) \
	  --import=$(LOCAL_FIREBASE_EMULATORS_DATA) \
	  --export-on-exit $(LOCAL_FIREBASE_EMULATORS_DATA) \
	  --log-verbosity DEBUG \
	  --only $(LOCAL_FIREBASE_EMULATORS_SERVICES)
.PHONY: local-firebase-emulators-start

local-firebase-emulators-docker-compose: local-firebase-emulators-prepare local-firebase-emulators-container-up local-firebase-emulators-container-logs
.PHONY: local-firebase-emulators-docker-compose

LOCAL_FIREBASE_EMULATORS_CONTAINER_UP_SCRIPT ?= $(LOCAL_FIREBASE_EMULATORS_DIR)/container-up.sh

local-firebase-emulators-container-up: local-firebase-emulators-container-rm
	@echo "🚀 Starting Firebase emulators container with image: $(LOCAL_FIREBASE_EMULATORS_IMAGE_VERSION)"
	@$(LOCAL_FIREBASE_EMULATORS_CONTAINER_UP_SCRIPT)
.PHONY: local-firebase-emulators-container-up
