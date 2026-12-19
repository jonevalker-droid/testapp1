#!/usr/bin/env bash
# Prints the next semver tag based on commits since the last v* tag.
#   BREAKING CHANGE / "type!:"  -> major
#   feat:                       -> minor
#   anything else               -> patch
set -euo pipefail

last=$(git describe --tags --abbrev=0 --match 'v[0-9]*.[0-9]*.[0-9]*' 2>/dev/null || echo "")
if [ -z "$last" ]; then
  range="HEAD"; base="v0.0.0"
else
  range="$last..HEAD"; base="$last"
fi

msgs=$(git log "$range" --format='%s%n%b')
if [ -z "$(git log "$range" --format=%H)" ]; then
  echo "" ; exit 0   # nothing new since last tag
fi

IFS=. read -r major minor patch <<<"${base#v}"
if grep -qE '^[a-z]+(\(.+\))?!:|BREAKING CHANGE' <<<"$msgs"; then
  major=$((major+1)); minor=0; patch=0
elif grep -qE '^feat(\(.+\))?:' <<<"$msgs"; then
  minor=$((minor+1)); patch=0
else
  patch=$((patch+1))
fi
echo "v$major.$minor.$patch"
