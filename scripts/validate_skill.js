#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
