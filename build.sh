#!/bin/bash

PGVECTOR_VERSION="0.8.1-pg18-trixie"
PG_TEXTSEARCH_VERSION="0.5.0-dev" # requires >=0.5.0 due to text_config parsing issues

DATE_TAG="260130"

IMAGE_TAG="${DATE_TAG}-${PGVECTOR_VERSION}-${PG_TEXTSEARCH_VERSION}"

DOCKER_USERNAME="id4thomas"

docker build -t ${DOCKER_USERNAME}/pgvec-textsearch:${IMAGE_TAG} -f docker/Dockerfile.arm .
# docker build -t ${DOCKER_USERNAME}/pgvec-textsearch-ko:${IMAGE_TAG} -f docker/Dockerfile.ko-arm .