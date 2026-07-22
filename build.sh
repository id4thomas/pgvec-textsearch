#!/bin/bash

VERSION_FILE="$(dirname "$0")/VERSION"
IMAGE_VERSION=$(grep "^IMAGE_VERSION=" "$VERSION_FILE" | cut -d'=' -f2)
PGVECTOR_VERSION=$(grep "^PGVECTOR_VERSION=" "$VERSION_FILE" | cut -d'=' -f2)
PG_TEXTSEARCH_VERSION=$(grep "^PG_TEXTSEARCH_VERSION=" "$VERSION_FILE" | cut -d'=' -f2)

IMAGE_TAG="${IMAGE_VERSION}-${PGVECTOR_VERSION}-${PG_TEXTSEARCH_VERSION}"

DOCKER_USERNAME="id4thomas"

# docker build -t ${DOCKER_USERNAME}/pgvec-textsearch:${IMAGE_TAG} -f docker/Dockerfile.arm .
docker build -t ${DOCKER_USERNAME}/pgvec-textsearch-ko:${IMAGE_TAG} -f docker/Dockerfile.ko-arm .