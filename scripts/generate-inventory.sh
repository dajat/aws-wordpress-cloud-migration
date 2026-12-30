#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTPUT_FILE="${1:-${ROOT_DIR}/ansible/inventory.ini}"
ANSIBLE_USER="${ANSIBLE_USER:-ubuntu}"
PRIVATE_IP="$(terraform -chdir="${ROOT_DIR}" output -raw private_ip)"

if [[ -z "${PRIVATE_IP}" ]]; then
  echo "Terraform private_ip output is empty. Apply Terraform first." >&2
  exit 1
fi

if [[ "${OUTPUT_FILE}" != /* ]]; then
  OUTPUT_FILE="${ROOT_DIR}/${OUTPUT_FILE}"
fi

mkdir -p "$(dirname "${OUTPUT_FILE}")"

cat > "${OUTPUT_FILE}" <<EOF
[wordpress]
wordpress_host ansible_host=${PRIVATE_IP} ansible_user=${ANSIBLE_USER}
EOF

echo "Generated Ansible inventory: ${OUTPUT_FILE}"
