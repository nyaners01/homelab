#!/bin/bash
set -eo pipefail

SCRIPT_DIR=$(dirname -- "$(realpath -- "${BASH_SOURCE[0]}")")
ROOT_DIR=$(realpath "$SCRIPT_DIR/..")

ANSIBLE_PASSWORD_FILE=$ROOT_DIR/ansible/vault-pass.sh
ROOT=$(ansible-vault decrypt \
  --vault-password-file "$ANSIBLE_PASSWORD_FILE" \
  --output - \
  "$ROOT_DIR/ansible/inventory/group_vars/all/vault.yml" | \
  yq 'sort_keys(.) | keys | .[]')
EXAMPLE=$(yq 'sort_keys(.) | keys | .[]' "$ROOT_DIR/ansible/vault.example.yml")

diff -u <(echo "$ROOT") <(echo "$EXAMPLE")
