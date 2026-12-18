#!/usr/bin/env bash
set -euo pipefail

: "${DOCKERHUB_USERNAME:?Missing DOCKERHUB_USERNAME}"
: "${EVENT_NAME:?Missing EVENT_NAME}"
: "${COMMIT_SHA:?Missing COMMIT_SHA}"

if [[ "$EVENT_NAME" == "push" ]]; then
    : "${DOCKERHUB_TOKEN:?Missing DOCKERHUB_TOKEN}"
elif [[ "$EVENT_NAME" != "pull_request" ]]; then
    echo "Unsupported event: $EVENT_NAME" >&2
    exit 1
fi

IMAGE="$DOCKERHUB_USERNAME/m324-app"

docker build \
    -t "$IMAGE:latest" \
    -t "$IMAGE:$COMMIT_SHA" \
    ./Exercise2

if [[ "$EVENT_NAME" == "push" ]]; then
    printf '%s\n' "$DOCKERHUB_TOKEN" |
        docker login \
            --username "$DOCKERHUB_USERNAME" \
            --password-stdin

    docker push "$IMAGE:latest"
    docker push "$IMAGE:$COMMIT_SHA"
else
    echo "Pull request: image built, skipping login and push."
fi