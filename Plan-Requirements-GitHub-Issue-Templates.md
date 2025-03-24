Here’s an explanation of **why each input field was chosen**, based on the context of **UiPath Studio Workflow Analyzer custom rule development**:

---

### 🧾 `title:` (GitHub Issue Title)
**Why:**
Provides a high-level summary of the request’s intent. Helps triage and quickly understand the nature of the rule at a glance.

---

### 🆔 `rule_id_and_title`
**Why:**
Every custom rule in UiPath needs a **unique identifier** and a **readable title**. This becomes part of the rule metadata and is referenced in logs, documentation, and analyzer output.

---

### 🎯 `rule_objective`
**Why:**
Defines the **"why"** behind the rule — what problem it's solving, or what behavior it enforces. Crucial for justifying the rule and aligning it with coding standards, governance, or business goals.

---

### 🧩 `rule_scope`
**Why:**
Custom rules in UiPath can target **project-level**, **workflow-level**, or **activity-level** elements. This field forces requestors to be precise about where the rule applies, which directly impacts rule design and feasibility.

---

### 📂 `rule_category` + `specify if other`
**Why:**
Categorizing rules helps with **organizing, filtering**, and understanding the broader purpose (e.g., security vs. readability). The "Other" option ensures flexibility for edge cases or future categories.

---

### ⚙️ `rule_logic`
**Why:**
Captures the **"how"** — the logical conditions, patterns, or structures the rule must detect. This is essential input for whoever implements the rule in code (C#).

---

### 🚨 `severity_level`
**Why:**
UiPath Workflow Analyzer rules must specify a severity: **Error**, **Warning**, or **Info**. This influences how Studio handles violations — e.g., blocking publishing.

---

### 🚫 `known_exceptions`
**Why:**
Real-world code often has edge cases. This field allows requestors to define **intentional exceptions**, so rules don’t falsely flag acceptable patterns.

---

### 💬 `message_template`
**Why:**
Defines the **user-facing message** shown when a rule is violated. A clear, helpful message makes the rule easier to understand and act on.

---

### ✅ `test_criteria`
**Why:**
Concrete pass/fail examples help ensure that the rule behaves as expected — this is key for testing and validation, especially in QA pipelines.

---

### 👥 `additional_stakeholders`
**Why:**
Captures who else should be informed or consulted — useful for governance, handoffs, and reviews.

---

### 📎 `sample project + confirmation checkbox`
**Why:**
Attaching a UiPath project is **mandatory**, since rules are based on structure and behavior of activities. Without a sample, rule development would be speculative.
The checkbox enforces this as a non-negotiable requirement.

---

### Summary:
Every field is chosen to support **clarity, completeness, and actionability** — both for the requestor (to express intent) and for the implementer (to build the rule correctly). It's structured enough to avoid ambiguity, yet flexible enough to handle a wide range of rule types.
