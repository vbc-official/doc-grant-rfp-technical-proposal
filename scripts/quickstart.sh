#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="410"
SKILL_SLUG="doc-grant-rfp-technical-proposal"
REPO_URL="https://github.com/vbc-official/doc-grant-rfp-technical-proposal.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "RFP / Grant Requirements" "Solicitation document, scoring criteria, mandatory compliance items, and submission deadline."
  printf '  - %s: %s\n' "Solution & Differentiators" "Proposed technical architecture, product capabilities, and 3-5 core win themes."
  printf '  - %s: %s\n' "Proof Points & Case Studies" "Verified customer outcomes, uptime SLAs, security certifications (SOC 2, ISO), and team credentials."
  printf '  - %s: %s\n' "Scope, Timeline & Pricing Model" "Delivery phases, milestones, assumptions, and commercial/budget structure."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Requirement Compliance & Traceability Matrix mapped to proposal sections."
  printf '%s\n' "2. [ ] Executive Summary anchored on buyer outcomes and 3-5 win themes."
  printf '%s\n' "3. [ ] Complete Technical Approach, Implementation Timeline, Governance, and Risk Register."
  printf '%s\n' "4. [ ] Final compliance check passed against rubric, page limits, and mandatory 'shall' items."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
