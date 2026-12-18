# Writing Compliant, Persuasive RFP Responses and Technical Proposals (Viết hồ sơ dự thầu RFP và đề xuất kỹ thuật chuẩn tuân thủ)

> **Category / Danh mục:** Technical & Business Writing | **Repository:** `vbc-official/doc-grant-rfp-technical-proposal` | **License:** MIT

- **EN:** Drafts compliant, persuasive RFP responses, vendor technical proposals, and grant narratives with explicit requirement traceability matrices, win themes, and risk-mitigated delivery plans.
- **VI:** **Viết hồ sơ dự thầu RFP và đề xuất kỹ thuật chuẩn tuân thủ** - Soạn thảo hồ sơ trả lời RFP, đề xuất kỹ thuật nhà cung cấp và thuyết minh tài trợ thuyết phục với ma trận truy vết yêu cầu, thông điệp thắng thầu và kế hoạch giảm rủi ro.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Writing Compliant, Persuasive RFP Responses and Technical Proposals** (**Viết hồ sơ dự thầu RFP và đề xuất kỹ thuật chuẩn tuân thủ**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Responding to an enterprise Request for Proposal (RFP), government tender, or security/technical questionnaire.
- Writing a custom B2B technical proposal or Statement of Work (SOW) for a prospective client.
- Structuring a technical grant application against strict reviewer scoring rubrics.

**Sample Prompts (EN / VI):**
- *"Use `doc-grant-rfp-technical-proposal` to execute Writing Compliant, Persuasive RFP Responses and Technical Proposals for my current project."*
- *"Áp dụng skill `doc-grant-rfp-technical-proposal` (Viết hồ sơ dự thầu RFP và đề xuất kỹ thuật chuẩn tuân thủ) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Writing Compliant, Persuasive RFP Responses and Technical Proposals."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Compliance first: missing a single mandatory requirement or formatting rule can disqualify an otherwise strong proposal.
- Evaluator-centric structure: mirror the RFP's exact numbering and scoring rubric so reviewers can award points effortlessly.
- Evidence over adjectives: back every capability claim with architecture specifics, SLAs, certifications, and named case metrics.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **RFP / Grant Requirements** | Solicitation document, scoring criteria, mandatory compliance items, and submission deadline. |
| **Solution & Differentiators** | Proposed technical architecture, product capabilities, and 3-5 core win themes. |
| **Proof Points & Case Studies** | Verified customer outcomes, uptime SLAs, security certifications (SOC 2, ISO), and team credentials. |
| **Scope, Timeline & Pricing Model** | Delivery phases, milestones, assumptions, and commercial/budget structure. |

**Sample JSON Payload (`input.json`):**
```json
{
  "RFP / Grant Requirements": "<Solicitation document, scoring criteria, mandato>",
  "Solution & Differentiators": "<Proposed technical architecture, product capabil>",
  "Proof Points & Case Studies": "<Verified customer outcomes, uptime SLAs, securit>",
  "Scope, Timeline & Pricing Model": "<Delivery phases, milestones, assumptions, and co>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Build the Compliance & Traceability Matrix
  - Extract every mandatory ('shall', 'must') requirement and scoring criterion into a traceability table.
  - Map each requirement ID to the exact proposal section and owner responsible for answering it.

### Step 2: Draft the Executive Summary Around Win Themes
  - Open with the buyer's stated problem and business outcomes, not your company history.
  - Weave 3-5 differentiated win themes (e.g., faster time-to-value, zero-downtime migration, verified compliance) into clear value statements.

### Step 3: Write the Technical Approach and Implementation Plan
  - Mirror the RFP section numbering verbatim and answer every sub-question directly in the opening sentence of each subsection.
  - Detail architecture, security/data handling, integration plan, and phased rollout milestones with clear acceptance criteria.

### Step 4: Document Assumptions, Risks, and Governance
  - State explicit client responsibilities and technical assumptions to prevent scope creep.
  - Present a risk register showing top delivery risks, owners, and proactive mitigations.

### Step 5: Run a Red-Team Scoring and Compliance Audit
  - Score the draft strictly against the buyer's evaluation rubric to catch weak or unsubstantiated sections.
  - Verify 100% of mandatory requirements, page limits, and formatting constraints before submission.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- FBP Pattern: For every major requirement, state Feature -> Benefit to Buyer -> Proof (metric or certification).
- Mirror Rule: Use the buyer's exact terminology and section numbers so evaluators never hunt for answers.
- Zero Unanswered 'Shalls': Every mandatory item must have an explicit 'Compliant' or 'Partial/Alternative' response.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Pasting generic marketing boilerplate that ignores the buyer's specific constraints and terminology.
- [!] Burying direct answers to 'Yes/No + Explain' questions inside 3 paragraphs of narrative.
- [!] Omitting client-side dependencies (e.g., SSO admin access, data export readiness) from the timeline.

### Verification Checklist
- [ ] Requirement Compliance & Traceability Matrix mapped to proposal sections.
- [ ] Executive Summary anchored on buyer outcomes and 3-5 win themes.
- [ ] Complete Technical Approach, Implementation Timeline, Governance, and Risk Register.
- [ ] Final compliance check passed against rubric, page limits, and mandatory 'shall' items.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/doc-grant-rfp-technical-proposal.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\doc-grant-rfp-technical-proposal` (Windows) or `~/.gemini/config/plugins/doc-grant-rfp-technical-proposal` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/doc-grant-rfp-technical-proposal/` into `.agents/skills/doc-grant-rfp-technical-proposal` or `.claude/skills/doc-grant-rfp-technical-proposal`.

### Repository Layout / Cấu trúc tệp
```text
doc-grant-rfp-technical-proposal/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/doc-grant-rfp-technical-proposal/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
