#!/usr/bin/env bash
# Runs once when the codespace is created.
for rc in ~/.bashrc ~/.zshrc; do
 cat >> "$rc" <<'EOF'
# --- terraform-labs settings ---
export GITHUB_TOKEN="${TF_LAB_GITHUB_TOKEN:-$GITHUB_TOKEN}"
export TF_VAR_github_owner="$GITHUB_USER"
export ARM_SUBSCRIPTION_ID="$(az account show --query id -o tsv 2>/dev/null)"
EOF
done
terraform -version
