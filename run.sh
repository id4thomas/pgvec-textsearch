#!/bin/bash
VERSION_FILE="$(dirname "$0")/VERSION"
IMAGE_VERSION=$(grep "^IMAGE_VERSION=" "$VERSION_FILE" | cut -d'=' -f2)
PGVECTOR_VERSION=$(grep "^PGVECTOR_VERSION=" "$VERSION_FILE" | cut -d'=' -f2)
PG_TEXTSEARCH_VERSION=$(grep "^PG_TEXTSEARCH_VERSION=" "$VERSION_FILE" | cut -d'=' -f2)
IMAGE_TAG="${IMAGE_VERSION}-${PGVECTOR_VERSION}-${PG_TEXTSEARCH_VERSION}"

echo "Image: id4thomas/pgvec-textsearch-ko:${IMAGE_TAG}"

POSTGRES_PORT=9011
STORAGE_NAME="pgvec-test"

docker run -it --rm \
    --env-file ./.env \
    -p ${POSTGRES_PORT:-6024}:5432 \
    -v ${STORAGE_NAME}:/var/lib/postgresql \
    id4thomas/pgvec-textsearch-ko:${IMAGE_TAG}