
# ------------------------------------------
# Subtree ./local
# ___________________________________________
#
# This section manages the local subtree, which contains local development tools and configurations.
# It allows for pulling and pushing changes to a separate local repository.
#------------------------------------------
git-subtree-local-pull:
	@echo "⬇︎ Pulling the local subtree..."
	@git subtree pull --prefix local \
	  git@github.com:vegito-app/local.git main --squash
	@echo "Local subtree pulled successfully."
.PHONY: git-subtree-local-pull

git-subtree-local-push:
	@echo "⬆︎ Pushing changes from the local subtree..."
	@git subtree push --prefix local \
	  git@github.com:vegito-app/local.git $(VEGITO_APP_GIT_SUBTREE_REMOTE_BRANCH)
	@echo "Local subtree pushed successfully."
.PHONY: git-subtree-local-push
# ------------------------------------------
# Version of the vegito-app/local development environment images to use:
export LOCAL_VERSION ?= v1.45.1

# Android is released independently of the local test tools.
export VEGITO_ANDROID_VERSION ?= v0.0.1
export VEGITO_ANDROID_PUBLIC_IMAGES_BASE_NAME ?= $(VEGITO_DOCKER_PUBLIC_REPOSITORY)/vegito-android
export LOCAL_ANDROID_STUDIO_IMAGE ?= $(VEGITO_ANDROID_PUBLIC_IMAGES_BASE_NAME):studio-$(VEGITO_ANDROID_VERSION)
export LOCAL_ANDROID_APPIUM_IMAGE ?= $(VEGITO_ANDROID_PUBLIC_IMAGES_BASE_NAME):appium-$(VEGITO_ANDROID_VERSION)
export VEGITO_EXAMPLE_APPLICATION_MOBILE_APK_BUILDER_IMAGE ?= $(LOCAL_ANDROID_STUDIO_IMAGE)
export VEGITO_EXAMPLE_APPLICATION_MOBILE_APK_RUNNER_IMAGE ?= $(LOCAL_ANDROID_APPIUM_IMAGE)

LOCAL_ROBOTFRAMEWORK_IMAGE_VERSION ?= $(LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME):robotframework-$(LOCAL_VERSION)
export LOCAL_TRIVY_IMAGE_VERSION   ?= $(LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME):trivy-$(LOCAL_VERSION)


LOCAL_GO_MODULES ?= \
	$(LOCAL_FIREBASE_EMULATORS_AUTH_FUNCTIONS_DIR) \
	proxy \
	$(VEGITO_EXAMPLE_APPLICATION_BACKEND_DIR)

LOCAL_GO_MODULES = \

LOCAL_ROBOTFRAMEWORK_TESTS_DIR ?= $(VEGITO_EXAMPLE_APPLICATION_TESTS_DIR)

export VEGITO_DOCKER_VERSION ?= v0.0.60
export LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME ?= $(VEGITO_DOCKER_PUBLIC_REPOSITORY)/vegito-local

export LOCAL_BUILDER_IMAGE ?= $(LOCAL_BUILDER_IMAGE_VERSION)
export LOCAL_BUILDER_IMAGE_VERSION ?= $(VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME):trixie-debian-project-golang-docker-$(VEGITO_DOCKER_VERSION)

LOCAL_DOCKER_BUILDX_BAKE ?= docker buildx bake \
	--allow=fs.read=.. \
	-f $(LOCAL_DIR)/docker-bake.hcl \
	-f $(LOCAL_DIR)/robotframework/docker-bake.hcl \
	$(LOCAL_DOCKER_BUILDX_BAKE_IMAGES:%=-f $(LOCAL_DIR)/%/docker-bake.hcl) \
	-f $(LOCAL_ANDROID_DIR)/docker-bake.hcl \
	$(LOCAL_ANDROID_DOCKER_BUILDX_BAKE_IMAGES:%=-f $(LOCAL_ANDROID_DIR)/%/docker-bake.hcl) \
	-f $(CURDIR)/docker-bake.hcl \
	-f $(VEGITO_EXAMPLE_APPLICATION_DIR)/docker-bake.hcl \
	$(EXAMPLE_APPLICATION_DOCKER_BUILDX_BAKE_IMAGES:%=-f $(VEGITO_EXAMPLE_APPLICATION_DIR)/%/docker-bake.hcl) \
	-f $(LOCAL_DIR)/github-actions/docker-bake.hcl

export LOCAL_DOCKER_COMPOSE ?= docker compose \
    -f $(CURDIR)/docker-compose.yml \
    -f $(LOCAL_DIR)/docker-compose.yml \
    -f $(LOCAL_DIR)/trivy/docker-compose.yml \
    -f $(CURDIR)/.docker-compose-services-override.yml \
    -f $(CURDIR)/.docker-compose-networks-override.yml \
    -f $(LOCAL_DIR)/.docker-compose-hardware-override.yml \
    -f $(LOCAL_DIR)/.docker-compose-docker-override.yml \
    $(if $(GOOGLE_APPLICATION_CREDENTIALS),-f $(CURDIR)/docker-compose-gcloud.yml)

LOCAL_ANDROID_DOCKER_COMPOSE_SERVICES = \
  studio

LOCAL_DOCKER_COMPOSE_SERVICES ?= \
  firebase-emulators \
  robotframework

-include $(LOCAL_DIR)/local.mk
-include $(LOCAL_DIR)/android.mk
-include $(LOCAL_DIR)/docker.mk
-include $(LOCAL_DIR)/android/android.mk
-include $(LOCAL_DIR)/firebase-emulators/firebase-emulators.mk
-include $(LOCAL_DIR)/clarinet-devnet/clarinet-devnet.mk
-include $(LOCAL_DIR)/lab.mk

VEGITO_GCLOUD_DIR ?= $(LOCAL_DIR)/gcloud
-include $(VEGITO_GCLOUD_DIR)/gcloud.mk
# ----------------------------------------------------------
