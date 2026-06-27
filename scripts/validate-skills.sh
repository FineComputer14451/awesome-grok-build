#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="${ROOT}/.grok/skills"
REGISTRY="${ROOT}/docs/skills-registry.md"
REQUIRED_KEYS=(name description version author)
errors=0

fail() {
  echo "ERROR: $*" >&2
  errors=$((errors + 1))
}

for skill_dir in "${SKILLS_DIR}"/*/; do
  [ -d "${skill_dir}" ] || continue
  dir_name="$(basename "${skill_dir}")"
  skill_file="${skill_dir}SKILL.md"

  if [ ! -f "${skill_file}" ]; then
    fail "${dir_name}: missing SKILL.md"
    continue
  fi

  if ! head -n 1 "${skill_file}" | grep -q '^---$'; then
    fail "${dir_name}: SKILL.md must start with YAML frontmatter (---)"
    continue
  fi

  frontmatter="$(awk 'BEGIN{n=0} /^---$/ {n++; if(n==1) next; if(n==2) exit} n==1 {print}' "${skill_file}")"

  for key in "${REQUIRED_KEYS[@]}"; do
    if ! printf '%s\n' "${frontmatter}" | grep -q "^${key}:"; then
      fail "${dir_name}: frontmatter missing '${key}'"
    fi
  done

  name="$(printf '%s\n' "${frontmatter}" | awk -F': ' '/^name:/ {sub(/^name: /, ""); print; exit}')"
  if [ "${name}" != "${dir_name}" ]; then
    fail "${dir_name}: frontmatter name '${name}' does not match directory"
  fi

  if ! grep -q '^## Grok Build Mode' "${skill_file}"; then
    fail "${dir_name}: missing '## Grok Build Mode' section"
  fi
done

if [ ! -f "${REGISTRY}" ]; then
  fail "missing registry file: docs/skills-registry.md"
else
  for skill_dir in "${SKILLS_DIR}"/*/; do
    [ -d "${skill_dir}" ] || continue
    dir_name="$(basename "${skill_dir}")"
    if ! grep -q "\`${dir_name}\`" "${REGISTRY}"; then
      fail "${dir_name}: not listed in docs/skills-registry.md"
    fi
  done
fi

if [ "${errors}" -gt 0 ]; then
  echo "validate-skills: ${errors} error(s)" >&2
  exit 1
fi

echo "validate-skills: all checks passed"