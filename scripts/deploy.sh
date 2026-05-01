#!/usr/bin/env bash
set -euo pipefail

ENV="${1:-dev}"
ACTION="${2:-plan}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TF_DIR="${SCRIPT_DIR}/../terraform/environments/${ENV}"

command -v terraform >/dev/null 2>&1 || { echo "terraform not found"; exit 1; }

KEY_FILE="${TF_DIR}/keys/${ENV}_key"
if [[ ! -f "${KEY_FILE}" ]]; then
    mkdir -p "${TF_DIR}/keys"
    echo "Generating ed25519 SSH key for ${ENV}..."
    ssh-keygen -t ed25519 -f "${KEY_FILE}" -N "" -C "ha-aws-${ENV}"
fi

cd "${TF_DIR}"
terraform init -upgrade

if [[ "${ACTION}" == "plan" ]]; then
    terraform plan -out="${ENV}.tfplan"
    echo ""
    echo "Plan saved. Review above, then run: ./scripts/deploy.sh ${ENV} apply"
elif [[ "${ACTION}" == "apply" ]]; then
    if [[ ! -f "${ENV}.tfplan" ]]; then
        echo "No plan found. Run './scripts/deploy.sh ${ENV} plan' first."
        exit 1
    fi
    terraform apply "${ENV}.tfplan"
    rm -f "${ENV}.tfplan"
elif [[ "${ACTION}" == "destroy" ]]; then
    echo "WARNING: This will destroy ${ENV} infrastructure."
    read -r -p "Type '${ENV}' to confirm: " CONFIRM
    [[ "${CONFIRM}" != "${ENV}" ]] && { echo "Aborted."; exit 1; }
    terraform destroy
fi
