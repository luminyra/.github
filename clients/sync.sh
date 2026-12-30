#!/bin/sh
# Copies the generator and its runtime into the services beside this
# repository and regenerates their SDKs. Needs npm ci in sdk/typescript.
set -eu
root=$(cd "$(dirname "$0")/../.." && pwd)
[ "$#" -gt 0 ] || set -- atoll beacon bell berth coffer crate lark mast murmur till ward weir
for service; do
    tool="$root/$service/sdk/typescript/tool"
    mkdir -p "$tool"
    rm -rf "$tool/runtime"
    cp -R "$root"/.github/clients/*.mjs "$root/.github/clients/runtime" "$tool/"
    if [ -f "$root/$service/clients/openapi.json" ]; then
        cp "$root/.github/clients/contract_test.go" "$root/$service/clients/"
    fi
    (cd "$root/$service/sdk/typescript" && node tool/generate.mjs)
    echo "$service"
done
