variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_DIR" {
  description = "Local directory for the mobile application"
  default     = "${VEGITO_EXAMPLE_APPLICATION_DIR}/mobile"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGES_BASE" {
  default = "${VEGITO_EXAMPLE_APPLICATION_PUBLIC_DOCKER_IMAGES_BASE_NAME}:mobile"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_VERSION" {
  default = "${VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGES_BASE}-${VERSION}"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_LATEST" {
  default = "${VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGES_BASE}-latest"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_LOCAL_CACHE" {
  default = "${LOCAL_DOCKER_BUILDX_LOCAL_CACHE_DIR}/example-application-mobile"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION" {
  default = "${LOCAL_DOCKER_BUILDX_LOCAL_CACHE_DIR}/example-application-mobile-version"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST" {
  default = "${LOCAL_DOCKER_BUILDX_LOCAL_CACHE_DIR}/example-application-mobile-latest"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_CACHE_WRITE_VERSION" {
  description = "local write cache (version)"
  default     = "type=local,mode=max,dest=${VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION}"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST" {
  description = "local write cache (latest)"
  default     = "type=local,mode=max,dest=${VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST}"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_VERSION" {
  description = "local read cache (version)"
  default     = "type=local,src=${VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_VERSION}"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST" {
  description = "local read cache (latest)"
  default     = "type=local,src=${VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_LATEST}"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_REGISTRY_CACHE" {
  default = "${VEGITO_EXAMPLE_APPLICATION_CACHE_IMAGES_BASE}/mobile"
}

variable "VEGITO_ANDROID_VERSION" {
  default = "v0.0.1"
}

variable "VEGITO_ANDROID_PUBLIC_IMAGES_BASE_NAME" {
  default = "${VEGITO_DOCKER_PUBLIC_REPOSITORY}/vegito-android"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_APK_BUILDER_IMAGE" {
  description = "Android Studio image to use for mobile application builds"
  default     = "${VEGITO_ANDROID_PUBLIC_IMAGES_BASE_NAME}:studio-${VEGITO_ANDROID_VERSION}"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_APK_BUILDER_IMAGE_LATEST" {
  description = "Android Studio image to use for mobile application builds"
  default     = "${VEGITO_ANDROID_PUBLIC_IMAGES_BASE_NAME}:studio-latest"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_APK_RUNNER_IMAGE" {
  description = "Android Studio image to use for mobile application builds"
  default     = "${VEGITO_ANDROID_PUBLIC_IMAGES_BASE_NAME}:appium-${VEGITO_ANDROID_VERSION}"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_APK_RUNNER_IMAGE_LATEST" {
  description = "Android Studio image to use for mobile application builds"
  default     = "${VEGITO_ANDROID_PUBLIC_IMAGES_BASE_NAME}:appium-latest"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_PATH" {
  description = "Keystore for signing Android releases"
  default     = "${VEGITO_EXAMPLE_APPLICATION_MOBILE_DIR}/android/release-${INFRA_ENV}.keystore"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_BASE64_PATH" {
  description = "Keystore for signing Android releases"
  default     = "${VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_PATH}.base64"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_STORE_PASS_BASE64_PATH" {
  description = "Keystore for signing Android releases"
  default     = "${VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_PATH}.storepass.base64"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_ALIAS_NAME" {
  description = "Alias name for the Android release keystore"
  default     = "vegito-local-release"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_PACKAGE_NAME" {
  description = "Package name for the Android application"
  default     = "${INFRA_ENV}.vegito.app.android"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_BUILDER_CONTEXT" {
  description = "Builder context (target:... or docker-image://...)"
  default     = "docker-image://${VEGITO_EXAMPLE_APPLICATION_MOBILE_APK_BUILDER_IMAGE}"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_BUILDER_CONTEXT_CI" {
  description = "Builder context (target:... or docker-image://...)"
  default     = VEGITO_EXAMPLE_APPLICATION_MOBILE_BUILDER_CONTEXT
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_RUNNER_CONTEXT" {
  description = "Runner context (target:... or docker-image://...)"
  default     = "docker-image://${VEGITO_EXAMPLE_APPLICATION_MOBILE_APK_RUNNER_IMAGE}"
}

variable "VEGITO_EXAMPLE_APPLICATION_MOBILE_RUNNER_CONTEXT_CI" {
  description = "Runner context (target:... or docker-image://...)"
  default     = VEGITO_EXAMPLE_APPLICATION_MOBILE_RUNNER_CONTEXT
}

