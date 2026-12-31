#!/usr/bin/env bash
set -euo pipefail

# Validate a service checkout against the SDK tag convention.
# Usage: check-sdk-release.sh [repository] [tag]
repo=${1:-${GITHUB_REPOSITORY:?GITHUB_REPOSITORY is required}}
tag=${2:-${GITHUB_REF_NAME:?GITHUB_REF_NAME is required}}

if [[ ! "$tag" =~ ^([[:alnum:]_.-]+/)*v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "::error::invalid release tag: $tag"
  exit 1
fi

tag_version=${tag##*/}
version=${tag_version#v}
prefix=${tag%"$tag_version"}
prefix=${prefix%/}
root_module="github.com/$repo"

read_package_version() {
  local file=$1
  jq -er '.version | strings' "$file"
}

check_go() {
  local dir=${1:-sdk/go} actual
  local file="$dir/go.mod" expected="$root_module/$dir"
  [[ -f "$file" ]] || { echo "::error::missing $file for Go SDK release"; return 1; }
  actual=$(awk '$1 == "module" { print $2; exit }' "$file")
  [[ "$actual" == "$expected" ]] || {
    echo "::error::$file declares $actual, expected $expected"
    return 1
  }
}

# An npm package names its version, and where npm finds its source: npm
# refuses a trusted publisher whose repository the package does not name.
check_npm() {
  local dir=$1 label=$2 file="$1/package.json" actual
  [[ -f "$file" ]] || { echo "::error::missing $file for $label release"; return 1; }
  actual=$(read_package_version "$file") || {
    echo "::error::$file must contain a package version"
    return 1
  }
  [[ "$actual" == "$version" ]] || {
    echo "::error::$file declares $actual, expected $version"
    return 1
  }
  jq -e --arg url "git+https://github.com/$repo.git" --arg dir "$dir" \
    '.repository.url == $url and .repository.directory == $dir and (.private | not)' "$file" >/dev/null || {
    echo "::error::$file needs repository.url git+https://github.com/$repo.git and repository.directory $dir"
    return 1
  }
}

check_typescript() { check_npm sdk/typescript 'TypeScript SDK'; }

check_web() { check_npm sdk/typescript/web 'browser helper'; }

check_react() { check_npm sdk/react 'React SDK'; }

check_kotlin() {
  local props=sdk/kotlin/gradle.properties build=sdk/kotlin/build.gradle.kts actual=''
  if [[ -f "$props" ]]; then
    actual=$(awk -F= '$1 == "version" { print $2; exit }' "$props" | tr -d '[:space:]')
  fi
  if [[ -z "$actual" && -f "$build" ]]; then
    actual=$(sed -nE 's/^[[:space:]]*version[[:space:]]*=[[:space:]]*["'"'"']([^"'"'"']+)["'"'"'].*/\1/p' "$build" | head -1)
  fi
  [[ -n "$actual" ]] || {
    echo "::error::Kotlin SDK needs version in $props or $build"
    return 1
  }
  [[ "$actual" == "$version" ]] || {
    echo "::error::Kotlin SDK version $actual does not match $version"
    return 1
  }
}

check_swift() {
  [[ -f sdk/swift/Package.swift ]] || {
    echo "::error::missing sdk/swift/Package.swift for Swift SDK release"
    return 1
  }
}

case "$prefix" in
  '')
    # Root service releases keep the root module contract.
    if [[ -f go.mod ]]; then
      actual=$(awk '$1 == "module" { print $2; exit }' go.mod)
      [[ "$actual" == "$root_module" ]] || {
        echo "::error::go.mod declares $actual, expected $root_module"
        exit 1
      }
    fi
    ;;
  sdk/go | sdk/go/*)
    # A module nested in the Go SDK, such as sdk/go/meter, has tags of its own.
    check_go "$prefix"
    ;;
  sdk/typescript)
    check_typescript
    ;;
  sdk/typescript/web)
    # A browser package beside the TypeScript SDK, such as crate-upload.
    check_web
    ;;
  sdk/react)
    check_react
    ;;
  sdk/swift)
    check_swift
    ;;
  sdk/kotlin)
    check_kotlin
    ;;
  sdk)
    check_go
    [[ ! -d sdk/typescript ]] || check_typescript
    [[ ! -d sdk/react ]] || check_react
    [[ ! -d sdk/swift ]] || check_swift
    [[ ! -d sdk/kotlin ]] || check_kotlin
    ;;
  *)
    if [[ "$prefix" == sdk/* ]]; then
      echo "::error::unsupported SDK release tag prefix '$prefix'. Use sdk/go/vX.Y.Z, sdk/typescript/vX.Y.Z, sdk/typescript/web/vX.Y.Z, sdk/react/vX.Y.Z, sdk/swift/vX.Y.Z, sdk/kotlin/vX.Y.Z, or sdk/vX.Y.Z"
      exit 1
    fi
    # Other directory-prefixed tags are existing Go sub-module releases. They
    # remain governed by the generic Go consumer check above.
    echo "Skipped SDK metadata checks for non-SDK tag $tag"
    exit 0
    ;;
esac

echo "SDK release tag $tag passed metadata checks"
