variable "LOCAL_DIR" {
  default = "."
}

variable "VERSION" {
  description = "current git tag or commit version"
  default     = "local"
}

variable "USE_REGISTRY_CACHE" {
  default = false
  type    = bool
}

variable "ENABLE_LOCAL_CACHE" {
  default = false
  type    = bool
}

variable "LOCAL_DOCKER_BUILDX_LOCAL_CACHE_DIR" {
  default = "${LOCAL_DIR}/.containers/buildx-cache"
}

variable "LOCAL_DOCKER_PUBLIC_REGISTRY" {
  default = "registry-public.vegito.app"
}

variable "LOCAL_DOCKER_PUBLIC_REPOSITORY" {
  default = "${LOCAL_DOCKER_PUBLIC_REGISTRY}/vegito-app"
}

variable "LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME" {
  default = "${LOCAL_DOCKER_PUBLIC_REPOSITORY}/vegito-local"
}

variable "LOCAL_DOCKER_CACHE_REGISTRY" {
  default = "registry-cache.vegito.app"
}

variable "LOCAL_DOCKER_CACHE_REPOSITORY" {
  default = "${LOCAL_DOCKER_CACHE_REGISTRY}/vegito-app"
}

variable "LOCAL_DOCKER_CACHE_IMAGES_BASE_NAME" {
  default = "${LOCAL_DOCKER_CACHE_REPOSITORY}/vegito-local"
}

variable "DEBIAN_VERSION_CODENAME" {
  default = "trixie"
}

variable "VEGITO_DOCKER_PRIVATE_REGISTRY" {
  default = "registry-private.vegito.app"
}

variable "VEGITO_DOCKER_PRIVATE_REPOSITORY" {
  default = "${VEGITO_DOCKER_PRIVATE_REGISTRY}/vegito-app"
}

variable "VEGITO_DOCKER_HUB_IMAGES_BASE_NAME" {
  default = "${VEGITO_DOCKER_PRIVATE_REPOSITORY}/dockerhub"
}

variable "VEGITO_DOCKER_PUBLIC_REGISTRY" {
  default = LOCAL_DOCKER_PUBLIC_REGISTRY
}

variable "VEGITO_DOCKER_PUBLIC_REPOSITORY" {
  default = "${VEGITO_DOCKER_PUBLIC_REGISTRY}/vegito-app"
}

variable "VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME" {
  default = "${VEGITO_DOCKER_PUBLIC_REPOSITORY}/vegito-docker"
}

variable "VEGITO_DOCKER_VERSION" {
  description = "git@github.com:vegito-app/docker repository based images default version"
  default     = "latest"
}

variable "VEGITO_DOCKER_DEBIAN_CONTEXT" {
  default = "docker-image://${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:trixie-debian-${VEGITO_DOCKER_VERSION}"
}

variable "VEGITO_DOCKER_DEBIAN_PROJECT_GOLANG_CONTEXT" {
  default = "docker-image://${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:trixie-debian-vault-project-golang-docker-${VEGITO_DOCKER_VERSION}"
}

variable "VEGITO_DOCKER_ALPINE_RUST_CONTEXT" {
  default = "docker-image://${VEGITO_DOCKER_HUB_IMAGES_BASE_NAME}/rust-alpine:${VEGITO_DOCKER_VERSION}"
}

variable "VEGITO_DOCKER_DEBIAN_FLUTTER_DESKTOP_X_CONTEXT" {
  default = "docker-image://${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:trixie-debian-flutter-desktop-x-${VEGITO_DOCKER_VERSION}"
}

variable "VEGITO_DOCKER_HUB_GOLANG_DEBIAN_CONTEXT" {
  default = "docker-image://${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:trixie-debian-project-${VEGITO_DOCKER_VERSION}"
}

variable "VEGITO_DOCKER_TRIXIE_DEBIAN_GOLANG_PROJECT_BUILDER_X_CONTEXT" {
  default = "docker-image://${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:trixie-debian-golang-project-builder-docker-latest"
}

variable "VEGITO_DOCKER_DEBIAN_DOCKERD_CONTEXT" {
  default = "docker-image://${VEGITO_DOCKER_PUBLIC_IMAGES_BASE_NAME}:trixie-debian-dockerd-latest"
}

variable "platforms" {
  default = [
    "linux/amd64",
    "linux/arm64",
  ]
}

group "vegito-app-local-dev" {
  targets = [
    "local-project-builder",
    "local-firebase-emulators",
    "local-github-actions-runner",
    "local-robotframework",
    "local-vault-dev",
    "local-stripe",
    "local-trivy",
  ]
}

group "vegito-app-local-dev-ci" {
  targets = [
    "local-project-builder-latest-ci",
    "local-firebase-emulators-ci",
    "local-github-actions-runner-ci",
    "local-robotframework-ci",
    "local-vault-dev-ci",
    "local-stripe-ci",
    "local-trivy-ci",
  ]
}

group "default" {
  targets = [
    "vegito-app-release",
    "vegito-app-release-ci",
  ]
  pull            = true
  max_parallelism = VEGITO_RELEASE_BUILD_MAX_PARALLELISM
}

group "vegito-app-release" {
  targets = [
    "vegito-app-local-dev",
    "vegito-example-application"
  ]
}

group "vegito-app-release-ci" {
  targets = [
    "vegito-app-local-dev-ci",
    "vegito-example-application-ci"
  ]
}

group "local-dev" {
  targets = [
    "local-project-builder",
    "local-github-actions-runner",
    "local-robotframework",
    "local-vault-dev",
    "local-stripe",
    "local-trivy",
  ]
}

group "local-dev-ci" {
  targets = [
    "local-project-builder-ci",
    "local-github-actions-runner-ci",
    "local-robotframework-ci",
    "local-vault-dev-ci",
    "local-stripe-ci",
    "local-trivy-ci",
  ]
}

group "local-release" {
  targets = [
    "local-dev",
    "vegito-example-application"
  ]
}

group "local-release-ci" {
  targets = [
    "local-dev-ci",
    "vegito-example-application-ci"
  ]
}
