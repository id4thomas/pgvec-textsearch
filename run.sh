#!/bin/bash
PGVECTOR_VERSION="0.8.1-pg18-trixie"
PG_TEXTSEARCH_VERSION="0.5.0-dev" # requires >=0.5.0 due to text_config parsing issues
DATE_TAG="260130"
IMAGE_TAG="${DATE_TAG}-${PGVECTOR_VERSION}-${PG_TEXTSEARCH_VERSION}"

DOCKER_USERNAME="id4thomas"

echo "Image: ${DOCKER_USERNAME}/pgvec-textsearch-ko:${IMAGE_TAG}"

POSTGRES_PORT=9011
STORAGE_NAME="pgvec-test"

docker run -it --rm \
    --env-file ./.env \
    -p ${POSTGRES_PORT:-6024}:5432 \
    -v ${STORAGE_NAME}:/var/lib/postgresql \
    ${DOCKER_USERNAME}/pgvec-textsearch-ko:${IMAGE_TAG}