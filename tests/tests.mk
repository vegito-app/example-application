export VEGITO_EXAMPLE_APPLICATION_TESTS_DIR         ?= $(VEGITO_EXAMPLE_APPLICATION_DIR)/tests
export VEGITO_EXAMPLE_APPLICATION_TESTS_IMAGES_BASE ?= $(VEGITO_EXAMPLE_APPLICATION_PUBLIC_DOCKER_IMAGES_BASE_NAME)-tests
export VEGITO_EXAMPLE_APPLICATION_TESTS_IMAGE       ?= $(VEGITO_EXAMPLE_APPLICATION_TESTS_IMAGES_BASE)-$(VERSION)

VEGITO_EXAMPLE_APPLICATION_TESTS_ROBOT ?= \
	test-increment.robot
VEGITO_EXAMPLE_APPLICATION_TESTS_ROBOTFRAMEWORK_ROBOT ?= $(LOCAL_DOCKER_COMPOSE) exec \
  -e VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_PACKAGE_NAME=$(VEGITO_EXAMPLE_APPLICATION_MOBILE_ANDROID_PACKAGE_NAME) \
  robotframework robot

$(VEGITO_EXAMPLE_APPLICATION_TESTS_ROBOT:%=example-application-tests-robot-%): 
	@echo "Running robot test $(@:example-application-tests-robot-%=%)..."
	$(VEGITO_EXAMPLE_APPLICATION_TESTS_ROBOTFRAMEWORK_ROBOT) \
	  --outputdir $(VEGITO_EXAMPLE_APPLICATION_TESTS_DIR)/output \
	  $(VEGITO_EXAMPLE_APPLICATION_TESTS_DIR)/robot/$(@:example-application-tests-robot-%=%)
.PHONY: $(VEGITO_EXAMPLE_APPLICATION_TESTS_ROBOT:%=example-application-tests-robot-%)

example-application-tests-robot-all: $(VEGITO_EXAMPLE_APPLICATION_TESTS_ROBOT:%=example-application-tests-robot-%)
	@echo "✅ All robot tests executed successfully."
.PHONY: example-application-tests-robot-all

example-application-tests-container-up: example-application-tests-container-rm
	@echo "Starting tests application container..."
	$(VEGITO_EXAMPLE_APPLICATION_TESTS_DIR)/container-up.sh
.PHONY: example-application-tests-container-up
