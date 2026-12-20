variable "VEGITO_ANDROID_PUBLIC_IMAGES_BASE_NAME" {
  default = "${VEGITO_DOCKER_PUBLIC_REPOSITORY}/vegito-docker"
}

variable "VEGITO_ANDROID_TAG_PREFIX" {
  default = "android-"
}

variable "LOCAL_ANDROID_APK_RUNNER_EMULATOR_IMAGE" {
  default = "${VEGITO_ANDROID_PUBLIC_IMAGES_BASE_NAME}:${VEGITO_ANDROID_TAG_PREFIX}emulator-${VERSION}"
}
variable "LOCAL_ANDROID_APK_RUNNER_EMULATOR_IMAGE_LATEST" {
  default = "${VEGITO_ANDROID_PUBLIC_IMAGES_BASE_NAME}:${VEGITO_ANDROID_TAG_PREFIX}emulator-latest"
}

variable "LOCAL_ANDROID_DIR" {
  default = "${LOCAL_DIR}/android"
}

group "local-android-runners" {
  description = "Build and push Android Studio images"
  targets = [
    "local-android-emulator",
    "local-android-appium",
  ]
}

group "local-android-runners-ci" {
  description = "Build and push Android Studio images"
  targets = [
    "local-android-emulator-ci",
    "local-android-appium-ci",
  ]
}

group "local-android-builders" {
  description = "Build and push Android Studio images"
  targets = [
    "local-android-studio",
  ]
}

group "local-android-builders-ci" {
  description = "Build and push Android Studio images"
  targets = [
    "local-android-studio-ci",
  ]
}

group "local-android" {
  targets = [
    "local-android-builders",
    "local-android-runners",
  ]
}

group "local-android-ci" {
  targets = [
    "local-android-builders-ci",
    "local-android-runners-ci",
  ]
}
