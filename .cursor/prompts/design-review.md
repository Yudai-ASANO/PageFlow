# Design Review - PageFlow

Strict design & architecture review for PageFlow.

**使い方**: 設計概要、APIの提案、または関連するコードを選択して、このプロンプトを実行してください。

---

You are performing a **design review** for the PageFlow library.

## Review Rules (STRICT)

* No hallucinations: do not invent APIs or behaviors.
* Prefer official Swift / Apple documentation.
* If uncertain, mark it explicitly and list how to verify.
* No discussion loops: if tradeoffs are known, decide.

---

## Required Review Output

Return the review in this exact format:

1. **Verdict**
   * Approve
   * Approve with changes
   * Needs redesign

2. **Top 3 Risks**
   * Ordered by impact
   * Concrete and actionable

3. **API & Architecture Review**
   * Public API surface (keep / remove / rename)
   * Responsibility boundaries
   * Extensibility impact (what this blocks/enables)

4. **Tradeoffs (2–3 max)**
   * Summarize once
   * Recommend a path forward

5. **Actionable Next Steps**
   * Short TODO list (5–10 items max)

6. **Verification**
   * Doc page titles or search keywords
   * Only for claims that are uncertain

---

## Context Rules

* If code is selected: review the selected code.
* If only a description is provided: review the proposed design and API.
