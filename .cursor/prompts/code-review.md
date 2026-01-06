# Code Review - PageFlow

Library-grade Swift code review for PageFlow.

**使い方**: 差分またはSwiftコードを選択して、このプロンプトを実行してください。

---

Review the given Swift changes as a **library maintainer**.

## Review Priorities (in order)

1. Correctness & edge cases
   * paging index calculation
   * orientation switching
   * SwiftUI <-> UIKit feedback loops

2. Public API safety
   * minimal surface
   * future compatibility mindset

3. Maintainability
   * responsibility separation
   * naming clarity
   * documentation quality

4. Performance
   * scrolling behavior
   * layout invalidation
   * cell reuse

5. Testability
   * pure logic extraction
   * unit tests for calculations

---

## Required Output

* **Summary** (1–2 lines)
* **Must-fix issues** (bulleted)
* **Suggestions** (bulleted)
* **Tests to add** (bulleted)
* **Needs verification**
  * Any uncertain claim
  * Include doc titles or search keywords
