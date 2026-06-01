#!/usr/bin/env bash
set -euo pipefail

root="${1:-.}"
missing=0

check_path() {
  local path="$1"
  if [[ ! -e "$root/$path" ]]; then
    echo "missing: $path"
    missing=1
  else
    echo "ok: $path"
  fi
}

check_path "SKILL.md"
check_path "README.md"
check_path "LICENSE"
check_path ".gitignore"
check_path "references"
check_path "references/architecture.md"
check_path "references/mvp-scope.md"
check_path "references/data-model.md"
check_path "references/integration-targets.md"
check_path "references/agentic-theme-builder.md"
check_path "references/security-checklist.md"
check_path "scripts"
check_path "scripts/create_env_example.sh"
check_path "scripts/sanity_check_repo.sh"
check_path "scripts/create_mvp_docs.py"
check_path "assets"
check_path "assets/adapter-interface-template.ts"
check_path "assets/integration-plan-template.md"
check_path "assets/platform-spec-template.md"
check_path "agents/openai.yaml"

if [[ "$missing" -ne 0 ]]; then
  echo "Sanity check failed."
  exit 1
fi

if ! grep -q '^name: dropship-commerce-platform-builder$' "$root/SKILL.md"; then
  echo "SKILL.md missing expected skill name."
  exit 1
fi

echo "Sanity check passed."
