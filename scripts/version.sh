#!/bin/bash

COMMIT_MESSAGE=$(git log -1 --pretty=%B)
CURRENT_TAG=$(git describe --tags --abbrev=0 2>/dev/null)

if [ -z "$CURRENT_TAG" ]; then
  CURRENT_TAG="v0.0.0"
fi

VERSION=${CURRENT_TAG#v}

IFS='.' read -r MAJOR MINOR PATCH <<< "$VERSION"

if [[ "$COMMIT_MESSAGE" == *"BREAKING CHANGE"* ]] || [[ "$COMMIT_MESSAGE" =~ ^[a-z]+![:] ]]; then
  MAJOR=$((MAJOR + 1))
  MINOR=0
  PATCH=0

elif [[ "$COMMIT_MESSAGE" =~ ^feat(\(.+\))?: ]]; then
  MINOR=$((MINOR + 1))
  PATCH=0

elif [[ "$COMMIT_MESSAGE" =~ ^fix(\(.+\))?: ]]; then
  PATCH=$((PATCH + 1))

else
  echo "Kein neuer Tag notwendig."
  exit 0
fi

NEW_TAG="v$MAJOR.$MINOR.$PATCH"

git tag "$NEW_TAG"

echo "Neuer Tag erstellt: $NEW_TAG"