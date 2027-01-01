#!/bin/sh
set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

GITHUB_REPO="$1"
DOCKERHUB_REPO="$2"

# Clone to a temporary directory that is removed when the script ends
WORKDIR="$(mktemp -d)"
trap 'rm -rf "$WORKDIR"' EXIT

git clone "https://github.com/$GITHUB_REPO.git" "$WORKDIR"
docker build -t "$DOCKERHUB_REPO" "$WORKDIR"
docker push "$DOCKERHUB_REPO"

echo "Done: https://hub.docker.com/r/$DOCKERHUB_REPO"