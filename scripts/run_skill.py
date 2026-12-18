#!/usr/bin/env python3
"""Python runner and input validator for doc-grant-rfp-technical-proposal."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "410",
  "slug": "doc-grant-rfp-technical-proposal",
  "title": "Writing Compliant, Persuasive RFP Responses and Technical Proposals",
  "description": "Drafts compliant, persuasive RFP responses, vendor technical proposals, and grant narratives with explicit requirement traceability matrices, win themes, and risk-mitigated delivery plans.",
  "category": "Technical & Business Writing",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "RFP / Grant Requirements",
      "detail": "Solicitation document, scoring criteria, mandatory compliance items, and submission deadline."
    },
    {
      "field": "Solution & Differentiators",
      "detail": "Proposed technical architecture, product capabilities, and 3-5 core win themes."
    },
    {
      "field": "Proof Points & Case Studies",
      "detail": "Verified customer outcomes, uptime SLAs, security certifications (SOC 2, ISO), and team credentials."
    },
    {
      "field": "Scope, Timeline & Pricing Model",
      "detail": "Delivery phases, milestones, assumptions, and commercial/budget structure."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Build the Compliance & Traceability Matrix",
      "actions": [
        "Extract every mandatory ('shall', 'must') requirement and scoring criterion into a traceability table.",
        "Map each requirement ID to the exact proposal section and owner responsible for answering it."
      ]
    },
    {
      "stepTitle": "Draft the Executive Summary Around Win Themes",
      "actions": [
        "Open with the buyer's stated problem and business outcomes, not your company history.",
        "Weave 3-5 differentiated win themes (e.g., faster time-to-value, zero-downtime migration, verified compliance) into clear value statements."
      ]
    },
    {
      "stepTitle": "Write the Technical Approach and Implementation Plan",
      "actions": [
        "Mirror the RFP section numbering verbatim and answer every sub-question directly in the opening sentence of each subsection.",
        "Detail architecture, security/data handling, integration plan, and phased rollout milestones with clear acceptance criteria."
      ]
    },
    {
      "stepTitle": "Document Assumptions, Risks, and Governance",
      "actions": [
        "State explicit client responsibilities and technical assumptions to prevent scope creep.",
        "Present a risk register showing top delivery risks, owners, and proactive mitigations."
      ]
    },
    {
      "stepTitle": "Run a Red-Team Scoring and Compliance Audit",
      "actions": [
        "Score the draft strictly against the buyer's evaluation rubric to catch weak or unsubstantiated sections.",
        "Verify 100% of mandatory requirements, page limits, and formatting constraints before submission."
      ]
    }
  ],
  "rules": [
    "FBP Pattern: For every major requirement, state Feature -> Benefit to Buyer -> Proof (metric or certification).",
    "Mirror Rule: Use the buyer's exact terminology and section numbers so evaluators never hunt for answers.",
    "Zero Unanswered 'Shalls': Every mandatory item must have an explicit 'Compliant' or 'Partial/Alternative' response."
  ],
  "pitfalls": [
    "Pasting generic marketing boilerplate that ignores the buyer's specific constraints and terminology.",
    "Burying direct answers to 'Yes/No + Explain' questions inside 3 paragraphs of narrative.",
    "Omitting client-side dependencies (e.g., SSO admin access, data export readiness) from the timeline."
  ],
  "checklist": [
    "Requirement Compliance & Traceability Matrix mapped to proposal sections.",
    "Executive Summary anchored on buyer outcomes and 3-5 win themes.",
    "Complete Technical Approach, Implementation Timeline, Governance, and Risk Register.",
    "Final compliance check passed against rubric, page limits, and mandatory 'shall' items."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
