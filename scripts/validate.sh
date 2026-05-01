#!/usr/bin/env bash
set -euo pipefail
for env in dev prod; do
    echo "Validating ${env}..."
    cd "$(dirname "$0")/../terraform/environments/${env}"
    terraform init -backend=false -upgrade -input=false >/dev/null
    terraform validate
    terraform fmt -check -recursive
    echo "${env}: OK"
done
