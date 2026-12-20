AGENTS.md

## Build environment

The project implements the Vegito build contract.

Initialize the Docker environment:

    make docker-login
    make docker-buildx-setup

Build and publish release images:

    make docker-images-release-ci

List generated image tags:

    make docker-tags-md-ci

The project Makefile is the authoritative entry point.

Do not bypass project-specific Make targets by invoking
platform helpers directly unless explicitly required.