target "vegito-example-application-mobile" {
  args = {
    version              = VERSION
    android_package_name = VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_PACKAGE_NAME
    environment          = INFRA_ENV
    keystore_alias_name  = VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_ALIAS_NAME
  }

  secret = [
    {
      id  = "keystore"
      src = VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_BASE64_PATH
    },
    {
      id  = "keystore_store_pass"
      src = VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_STORE_PASS_BASE64_PATH
    }
  ]
  context = VEGITO_EXAMPLE_APPLICATION_MOBILE_DIR
  contexts = {
    android = LOCAL_ANDROID_DIR
    approot = VEGITO_EXAMPLE_APPLICATION_DIR
    local   = LOCAL_DIR
    builder = VEGITO_EXAMPLE_APPLICATION_MOBILE_BUILDER_CONTEXT
    runner  = VEGITO_EXAMPLE_APPLICATION_MOBILE_RUNNER_CONTEXT
  }
  tags = [
    VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_LATEST,
    VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_VERSION,
  ]
  cache-from = concat(
    USE_REGISTRY_CACHE ? [
      "type=registry,ref=${VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_REGISTRY_CACHE}"
    ] : [],
    ENABLE_LOCAL_CACHE ? [
      VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST
    ] : [],
    [
      VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_LATEST
    ]
  )
  cache-to = concat(
    ENABLE_LOCAL_CACHE ? [
      VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST
    ] : [],
  )
}

group "vegito-example-application-mobile-ci" {
  targets = [
    "vegito-example-application-mobile-version-ci",
    "vegito-example-application-mobile-latest-ci",
  ]
}

target "vegito-example-application-mobile-version-ci" {
  args = {
    version              = VERSION
    android_package_name = VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_PACKAGE_NAME
    environment          = INFRA_ENV
    keystore_alias_name  = VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_ALIAS_NAME
  }
  secret = [
    {
      id  = "keystore"
      src = VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_BASE64_PATH
    },
    {
      id  = "keystore_store_pass"
      src = VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_STORE_PASS_BASE64_PATH
    }
  ]
  context = VEGITO_EXAMPLE_APPLICATION_MOBILE_DIR
  contexts = {
    android = LOCAL_ANDROID_DIR
    approot = VEGITO_EXAMPLE_APPLICATION_DIR
    local   = LOCAL_DIR
    builder = VEGITO_EXAMPLE_APPLICATION_MOBILE_BUILDER_CONTEXT_CI
    runner  = VEGITO_EXAMPLE_APPLICATION_MOBILE_RUNNER_CONTEXT_CI
  }
  tags = [
    VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_VERSION,
  ]
  cache-from = concat(
    USE_REGISTRY_CACHE ? [
      "type=registry,ref=${VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_REGISTRY_CACHE}"
    ] : [],
    ENABLE_LOCAL_CACHE ? [
      VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_VERSION
    ] : [],
    [
      VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_LATEST
    ]
  )
  cache-to = concat(
    ENABLE_LOCAL_CACHE ? [
      VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_CACHE_WRITE_VERSION
    ] : [],
  )
}

target "vegito-example-application-mobile-latest-ci" {
  args = {
    apk_runner_appium_image = VEGITO_EXAMPLE_APPLICATION_MOBILE_APK_RUNNER_IMAGE
    version                 = VERSION
    android_package_name    = VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_PACKAGE_NAME
    environment             = INFRA_ENV
    keystore_alias_name     = VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_ALIAS_NAME
  }
  secret = [
    {
      id  = "keystore"
      src = VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_BASE64_PATH
    },
    {
      id  = "keystore_store_pass"
      src = VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_RELEASE_KEYSTORE_STORE_PASS_BASE64_PATH
    }
  ]
  context = VEGITO_EXAMPLE_APPLICATION_MOBILE_DIR
  contexts = {
    android = LOCAL_ANDROID_DIR
    approot = VEGITO_EXAMPLE_APPLICATION_DIR
    local   = LOCAL_DIR
    builder = VEGITO_EXAMPLE_APPLICATION_MOBILE_BUILDER_CONTEXT_CI
    runner  = VEGITO_EXAMPLE_APPLICATION_MOBILE_RUNNER_CONTEXT_CI
  }
  tags = [
    VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_LATEST,
  ]
  cache-from = concat(
    USE_REGISTRY_CACHE ? [
      "type=registry,ref=${VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_REGISTRY_CACHE}"
    ] : [],
    ENABLE_LOCAL_CACHE ? [
      VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_LOCAL_CACHE_READ_LATEST
    ] : [],
    [
      VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_LATEST
    ]
  )
  cache-to = concat(
    USE_REGISTRY_CACHE ? [
      "type=registry,ref=${VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_REGISTRY_CACHE},mode=max"
    ] : [],
    ENABLE_LOCAL_CACHE ? [
      VEGITO_EXAMPLE_APPLICATION_MOBILE_IMAGE_DOCKER_BUILDX_CACHE_WRITE_LATEST
    ] : [],
    [
      "type=inline"
    ]
  )
  platforms = ["linux/amd64"]
}
